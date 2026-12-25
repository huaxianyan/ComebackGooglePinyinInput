# 构建、GitHub Actions 与发布流程

## 构建模型

正式构建从固定原始 APK 开始：

```text
原始 APK
→ apktool decode
→ scripts/apply_patches.py
→ patched legacy classes.dex
→ AAPT2 stable resource IDs
→ Compose Material 3 host
→ legacy classes.dex + Compose/AndroidX classes2.dex+
→ zipalign -P 16
→ 正式签名
→ 最终 APK 门禁
```

关键不变量：

- 全部 6,633 个旧公开资源 ID 保持
- patched legacy IME 保持在 `classes.dex`
- Compose/AndroidX 只位于 `classes2.dex` 及以后
- API 23+ 使用 Compose Material 3 设置，按实际平台隔离高 API 接口
- 默认构建为 release-like、非 debuggable
- 正式 application ID 禁止 Debug
- 原始 native、assets 和英文模型载荷保持
- 迁移版 APK 通过 v1/v2/v3/v3.1 签名和 16 KiB ZIP alignment，按系统版本核对有效证书。

## 本地工具

需要：

- Python 3.12 或兼容版本
- JDK 17
- Android SDK Platform 36 与 37.2。36 供可复现的 smali 生成器与协议样本使用，37.2 供 Compose 宿主通过 `compileSdk = 37` 加 `compileSdkMinor = 2` 解析；Android 17 的平台目录带次版本号，只有 `platforms/android-37.2`。
- Android Build Tools 36.0.0
- apktool 2.12.1
- 与目标安装身份对应的 PKCS#12/JKS keystore。

### 完整 Compose Host 构建

口令通过既有凭据通道注入进程环境：旧材料使用 `MODERN_SETTINGS_KS_PASS`、`MODERN_SETTINGS_KEY_PASS`，新材料使用 `MODERN_SETTINGS_ROTATED_KS_PASS`、`MODERN_SETTINGS_ROTATED_KEY_PASS`。不在命令中填写口令。正式迁移构建示例：

```powershell
python scripts/build_modern_settings_host.py `
  --original original/google-pinyin-input-4.5.2.193126728-arm64-v8a.apk `
  --work work/local-release-build `
  --output dist/ComebackGooglePinyinInput-arm64-v8a-<version>.apk `
  --application-id com.google.android.inputmethod.pinyin.compat `
  --version-name <version> `
  --version-code <code> `
  --apktool work/tools/apktool.jar `
  --apktool-framework work/apktool-framework `
  --gradle modern-settings/gradlew.bat `
  --sdk <android-sdk> `
  --jdk <jdk-17> `
  --keystore <previous-keystore> `
  --key-alias <previous-alias> `
  --rotation-lineage signing/release.lineage `
  --rotation-keystore <current-keystore> `
  --rotation-key-alias <current-alias>
```

不要把密码写入项目文件或命令脚本。正式密钥必须保存在仓库外或 GitHub Actions Secrets 中。

## 无 apktool 备用链路

`scripts/build_no_apktool_chain.py` 是与上面常规链路等价的备用构建入口：解码仍用 apktool
（保持补丁与门禁所依赖的树形），但重建完全不调用 `apktool b`——legacy DEX 用独立
smali 工具链（Maven 的 `smali`/`dexlib2` 等，首次运行自动下载）、资源由 Compose 宿主的
AAPT2 处理、打包由 `assemble_compose_host_apk.py` 完成，合并后换入重写过的原生库。
等价性与验证记录见 [无 apktool 评估](no-apktool-build-evaluation.md)。

与常规链路的三点差异，排查时先看这里：

- `prepare_compose_host_manifest.py` 会删掉 manifest 的 `package` 属性（AGP 9 要求），
  而独立 aapt2 链接需要它，脚本用 `--manifest-package` 补写一份临时清单；
- legacy DEX 走 `build_no_apktool.py --dex-only`：独立链接解析不了 Compose 宿主模块的
  样式引用，而合并取的是宿主的资源表，legacy 包的资源环节本来就不参与；
- 合并脚本会原样复制原包条目，必须换入解码树里重写过的原生库，否则 16 KiB 重排被
  静默覆盖（脚本带匹配数断言）。

Gradle 的 SDK 位置写入 `modern-settings/local.properties`（已忽略），不依赖全局
`ANDROID_HOME`；Gradle 缓存沿用 `work/modern-settings-gradle-home`。

## 静态与最终 APK 门禁

**唯一权威来源是 `.github/workflows/build-release.yml` 里的 `$gates` 数组**，本页不再维护
第二份清单。这里列过的副本曾经涨到与 CI 差三十多条，照着它核对会以为门禁没跑。

本地想跑全套，直接读那个数组里的路径，或用 `scripts/verify_generated_sources.py` +
`scripts/verify_quick_bar_entries.py` 这类只读源码的门禁先做快速自查。

按对象分类：

| 类别 | 例子 | 何时能跑 |
| --- | --- | --- |
| 只读源码 | `verify_generated_sources.py`、`verify_quick_bar_entries.py`、`verify_chinese_copywriting.py` | 改完就能跑 |
| 需要解码树 | `verify_md3.py`、`verify_target3x.py`、`verify_theme_preview_bridge.py` | 构建出解码树后 |
| 需要最终 APK | `verify_apk_signing_identity.py`、`verify_modern_settings_runtime.py` | 签名完成后 |

这些门禁跑在**最终签名 APK 的解码树**上，不是打补丁后的源码树。apktool 反汇编会改写手写 Smali 的表现形式，写断言要按语义匹配，不要绑死源码树的写法：

- 自定义分支标签会被重命名：源码里的 `:stock`、`:launched` 解码后是 `:cond_2`、`:cond_1`。要按位置或行为判定，别按标签名。
- 非 ASCII 字符串字面量会被转义：`"（"` 解码后是 `"\uff08"`。匹配前先归一化转义。
- 寄存器号由反汇编器重新分配，不要写死 `v0`。
- 被 `minSdkVersion` 覆盖的资源版本限定符会被折叠：`res/layout-v21/` 解码后是 `res/layout/`。按 glob 找实际存在的变体。
- `targetSdkVersion` 这类数值要解析后比较，不要枚举已知取值——枚举会在下次提升 target 时静默失效。

`Decode and verify final APK` 一步把门禁放进一个数组逐条执行并逐条守卫。`pwsh` 只按脚本**最后一条**命令的退出码判定步骤成败，写成裸列表会让中间任何失败被静默吞掉，因此新增门禁必须加进这个数组。

另有一类不走 Python 的门禁：Compose 的单元测试。CI 里它是独立一步
（`Run Compose state and contract tests`），本地用同一条命令跑：

```text
modern-settings/gradlew.bat -p modern-settings :compose-runtime:testDebugUnitTest
```

它要 Gradle 而不是 Python，`GRADLE_USER_HOME` 指向 `work/modern-settings-gradle-home`
即可离线执行。改过 `modern-settings/` 下任何 Kotlin 之后都要跑一次：断言写错这类问题
只有跑起来才看得见。

代码变化后至少应执行：

```text
git diff --check
对应专项 verifier/test
从原始 APK 开始的完整重建
最终签名 APK 解码检查
apksigner verify --verbose --print-certs
zipalign -c -P 16 4
```

## GitHub Actions

正式工作流：

```text
.github/workflows/build-release.yml
```

触发规则：

- push 到 `master`：构建、签名、验证并上传 30 天 Artifact
- `workflow_dispatch`：按指定 ref 手动构建，可使用隔离 application ID
- push 与 `version.properties` 匹配的 `v*` Tag：执行全部门禁并创建 GitHub Release。

### Secrets

| Secret | 内容 |
| --- | --- |
| `ANDROID_SIGNING_KEYSTORE_BASE64` | 正式 keystore 的完整 Base64 |
| `ANDROID_SIGNING_STORE_PASSWORD` | keystore 密码 |
| `ANDROID_SIGNING_KEY_PASSWORD` | 私钥密码 |

### Variables

| Variable | 用途 |
| --- | --- |
| `ANDROID_SIGNING_KEY_ALIAS` | 正式 key alias |
| `ANDROID_SIGNING_CERT_SHA256` | 预期正式证书 SHA-256 |
| `ANDROID_APPLICATION_ID` | 正式 application ID |

上表三项 Secrets 和签名 Variables 保持旧签名身份。独立新签名 Secrets 由 `signing/signing-materials.json` 的 `newSecrets` 定义，上传流程见 [签名迁移说明](settings-transfer-signing-migration.md#通过-ci-生成-lineage)。旧凭据不得被新材料覆盖。

当前正式版本在 `version.properties` 声明 `SIGNING_MODE=migration`。正式包的普通分支构建和 Tag 构建都使用两套材料及公开 lineage，SDK 23～32 验证旧证书，33 起验证新证书。隔离审计 ID 保留原有旧签名流程，`build_migration` 仅额外限定正式包和非 Debug，并排除发布。

工作流在构建前读取 keystore 的公开证书并核对 SHA-256。配置缺失、密码错误、alias 错误、证书不一致、包名错误、Debug 正式包或版本不匹配都会停止发布。两套私钥只在 CI 临时文件中使用，job 收尾清理。

一次完整宿主构建后，使用 `--resign-only` 对同一已对齐载荷重签名，并比较签名 APK 字节。这验证签名确定性，不重新编译，也不将其表述为独立完整重建可复现。

## 分支验证

功能分支应先 push，并使用隔离 ID 触发手动工作流，例如：

```powershell
gh workflow run build-release.yml `
  --ref feat/example `
  -f application_id=com.google.android.inputmethod.pinyin.exampleaudit `
  -f artifact_name=example-audit `
  -f audit_label="Google 拼音功能审计" `
  -f debuggable=false
```

分支 Actions 通过后，再用 `--no-ff` 合并到 `master`。不要把未验收审计包作为正式 Release。

## 版本更新

版本号分为正式版与内部迭代版，身份统一从 `version.properties` 读取：

```text
VERSION_NAME=<x.y.z>            # 正式版；内部迭代为 <x.y.z>.<n>
VERSION_CODE=<monotonic integer>
TARGET_SDK=37
SIGNING_MODE=migration
```

- 正式版使用 `X.Y.Z`，只有正式标签 `vX.Y.Z` 能触发 Release。
- 内部迭代基于最近一次正式发布的 `X.Y.Z`，从 `X.Y.Z.1` 开始，每次需要区分的内部构建递增 `.N`；内部版本不创建标签或 Release。

示例：`2.2.4` 发布后，后续开发从 `2.2.4.1`、`2.2.4.2` 递增；这一批改动最终作为 `2.2.5` 发布时，把 `VERSION_NAME` 设为 `2.2.5`，不再带 `.N`，更新 CHANGELOG 与发布说明并打标签 `v2.2.5`。发布后下一轮再从 `2.2.5.1` 开始。

- `VERSION_CODE` 每个发布周期只增加一次：周期开始时取高于上一正式版的值，内部迭代与最终正式版共用这个值。
- 正式版的覆盖安装由 `VERSION_CODE` 和签名决定，`VERSION_NAME` 只用于显示与辨识。内部测试构建按既有约定使用隔离 application ID；正式标签只能使用正式包名和非 Debug 构建。

同时更新：

- `CHANGELOG.md`，包含完整实现、逐级验收记录和兼容边界
- README 中面向用户的当前能力（如有变化）
- `docs/releases/v$VERSION_NAME.md` 中的版本化 Release Notes（仅正式版本发布准备时）

Tag 必须精确等于：

```text
v$VERSION_NAME
```

Release 标题就是标签本身，不另设功能描述字段。

## 版本化 Release Notes 约定

Release 页面只保留开头概括、分类更新、升级注意事项、版本身份和链接，不重复放使用说明、真机验收、构建与兼容范围。详细内容统一进入 `CHANGELOG.md`，仓库不再新增每版一个的详情文件。

`docs/releases/v$VERSION_NAME.md` 的结构：

1. 不写 `# Google 拼音输入法 X.X.X` 标题，直接以一段概括开头
2. 按实际内容使用 `## 新功能`、`## 问题修复` 和可选的 `## 改进`，新增能力与旧缺陷修复分开
3. 指向 `CHANGELOG.md` 对应条目及相关文档的链接，链接指向该版本标签
4. 非商业兼容维护声明的固定段末

涉及 issue 反馈的修复或功能更新，`docs/releases/v$VERSION_NAME.md` 与 `CHANGELOG.md` 的对应条目必须包含该 issue 编号或完整链接。提交信息同步使用 `Refs #<编号>` 或 `(#<编号>)`，避免用会自动关闭尚未验收 issue 的 `Fixes` 关键字。没有对应 issue 的依据时不强行附加编号。

版本身份只保留一份，不重复：

- 新版本不再手写「版本信息」，版本身份由发布工作流构建后追加的「构建信息」小节提供，此时 SHA-256 和源提交才是最终值。迁移版分别列出旧、新系统区间的证书，不使用单一证书行代替
- 正式版本的分支构建也生成并校验完整正文，作为 `release-notes.md` 放入 Actions 资产供发布前审阅；内部 `X.Y.Z.N` 构建只上传 APK 与 `.sha256`。只有 Tag 发布步骤会创建 Release
- `v1.0.0–v2.0.2` 的历史文件保留已有的「版本信息」，不回填工作流后来才追加的构建信息
- 静态门禁 `scripts/verify_release_notes.py` 会拒绝同一文件里同时出现两份身份小节

固定内容不需要每版重复：

- 跨版本不变的遗留边界（架构、旧 ART 隔离、Inline Autofill 依赖、TalkBack Inline Suggestions、16 KiB page size）统一记录在 [Android 16/17 兼容性记录](compatibility-notes.md)，每版不再重复
- 用户使用步骤写入 README，Release Notes 只链接过去
- 真机验收的详细记录写入 `CHANGELOG.md` 对应条目和各专项设计文档

发布前核对：

- `docs/releases/v$VERSION_NAME.md` 不以 `# ` 标题开头
- 不包含 `## 使用说明`、`## 真机验收`、`## 构建与兼容范围` 等冗长小节
- 至少有一个指向 `CHANGELOG.md` 对应条目的链接
- 静态门禁通过：`python scripts/verify_release_notes.py`
- 涉及 issue 反馈的修复或功能更新已在提交信息、`CHANGELOG.md` 与 Release Notes 中引用对应 issue 编号

## 正式发布步骤

1. 功能分支 Actions 通过
2. `--no-ff` 合并到 `master`
3. 正式发布准备：把 `VERSION_NAME` 改为目标正式版 `X.Y.Z`（默认小版本号加 1），确认 `VERSION_CODE` 高于上一正式版，核对涉及 issue 的提交与说明引用，更新 CHANGELOG、README 和 `docs/releases/vX.Y.Z.md`；push `master`，等待正式 Artifact 构建通过
4. 下载 Artifact，复核：
   - package/versionCode/versionName/target SDK
   - non-debuggable
   - 按 SDK 区间核对旧、新证书
   - APK SHA-256
   - v1/v2/v3/v3.1
   - `zipalign -P 16`
   - 最终静态门禁
5. 创建 annotated Tag：

   ```powershell
   git tag -a v<x.y.z> -m "ComebackGooglePinyinInput <x.y.z>"
   git push origin v<x.y.z>
   ```

6. Tag workflow 以标签本身作为 Release 标题，正文取 `docs/releases/v$VERSION_NAME.md` 并在末尾追加「构建信息」，同时上传 APK 与 `.sha256`。如同名 Release 已经存在，工作流必须失败，不得覆盖已发布资产
7. 按 [中文文案与排版规范](chinese-copywriting-style.md) 核对 Release 标题和版本化正文，再检查资产名称
8. 从 Release 页面重新下载资产，复核 SHA-256、签名和 alignment
9. 只有全部一致时，记录发布完成
10. 发布后开始下一轮内部迭代：将 `VERSION_NAME` 改为 `<刚发布版本>.1`，`VERSION_CODE` 加 1，提交并推送 `master`；该提交不创建标签

不要手工复用本地未验证 APK 替代 Actions 产物。

## 发布资产

命名规则：

```text
ComebackGooglePinyinInput-arm64-v8a-<version>.apk
ComebackGooglePinyinInput-arm64-v8a-<version>.apk.sha256
```

Release 标题：

```text
v<version>
```

标题只写标签本身，不加产品名或功能描述。加前缀后 Release 列表会变成一列被截断的同一个名字，反而看不出是哪个版本。改动性质由正文的「新功能」与「问题修复」分节体现。
