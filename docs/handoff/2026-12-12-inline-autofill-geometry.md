# 内联自动填充条不显示（issue #16）

## 现象

系统自动填充服务已设为 Bitwarden（`com.x8bit.bitwarden/...AutofillService`），
在 Chrome 的 Cloudflare 登录页与 README 里的 bis14 页面上，键盘上方始终没有密码管理器条。

## 根因

`InlineAutofillCompat.createRequest()` 构造的 `InlinePresentationSpec` 高度区间按悬浮卡片的缩放区间算：

- `minCardScale()` = 0.50，`maxCardScale()` = 0.92
- 表头高度 105 px → 区间 `[53, 97]`

同一处用 `cardScale` 算要 inflate 的高度，而 `FloatingKeyboardCompat.currentCardScale()`
在悬浮关闭时返回 **1.0**（浮动缩放区间是 0.5–0.92，永远取不到 1.0）：

- inflate 高度 105 px > 区间上限 97 px

框架对越界的 inflate 一律抛 `IllegalArgumentException`，于是每一条建议都被丢弃，
一条也渲染不出来。真机日志（可调试测试包）：

```
inline request geometry ... specMin=126x53 specMax=630x97 inflate=105 cardScale=1.0
inline inflate threw index=0 type=IllegalArgumentException
    message=size is neither between min:126x53 and max:630x97, nor wrap_content wanted=630x105
inline publish empty
```

悬浮关闭是默认状态，所以对绝大多数用户这个功能一直是死的。引入版本：

- `02b4a115`（内联填充条跟随卡片缩放）开始把区间收窄到 `[0.5, 0.92]`
- 受影响版本：2.1.11、2.1.12、2.1.13
- 2.1.10 及更早：`minSize` 与 `maxSize` 都等于 `height × cardScale`，与 inflate 高度一致，不受影响

## 修法

区间必须包含未缩放高度，inflate 高度再夹到区间内：

```java
float minScale = Math.min(1f, FloatingKeyboardCompat.minCardScale());
float maxScale = Math.max(1f, FloatingKeyboardCompat.maxCardScale());
int minHeight = Math.max(1, Math.round(height * minScale));
int maxHeight = Math.max(minHeight, Math.round(height * maxScale));
int inflateHeight = Math.max(minHeight, Math.min(maxHeight, Math.round(height * cardScale)));
```

`verify_inline_autofill.py` 加了这三处判据，删掉夹取会直接失败。

## 真机验证（可调试测试包 `…floatingtest`，Android 17 / SDK 37）

| 配置 | spec 区间 | inflate | 结果 |
| --- | --- | --- | --- |
| 悬浮关闭（`cardScale=1.0`） | 53–105 | 105 | `inflate view=true lp=630x105`，`publish accepted=true`，条显示 |
| 悬浮开启（`cardScale=0.72`） | 53–105 | 76 | `lp=630x76`，`publish accepted=true`，卡片内显示 |

- 点击条上文字（「Bitwarden 密码库已锁定」）拉起 `com.x8bit.bitwarden/.MainActivity` 并弹出 `BiometricPrompt`，
  说明可交互，不只是渲染
- 开关「内联自动填充」关掉后不再出条，重新打开恢复，读写的是同一个键
  `enable_inline_autofill`（`<包名>_preferences`）

## 排查时踩到的坑

**首次引导的布局选择浮层会盖住整个表头**（「请选择您常用的键盘布局」），
这种情况下表头不存在，日志里 `header=false`、`attach` 事件一律没有。
自动化测试要先真正选中一个布局，否则会把引导浮层误判成功能故障。
判断依据：日志里没有任何 `host attached`，但键盘可见。

**`am force-stop` 被测输入法会把默认输入法切到第三方**（本机是 Madamada），
重启后要用 `ime set` 设回，再继续测。

## 未验证

- 密码框在密码库锁定时 Bitwarden 返回空响应（`inline empty response`），无法在该字段验证出条，
  换邮箱字段验证
- 横屏与横屏悬浮跟随未单独验证，几何按同一函数计算

## 发布

`v2.1.14` 已发布（提交 `8cf5119d`），产物核验：

| 项 | 值 |
| --- | --- |
| 包名 | `com.google.android.inputmethod.pinyin.compat` |
| versionName / versionCode | `2.1.14` / `4520432` |
| SHA-256 | `2b8b721240821bba7356cf9501930f669bafbe55d1b4281499bfb6bd173e9ddf`，与 Release 上的 .sha256 一致 |
| 签名（SDK 33 起） | `7e258bb0…b2ace0`，与 `signing/certificates/current.pem` 一致 |
| 签名（SDK 24–32） | `985cbf84…2cde2f`，与 `signing/certificates/previous.pem` 一致 |

分支 `fix/inline-autofill` 已合并进 master。
