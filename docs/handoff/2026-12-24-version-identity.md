# 2026-12-24 版本号区分正式版与内部迭代

## 规则

- 正式版使用 `X.Y.Z`，只有正式标签 `vX.Y.Z` 可以触发 GitHub Release。
- 内部迭代以最近一次正式发布版本为基准，写成 `X.Y.Z.N`（`N` 从 1 递增），不创建标签或 Release。例如 `2.2.4` 发布后开发从 `2.2.4.1` 开始；积累的改动作为 `2.2.5` 发布时，把 `VERSION_NAME` 改为 `2.2.5` 并去掉 `.N`。
- `VERSION_CODE` 每个发布周期只增加一次：周期开始时取高于上一正式版本码的值，内部迭代与最终正式发布共用该值。正式发布后下一轮内部迭代再升版本码。
- 覆盖安装由 `VERSION_CODE` 与签名决定，`VERSION_NAME` 只用于显示和辨识。内部测试构建按既有约定使用隔离 application ID；正式标签只能使用正式包名与非 Debug 构建。

## 改动

- `version.properties` 改为内部迭代状态 `VERSION_NAME=2.2.4.1`、`VERSION_CODE=4520438`，并补充格式说明。
- 新增 `scripts/verify_version_identity.py` 与 `scripts/test_verify_version_identity.py`，统一校验正式/内部版本格式、内部版本基准必须等于最近正式标签、版本码单调规则、标签身份与正式包名/非 Debug 限制。
- `.github/workflows/build-release.yml` 接入版本身份校验；内部版本跳过 `docs/releases/v2.2.5.md` 一类发布说明组装与上传，正式版本的 master 构建和 Tag 发布仍要求并校验发布说明。
- 更新 `AGENTS.md`、`docs/handoff/DECISIONS.md` 与 `docs/research/build-and-release.md`，记录版本规则和发布步骤；私有 `AGENTS.md` 副本已同步。

## 验证

- `python scripts/test_verify_version_identity.py`：8 项通过，覆盖正式版、内部迭代、基准不匹配、版本码相等或倒退、非法后缀、内部标签、非正式包名、Debug 与旧签名模式。
- 本地 `verify_version_identity.py` 对当前 `version.properties` 输出 `versionName=2.2.4.1`、`versionCode=4520438`、`baseVersionName=2.2.4`、`isInternal=true`。
- `verify_release_notes.py`（35 份）、`test_verify_release_notes.py`、`verify_chinese_copywriting.py`、`verify_comment_language.py` 与 workflow YAML 解析通过。
- `master` 工作流 run `51551476769` 通过；下载的构建产物 APK 为 `ComebackGooglePinyinInput-arm64-v8a-2.2.4.1.apk`，`aapt2` 核对 `versionName=2.2.4.1`、`versionCode=4520438`、正式包名、min SDK 23、target SDK 37、`arm64-v8a`，产物不含 `release-notes.md`。

## 后续

- 开发期间每次需要区分构建时递增 `2.2.4.N`，保持 `VERSION_CODE=4520438`。
- 准备发布 `2.2.5` 时把 `VERSION_NAME` 改为 `2.2.5`，更新 CHANGELOG、README 与 `docs/releases/v2.2.5.md`；`master` 正式构建通过后再打 `v2.2.5` 标签。发布完成后下一轮改为 `2.2.5.1` 并将 `VERSION_CODE` 加 1。
