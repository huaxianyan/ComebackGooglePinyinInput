# 第 1 批 review：构建与发布链

分支 `review/build-chain`，提交 `7517c70f`。

## 发现的问题

### 构建入口不调用生成器（本轮最重要）

`build_modern_settings_host.py` 从头到尾只拷贝 `patches/smali` 的现成文件，**不调用任何
`generate_*_smali.py`**。所以改了 Java 源码之后必须手动跑生成器；忘跑或者编译失败，
构建照样成功，装上去是旧代码。

这轮排查「快捷栏上限」时被这个坑咬了两次，症状都是「改了没反应」。排查方向全偏到了
功能逻辑上，实际是代码根本没进 APK。

### 签名口令明文上命令行

`build_no_apktool_chain.py` 里 `pass:{store_pass}` 会把口令放进进程列表。
`build.ps1` 的 `--ksPass $StorePassword` 同理。

### 正式包能带审计 Launcher

`--audit-launcher` 只挡了 research 和 debuggable，没挡正式 application ID。

### --work 无条件递归删除

`shutil.rmtree(args.work)` 没有任何路径校验，误传仓库根会直接删掉源码。

## 本轮修掉的

1. **新增 `scripts/verify_generated_sources.py`**：按生成器列出输入源码与输出类清单，
   逐个文件比对 mtime，某个类的 smali 比自己的源码旧就报错。第一版拿「整批里最新的
   一份」覆盖全部，会误报通过，已改成逐类比对。

2. **接进两个构建入口**：`build_modern_settings_host.py` 和 `build_no_apktool_chain.py`
   都在参数解析后立刻跑门禁，不一致就 `SystemExit` 拒绝。

3. **备用签名链改用 `env:` 引用口令**，不再 `pass:` 明文。

4. **正式包拒绝 `audit_launcher`**，与 research/debuggable 同等。

5. **--work 限制在仓库 work/ 子目录内**，且不许等于仓库根或 work 根本身。

## 实机验收

- 改一处可见文案（`one_handed_hint`）重新构建，UTF-8 命中确认进了 APK
- 改一处 Java 源码不重新生成，门禁报错并提示跑哪条生成器
- 重新生成后门禁放行

## 没修的（留给后续批次）

- `apply_patches.py` 的 3746 行业务补丁没逐行看，留给第 2-5 批
- `build.ps1` 用的是外部 SignerJar，是否支持 `env:` 形式口令需要确认，暂没动它
- mtime 门禁只够在本地拦住「改了没跑生成器」，内容一致性要靠 CI 在干净目录重新
  生成后比对
