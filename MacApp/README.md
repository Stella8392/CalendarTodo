# 日历与待办 · Mac 预览版

## 下载与安装

适用于 macOS 14 及以上版本。在  →「关于本机」查看芯片。Apple M 系列选 ARM64，Intel 选 x64。解压 ZIP，将 `CalendarTodo.app` 拖进「应用程序」后打开。

[Apple 芯片下载（ARM64）](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/CalendarTodo-macOS-osx-arm64-1.5.0-preview.1.zip) · [Intel 下载（x64）](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/CalendarTodo-macOS-osx-x64-1.5.0-preview.1.zip) · [SHA-256 校验值](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/SHA256SUMS.txt)

## 首次打开时提示「Apple 无法验证」

当前预览包使用临时签名，尚未通过 Apple 公证。如果提示「Apple 无法验证」，先点「完成」。仅在确认下载来源、核对 ZIP 的 SHA-256 且信任此版本后，才从「系统设置 → 隐私与安全性」找到 CalendarTodo，点「仍要打开」。如提示含恶意软件或文件损坏，请停止安装。 [Apple 官方说明](https://support.apple.com/zh-cn/102445)

**核对文件**　在「终端」中输入 `shasum -a 256 `，在 256 后留一个空格，将下载的 ZIP 文件拖进终端并按回车。对照上方校验文件中同名 ZIP 的完整校验值。如不一致，请勿打开。

## 使用

- 点击「月览」查看整月安排。右键日程或待办可以改期、设置重复，或只修改本次安排。
- 按住标题拖动，拖动窗口边缘或角调整大小。上下拖动日程与待办之间的分隔条，调整日程区高度。
- 点日历日期查看当天日程，日期角标显示事件数量。右键单条日程或待办可确认删除。
- 「今日待办」按北京时间筛选，勾选后划线并排到列表底部。未来日期的日程在当天进入今日待办。
- 在「设置」中逐个绑定 163、QQ 或 Gmail 账号。填写完整邮箱账号和自己的授权码或应用专用密码，连接成功后保存。每个账号的凭据保存在本机 macOS 钥匙串，邮件在本机解析。
- 每日同步默认北京时间 20:00，可在设置调整。点「同步」手动增量同步，进行中可取消。
- 「隐藏」后从 macOS 顶部菜单栏图标唤回，关闭窗口或点菜单「退出」会退出应用，后台同步与提醒随之停止。
- 预览版通过系统 AppleScript 请求显示提醒，实际可见性取决于系统通知权限。系统可能将通知归入脚本执行组件。
- 将应用放到固定位置后，可在设置开启「登录 Mac 后启动」。更改应用位置后请重新保存此设置。
- 「反馈」打开公开 GitHub Issues，由用户检查后提交。请避免包含授权码、邮箱账号和私人日程。

QQ 官方授权码入口与各渠道完整教程见仓库首页的「多邮箱授权与同步」部分。 [查看授权教程](https://github.com/Stella8392/CalendarTodo#多邮箱授权与同步)

## 数据

日程和待办保存在 ~/Library/Application Support/CalendarTodo/widget.db，可通过 CALENDARTODO_DATA_DIR 自定义目录。数据包含私人记录，请勿公开分享。解除单个邮箱绑定会移除该账号的钥匙串凭据，保留已导入日程。

Mac 和 Windows 安装各自保存本地数据，当前没有跨设备云同步。

## 构建

<details>
<summary>开发者构建与公证步骤</summary>

在 Mac 上安装 .NET 10 SDK 后，运行 bash MacApp/Build.sh osx-arm64 或 bash MacApp/Build.sh osx-x64。结果在 dist/mac 对应目录。自动化工作流分别在两种芯片的 Mac 上运行核心回归检查、打包和启动检查，并验证钥匙串的新增、读取、更新和删除。

### 维护者在 Mac 上制作公证包

现有 GitHub Actions 只生成临时签名测试包。正式分发请使用可信的干净源码，在装有 Xcode 和 .NET 10 SDK 的 Mac 上操作。钥匙串须有 Apple Developer Program 的 Developer ID Application 证书和对应私钥。用以下命令查看身份并按提示保存同团队公证凭据，切勿提交私钥或密码。

```bash
security find-identity -v -p codesigning
xcrun notarytool store-credentials CalendarTodo
export DEVELOPER_ID='Developer ID Application: 替换为实际名称 (团队ID)'
export NOTARY_PROFILE=CalendarTodo
bash MacApp/Build.sh osx-arm64 release
bash MacApp/Build.sh osx-x64 release
```

每次构建会向 Apple 提交应用，只有公证通过、装订票据并重新解压验证成功才输出 Verified package 路径。拒绝时用 xcrun notarytool log 提交ID --keychain-profile CalendarTodo 排查。分别在对应芯片的 Mac 上通过浏览器下载并测试首次启动和钥匙串，再将两个目录的 ZIP 和合并后的 SHA256SUMS.txt 用于新发布。旧下载不会自动更新。

</details>
