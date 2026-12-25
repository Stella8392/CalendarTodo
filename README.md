# 日历与待办 · CalendarTodo

在 Windows 或 Mac 桌面查看日程、管理今日待办，也可以连接 163、QQ 或 Gmail，自动整理面试、笔试和测评时间。无需绑定邮箱即可使用。

## 最新下载

| 设备 | 最新公开版本 | 直接下载 | 校验值 |
| --- | --- | --- | --- |
| Mac · Apple M 系列 | v1.5.0-preview.1 预览版 | [下载 ARM64 ZIP](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/CalendarTodo-macOS-osx-arm64-1.5.0-preview.1.zip) | [SHA-256](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/SHA256SUMS.txt) |
| Mac · Intel | v1.5.0-preview.1 预览版 | [下载 x64 ZIP](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/CalendarTodo-macOS-osx-x64-1.5.0-preview.1.zip) | [SHA-256](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0-preview.1/SHA256SUMS.txt) |
| Windows 10 22H2 / 11 · x64 | v1.5.0 稳定版 | [下载 Windows ZIP](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0/CalendarTodo-Windows-x64-v1.5.0.zip) | [SHA-256](https://github.com/Stella8392/CalendarTodo/releases/download/v1.5.0/SHA256SUMS.txt) |

**本版新增**　月览、日程改期和重复事项。可只调整本次，也可修改后续安排。 [查看版本记录](CHANGELOG.md)

### Mac 安装（macOS 14 及以上）

在  →「关于本机」查看芯片。Apple M 系列选 ARM64，Intel 选 x64。解压 ZIP，将 `CalendarTodo.app` 拖进「应用程序」后打开，如遇到安全性问题无法安装或打开则按照下列操作执行，开放权限即可。

> 预览包采用临时签名，尚未通过 Apple 公证。如果提示「Apple 无法验证」，先点「完成」。仅在确认下载来源、核对 ZIP 的 SHA-256 且信任此版本后，才从「系统设置 → 隐私与安全性」找到 CalendarTodo，点「仍要打开」。如提示含恶意软件或文件损坏，请停止安装。 [查看校验和安装步骤](MacApp/README.md)

### Windows 安装

升级前先退出旧版。完整解压 ZIP，让 MSI 和 CAB 保持在同一文件夹，双击 MSI 安装，再从开始菜单打开「日历与待办」。安装包自带运行组件，未使用 Authenticode 签名。

两个平台分别在本机保存日程和待办，暂不跨设备同步。时间按北京时间计算。

## 使用指南

<details>
<summary>桌面操作、月览、改期与重复事项</summary>

### 桌面操作

| 要做什么 | 操作 |
| --- | --- |
| 移动小组件 | 按住顶部标题区，拖到目标位置后松手 |
| 改变窗口大小 | 拖动窗口任一边或角 |
| 改变日程区高度 | 上下拖动日程区和今日待办之间的横条 |
| 固定窗口或收起 | 点「置顶」或「隐藏」。隐藏后可从 Windows 通知区域或 Mac 菜单栏唤回 |
| 浏览日程 | 点日历日期查看当天日程。日期右上角的红圈数字是当天的日程数 |
| 添加日程 | 点「＋ 日程」。选择日期和时间，默认是当前北京时间 |
| 管理待办 | 在底部输入任务并选择优先级。勾选后划线、置底，取消勾选可恢复 |
| 删除日程或待办 | 右键单击对应条目，选择「删除」并确认。删除日程也会移除关联待办 |
| 打开邮箱网页 | 点「打开邮箱 ▾」。在「管理邮箱链接」中可添加、编辑或删除网页入口 |

「今日待办」只展示北京时间当天的任务与日程待办。添加到未来日期的日程，会在相应日期自动进入当天的待办。窗口位置、大小、日程区高度和置顶状态会保存。

### 月度预览、改期与重复事项

点顶部「月览」将小组件展开成大月视图，点「收起」恢复。两种模式分别保存窗口尺寸和位置。在日期格中查看当日事项，日程与关联待办合并显示；空间不足时点「＋N」查看完整列表。点日期可添加待办或日程，右键空白日期也可添加到当天。

- 点月视图条目打开编辑；勾选框直接更新该次待办状态。日期角标统计日程数量。
- 右键日程或待办可「编辑事项」「调整日期与时间 / 执行日期」「设置重复」「删除」。
- 日期时间编辑默认显示原安排。日程改期会更新关联待办及后续提醒，同系列目标日期已有安排时需确认是否保留两次。
- 新建和升级前已有的普通事项默认不重复。可选择每天，或每周的一个或多个星期，并选择生效日期。
- 日程与关联待办共用重复规则。重复事项编辑、删除支持「仅此次」和「此次及以后」。重复规则变更从生效日期影响后续安排。
- 重复待办到下一次重复日期时，将未完成项合并到新一期，过去的执行记录标注顺延去向。日程保留实际日期和时间。不同系列的同名任务分别保存。
- 修改已经产生顺延的日程时，可以选择同步调整当前未完成待办，或只调整日程记录。
- 单独删除关联待办会保留日程；删除关联待办的「此次及以后」会停止未来关联待办，日程继续按原规则出现。
- 手动修改与后续邮件更新冲突时进入待确认。确认重复日程的邮件改期或取消时，也可以选择影响范围。
- 规则和执行日期按北京时间计算。查看未来月份只预览安排，顺延按真实日期推进。

升级会在本地数据库同一目录创建 before-v2 数据库备份，并保留原有日程、完成状态、邮箱绑定和同步进度。备份同样包含个人数据，请勿公开分享。

</details>

## 多邮箱授权与同步

在「设置」中选择邮箱渠道，填写完整邮箱地址和对应的授权码或应用专用密码，点「测试并添加 / 更新」。可分别添加多个账号，点「同步」统一导入日程。

<details>
<summary>查看 163、QQ、Foxmail、Gmail 授权步骤和同步故障排查</summary>

### 在插件中绑定

1. 点小组件的「设置」，在「邮箱渠道」中选择服务商。页面会显示该渠道的授权步骤和官方帮助入口。
2. 按下方教程准备好自己的授权码或应用专用密码。
3. 在「邮箱地址」中填写自己的完整邮箱账号（包含 @ 和邮箱后缀），再填写授权码或应用专用密码，点击「测试并添加 / 更新」。连接测试成功后才加入绑定列表。
4. 可以继续添加其他邮箱。关闭设置后点击「同步」，会依次同步所有已绑定账号。首次分别检查各账号最近 30 天的收件箱，只导入尚未开始或截止的日程，后续按各自 UID 增量读取。
5. 已绑定列表显示每个账号的最近同步状态。「更新授权」可重新填写该账号的授权凭据。「解除绑定」后再点「确认解除」，会移除该账号的本地凭据并停止同步，已导入的日程保留。

### 「邮箱地址」填写完整邮箱账号

**「邮箱与设置」中的「邮箱地址」一栏填写你收发邮件使用的完整邮箱账号。QQ 邮箱应填写「你的 QQ 号@qq.com」，包含 @qq.com 后缀。**

| 邮箱渠道 | 邮箱账号示例格式 |
| --- | --- |
| QQ 邮箱 | 你的QQ号@qq.com，例如 123456789@qq.com |
| Foxmail 地址 | yourname@foxmail.com |
| 163 邮箱 | yourname@163.com |
| Gmail | yourname@gmail.com |

上表均为格式示例，请换成自己的邮箱账号。此处请勿填写 https://mail.qq.com/、https://mail.163.com/、https://mail.google.com/ 等网页地址，也请勿只填 QQ 号码而省略邮箱后缀。

「客户端授权码」一栏填写对应邮箱生成的客户端授权码。选择 Gmail 时，「Google 应用专用密码」一栏填写 Google 生成的应用专用密码。邮箱网页链接可以在「打开邮箱 ▾ → 管理邮箱链接」中填写。

### 163 邮箱授权

1. 登录 [163 邮箱网页版](https://mail.163.com/)。
2. 打开设置中的「POP3/SMTP/IMAP」，开启 IMAP 服务。
3. 按网易页面提示完成身份验证，生成客户端授权码。
4. 在插件中选择「163 邮箱」，填写自己的完整 @163.com 地址，将刚生成的授权码填入「客户端授权码」。

IMAP 连接使用 imap.163.com，端口 993，TLS。 [网易官方帮助](https://help.mail.163.com/)

### QQ 邮箱和 Foxmail 地址授权

先查看 QQ 邮箱官方的授权码说明，再按自己的网页版提示操作。 [QQ 邮箱官方授权码说明与接入入口](https://wx.mail.qq.com/list/readtemplate?name=app_intro.html#/agreement/authorizationCode)

1. 登录 QQ 邮箱网页版，进入「设置 → 账号与安全 → 安全设置」。如果已在「账号与安全」页面，直接选择左侧「安全设置」。 [打开 QQ 邮箱](https://mail.qq.com/)
2. 向下找到「POP3/IMAP/SMTP/Exchange/CardDAV 服务」区域，按页面提示开启包含 IMAP 的第三方客户端服务。不同版本也可能显示「POP3/IMAP/SMTP」或「第三方客户端管理」。
3. 按腾讯页面提示完成身份验证并获取客户端授权码。具体按钮和验证方式以当前页面及官方授权码说明为准。
4. 回到插件，在「邮箱渠道」中选择「QQ 邮箱」，在「邮箱地址」中填写自己的完整邮箱账号（例如 你的QQ号@qq.com），在「客户端授权码」中填写刚生成的授权码，点击「测试并添加 / 更新」。Foxmail 地址应使用该邮箱服务认可的完整 @foxmail.com 登录地址。

IMAP 连接使用 imap.qq.com，端口 993，TLS。该服务器信息用于插件连接，请在「邮箱地址」中填写自己的完整邮箱账号。 [QQ 邮箱官方授权码说明](https://wx.mail.qq.com/list/readtemplate?name=app_intro.html#/agreement/authorizationCode) · [QQ 邮箱帮助中心](https://service.mail.qq.com/)

### Gmail 应用专用密码

1. 登录自己的 Google 账号，进入「安全性」，开启「两步验证」。
2. 打开 [Google 应用专用密码](https://myaccount.google.com/apppasswords)，按提示重新验证身份，创建名为 CalendarTodo 的应用专用密码。
3. 复制 Google 生成的 16 位应用专用密码。在插件中选择「Gmail」，填写完整 @gmail.com 或 @googlemail.com 地址，将它填入「Google 应用专用密码」。粘贴时可保留 Google 显示的分组空格，程序会自动去除。
4. 个人 Gmail 的 IMAP 访问已默认开启。点击「测试并添加 / 更新」，成功后即可同步。

此版本的 Gmail 授权方式为应用专用密码。Google 提供该功能需要账号已开启两步验证。仅使用安全密钥、加入高级保护计划，或某些工作及学校账号可能没有应用专用密码选项。请依照 Google 官方说明检查账号条件。当前渠道支持上表列出的个人邮箱域名。 [Google 官方授权说明](https://support.google.com/accounts/answer/185833?hl=zh-Hans) · [Gmail 客户端说明](https://support.google.com/mail/answer/7126229?hl=zh-Hans)

IMAP 连接使用 imap.gmail.com，端口 993，TLS。电脑需要能直接连接该服务器，浏览器能打开 Gmail 与桌面应用能连接其 IMAP 端口是两项条件。 [Google IMAP 文档](https://developers.google.com/workspace/gmail/imap/imap-smtp)

### 同步、提醒与故障处理

程序运行时，默认每天北京时间 20:00 自动同步。可在「设置 → 每日同步时间」调整并保存。当日设定时间以后启动，会补跑各账号当天尚未完成的一轮。单个邮箱失败后会继续同步其他邮箱，成功账号当天自动同步去重，网络失败的账号等待重试。授权失效的账号会提示更新授权，仍可手动重试。「隐藏」保留后台同步与提醒，「×」退出程序。

- 「授权失效」时，检查完整邮箱地址、所选渠道、IMAP 开启状态，并按渠道教程重新生成授权码或应用专用密码，在该账号的「更新授权」中保存。
- 「连接失败」或「连接超时」时，检查本机网络和对应 IMAP 服务的连接情况。Gmail 还需检查本机是否能连接 imap.gmail.com 的 993 端口。
- 识别不完整的邮件进入「待确认」，可补充时间、选择同一邮箱下的原日程或忽略。
- 不同邮箱收到同一份邀请时，各邮箱分别保留来源和记录。可按来源邮箱查看或删除重复日程。
- 日程可在开始或截止前 24 小时与 30 分钟通过 Windows 通知提醒。
- Mac 提醒受系统通知权限影响，详见 [Mac 使用说明](MacApp/README.md)。

</details>

## 数据与隐私

- 邮件由本机通过 TLS 只读访问并解析。Windows 凭据管理器和 Mac 钥匙串分别保存各自的授权凭据。解除绑定会移除对应凭据，保留已导入日程。
- Windows 默认数据目录为 `%LOCALAPPDATA%\CalendarTodo\Data`，Mac 为 `~/Library/Application Support/CalendarTodo`。可用 `CALENDARTODO_DATA_DIR` 指定可写目录。卸载前可解除绑定，卸载后本地数据库仍会保留。
- 数据库和升级备份可能含私人日程及邮件片段。提交 [问题反馈](https://github.com/Stella8392/CalendarTodo/issues) 时请勿附上数据库、邮箱地址、授权码或私人截图。

<details>
<summary>从源码构建与第三方许可</summary>

[Mac 构建与公证](MacApp/README.md#构建) · [Microsoft 隐私声明](https://privacy.microsoft.com/privacystatement)

需要 Windows x64、.NET 10 SDK 和 WiX Toolset 5。构建只从仓库源码与 NuGet 依赖生成程序，不使用任何邮箱账号或本地数据。

~~~powershell
dotnet tool install --tool-path .\dist\tools wix --version 5.0.2
$env:DOTNET_ROLL_FORWARD = 'Major'
dotnet run --project Verification/CalendarTodo.Verification.csproj
.\Installer\Build.ps1 -Wix .\dist\tools\wix.exe
~~~

构建结果默认输出到 dist 目录，可用 OutputDirectory 参数改目录。安装或使用时请阅读并遵守随附的第三方条款。 [第三方组件与许可](THIRD-PARTY-NOTICES.md)

</details>
