# 🌙 Moonfruit Tap

这是一个个人维护的 Homebrew Tap 仓库，包含了一些官方仓库中不包含的软件包和字体。

## 📦 安装方法

### 添加 Tap

```bash
brew tap moonfruit/tap
```

### 安装软件

```bash
brew install moonfruit/tap/<formula>
# 或
brew install --cask moonfruit/tap/<cask>
```

### 更新 / 卸载

```bash
brew update && brew upgrade
brew uninstall moonfruit/tap/<formula>
brew untap moonfruit/tap        # 完全移除 tap
```

## 🍺 Formula 列表

### 应用与工具

#### 🎨 aseprite

- **主页**：[Aseprite](https://www.aseprite.org/)
- **仓库**：[aseprite/aseprite](https://github.com/aseprite/aseprite)
- **简介**：像素画与动画编辑器，支持 macOS（Apple Silicon 和 Intel）及 Linux（x86_64）。在本机编译供个人使用，[Aseprite 用户许可协议](https://github.com/aseprite/aseprite/blob/main/EULA.txt) 禁止分发编译产物。

#### 🌐 browse

- **主页**：[browse](https://github.com/anomalyco/browse)
- **仓库**：[anomalyco/browse](https://github.com/anomalyco/browse)
- **简介**：浏览器自动化 CLI 与 MCP 服务端。运行 `browse install` 配置客户端，CLI 版本由 Homebrew 管理，Chromium 扩展单独安装。

#### 📱 swipt

- **主页**：[Swipt](https://swipt.io/)
- **仓库**：[swipt-automation/swipt](https://github.com/swipt-automation/swipt)
- **简介**：移动设备自动化的宿主机 CLI。运行 `swipt driver` 可为连接的设备提供 Swipt API 和 MCP 服务。

#### 🔌 ccstatusline

- **主页**：[ccstatusline](https://github.com/sirmalloc/ccstatusline)
- **仓库**：[sirmalloc/ccstatusline](https://github.com/sirmalloc/ccstatusline)
- **简介**：Claude Code 状态行格式化工具

#### 🧠 claude-mem

- **主页**：[claude-mem](https://github.com/thedotmack/claude-mem)
- **仓库**：[thedotmack/claude-mem](https://github.com/thedotmack/claude-mem)
- **简介**：Claude Code 的持久化记忆压缩系统（需执行 `claude-mem install` 注册插件）

#### 🔍 lmfpd

- **主页**：[Dubias](https://lm.ikale.io/)
- **仓库**：[Ikaleio/dubias](https://github.com/Ikaleio/dubias)
- **简介**：使用 `fpd` 检测语言模型指纹并采集参考样本。

#### 🦑 cuttle

- **主页**：[Cuttle](https://github.com/ginuerzh/cuttle)
- **仓库**：[ginuerzh/cuttle](https://github.com/ginuerzh/cuttle)
- **简介**：自托管的大模型网关，可在内置 Web 控制台中配置多家模型服务商的请求路由并监控用量。

#### 🛠️ gitee

- **主页**：[Gitee CLI](https://gitee.com/oschina/gitee-cli)
- **仓库**：[oschina/gitee-cli](https://gitee.com/oschina/gitee-cli)
- **简介**：使用 `gitee` 命令管理 Gitee 仓库、Issue、Pull Request 和发行版。

#### 🌐 sing-box-beta

- **主页**：[sing-box](https://sing-box.sagernet.org/)
- **仓库**：[SagerNet/sing-box](https://github.com/SagerNet/sing-box)
- **简介**：通用代理平台，支持多种协议的网络代理工具 (beta/alpha)

#### 🌐 sing-box-ref1nd

- **主页**：[moonfruit/sing-box](https://github.com/moonfruit/sing-box)
- **仓库**：[moonfruit/sing-box](https://github.com/moonfruit/sing-box)（reF1nd/sing-box 的 fork）
- **简介**：通用代理平台，支持多种协议的网络代理工具 (reF1nd 变种)

#### 🪵 sing2seq

- **主页**：[sing2seq](https://github.com/moonfruit/sing2seq)
- **仓库**：[moonfruit/sing2seq](https://github.com/moonfruit/sing2seq)
- **简介**：将 sing-box 日志转发到 Seq 服务器的中转工具

#### 🪵 seqcli

- **主页**：[Seq](https://datalust.co/seq)
- **仓库**：[datalust/seqcli](https://github.com/datalust/seqcli)
- **简介**：Seq 结构化日志服务的命令行客户端

#### 🗺️ geo

- **主页**： [geo](https://github.com/MetaCubeX/geo)
- **仓库**：[MetaCubeX/geo](https://github.com/MetaCubeX/geo)
- **简介**：地理位置资源管理器，用于管理 IP 地理数据库和路由规则

#### 🌐 ethr

- **主页**：[ethr](https://github.com/microsoft/ethr)
- **仓库**：[microsoft/ethr](https://github.com/microsoft/ethr)
- **简介**：综合网络测量工具，支持 TCP、UDP 和 ICMP 协议

#### ✍️ inkos

- **主页**：[inkos](https://github.com/Narcooo/inkos)
- **仓库**：[Narcooo/inkos](https://github.com/Narcooo/inkos)
- **简介**：自主写小说的 CLI AI Agent

#### 💬 imsg

- **主页**：[imsg](https://github.com/openclaw/imsg)
- **仓库**：[openclaw/imsg](https://github.com/openclaw/imsg)
- **简介**：在终端收发 iMessage / 短信

#### ✅ remindctl

- **主页**：[remindctl](https://github.com/openclaw/remindctl)
- **仓库**：[openclaw/remindctl](https://github.com/openclaw/remindctl)
- **简介**：操作 Apple 提醒事项的高速命令行工具

#### 📄 officecli-bundled

- **主页**：[OfficeCLI](https://officecli.ai)
- **仓库**：[iOfficeAI/OfficeCLI](https://github.com/iOfficeAI/OfficeCLI)
- **简介**：面向 AI 的 Office 文档（.docx、.xlsx、.pptx）命令行工具

#### 📊 quota-mux

- **主页**：[quota-mux](https://github.com/moonfruit/quota-mux)
- **仓库**：[moonfruit/quota-mux](https://github.com/moonfruit/quota-mux)
- **简介**：为 T3 Code 聚合多家订阅额度的 HTTP 服务

#### 💬 t3-code-frontend

- **主页**：[T3 Code](https://github.com/pingdotgg/t3code)
- **仓库**：[pingdotgg/t3code](https://github.com/pingdotgg/t3code)
- **简介**：T3 Code 自定义前端，标注与请求不同的实际模型，仅在多账号时显示用量账号名
- **设置**：在 T3 Code 中打开「视图 → 使用自定义前端…」，选择 `echo "$(brew --prefix)/var/t3-code-frontend"` 输出的目录。升级后路径不变，卸载后目录仍会保留。

### 编程工具

#### 💻 impl

- **主页**：[impl](https://github.com/josharian/impl)
- **仓库**：[josharian/impl](https://github.com/josharian/impl)
- **简介**：Go 语言方法存根生成器，自动生成接口实现代码

#### 🕸️ codegraph

- **主页**：[codegraph](https://github.com/colbymchenry/codegraph)
- **仓库**：[colbymchenry/codegraph](https://github.com/colbymchenry/codegraph)
- **简介**：通过 MCP 为 AI Agent 提供本地优先的代码智能

#### 🔬 rea-agents

- **主页**：[rea](https://github.com/morluto/rea)
- **仓库**：[morluto/rea](https://github.com/morluto/rea)
- **简介**：通过 CLI 和 MCP 在终端或 agent 中进行逆向工程（安装 `rea` 命令）

#### 🛰️ sonarqube-mcp-server

- **主页**：[sonarqube-mcp-server](https://github.com/SonarSource/sonarqube-mcp-server)
- **仓库**：[SonarSource/sonarqube-mcp-server](https://github.com/SonarSource/sonarqube-mcp-server)
- **简介**：通过 SonarQube 为 AI Agent 提供代码质量与安全检查工具

#### 🖼️ zai-mcp-server

- **主页**：[Z.AI 文档](https://docs.z.ai/)
- **仓库**：N/A
- **简介**：Z.AI 图片与视频分析的 MCP 服务器

#### 🔤 cspell-lsp

- **主页**：[cspell-lsp](https://github.com/moonfruit/cspell-lsp)
- **仓库**：[moonfruit/cspell-lsp](https://github.com/moonfruit/cspell-lsp)
- **简介**：基于 CSpell 的源代码拼写检查语言服务器

#### 📝 marksman-bundled

- **主页**：[Marksman](https://github.com/artempyanykh/marksman)
- **仓库**：[artempyanykh/marksman](https://github.com/artempyanykh/marksman)
- **简介**：Markdown 的 Language Server（LSP）

#### 🪟 zenity-go

- **主页**：[zenity](https://pkg.go.dev/github.com/ncruces/zenity)
- **仓库**：[ncruces/zenity](https://github.com/ncruces/zenity)
- **简介**：在 Windows、macOS 和 Linux 上为 Go 提供 Zenity 对话框

#### ⌨️ ngrrram

- **主页**：[ngrrram](https://github.com/wintermute-cell/ngrrram/)
- **仓库**：[wintermute-cell/ngrrram](https://github.com/wintermute-cell/ngrrram)
- **简介**：TUI 打字练习工具，帮助提高打字速度和学习新键盘布局

#### 🛠️ lzc-cli

- **主页**：[lzc-cli](https://www.npmjs.com/package/@lazycatcloud/lzc-cli)
- **仓库**：N/A
- **简介**：Lazycat 硬件客户端工具

#### 🐹 gotools

- **主页**：[gotools](https://github.com/moonfruit/gotools)
- **仓库**：[moonfruit/gotools](https://github.com/moonfruit/gotools)
- **简介**：一组小型 Go 命令行工具的 monorepo

#### ☕ gwt@2.4 / gwt@2.5 / gwt@2.6 / gwt@2.7

- **主页**：[GWT Project](https://www.gwtproject.org/)
- **仓库**：[gwtproject/gwt](https://github.com/gwtproject/gwt)
- **简介**：Google Web Toolkit（多版本并存，keg-only），按所需的旧 Java 项目挑选对应版本

#### ☕ lombok

- **主页**：[Project Lombok](https://projectlombok.org/)
- **仓库**：[projectlombok/lombok](https://github.com/projectlombok/lombok)
- **简介**：通过注解生成 Java 样板代码，提供 `lombok` 命令和供 Eclipse JDT LS 使用的 Java Agent。
  升级后 JAR 路径保持不变，位于 `$(brew --prefix)/opt/lombok/libexec/lombok.jar`。

### 语言运行时

Oracle GraalVM 运行时。均以预编译压缩包分发（不提供 bottle），在 macOS 上仅支持 Apple Silicon。

#### 🟢 graalnode

- **主页**：[GraalJS](https://www.graalvm.org/javascript/)
- **仓库**：[oracle/graaljs](https://github.com/oracle/graaljs)
- **简介**：GraalVM 的 Node.js 实现（安装 `graalnode`）

#### 🐍 graalpy

- **主页**：[GraalPython](https://www.graalvm.org/python/)
- **仓库**：[oracle/graalpython](https://github.com/oracle/graalpython)
- **简介**：GraalVM 的 Python 实现（安装 `graalpy`）

#### 💎 truffleruby

- **主页**：[TruffleRuby](https://github.com/truffleruby/truffleruby)
- **仓库**：[truffleruby/truffleruby](https://github.com/truffleruby/truffleruby)
- **简介**：GraalVM 的 Ruby 实现（安装 `truffleruby`）

### 安全与加密

#### 🔐 macos-totp-cli

- **主页**：[macos-totp-cli](https://github.com/simnalamburt/macos-totp-cli)
- **仓库**：[simnalamburt/macos-totp-cli](https://github.com/simnalamburt/macos-totp-cli)
- **简介**：简单的 TOTP 命令行工具，基于 macOS 钥匙串

#### 🔒 tongsuo

- **主页**：[Tongsuo](https://www.tongsuo.net/)
- **仓库**：[Tongsuo-Project/Tongsuo](https://github.com/Tongsuo-Project/Tongsuo)
- **简介**：现代密码学原语和协议库，支持国密算法

#### 🌐 tscurl

- **主页**：[Tongsuo cURL](https://github.com/Tongsuo-Project/curl)
- **仓库**：[Tongsuo-Project/curl](https://github.com/Tongsuo-Project/curl)
- **简介**：使用 tongsuo 支持 TLCP 的 cURL 工具

#### 🔑 openssl@1.0

- **主页**：[OpenSSL](https://openssl.org/)
- **仓库**：[openssl/openssl](https://github.com/openssl/openssl)
- **简介**：SSL/TLS 加密库 1.0 版本

### 数据库与企业应用

#### 🗄️ oracle-instantclient

- **主页**：[Oracle Instant Client](https://www.oracle.com/database/technologies/instant-client.html)
- **仓库**：N/A
- **简介**：Oracle 数据库即时客户端

#### 🏢 wlp-webprofile8

- **主页**：[WebSphere Liberty](https://www.ibm.com/cloud/websphere-liberty)
- **仓库**：N/A
- **简介**：Jakarta EE 和 MicroProfile 应用服务器（Jakarta EE Web Profile 8）

#### 🏢 wlp-webprofile11

- **主页**：[WebSphere Liberty](https://www.ibm.com/cloud/websphere-liberty)
- **仓库**：N/A
- **简介**：Jakarta EE 和 MicroProfile 应用服务器（Jakarta EE Web Profile 11）

### 实用工具

#### ⌨️ im-select

- **主页**：[im-select](https://github.com/moonfruit/im-select)
- **仓库**：[moonfruit/im-select](https://github.com/moonfruit/im-select)
- **简介**：macOS 输入法选择器

#### ⌨️ macism

- **主页**：[macism](https://github.com/laishulu/macism)
- **仓库**：[laishulu/macism](https://github.com/laishulu/macism)
- **简介**：可靠的命令行 macOS 输入源管理器

#### 🔒 tunblkctl

- **主页**：[tunblkctl](https://github.com/azhuchkov/tunblkctl)
- **仓库**：[azhuchkov/tunblkctl](https://github.com/azhuchkov/tunblkctl)
- **简介**：Tunnelblick（OpenVPN）的命令行前端

#### 📊 btop-glob

- **主页**：[btop](https://github.com/aristocratos/btop)
- **仓库**：[aristocratos/btop](https://github.com/aristocratos/btop)
- **简介**：支持在 `disks_filter` 中使用 `?`、`*` 和 `**` 的系统资源监视器。提供 `btop` 命令，与官方 `btop` 冲突。

#### 📂 lsof-wchar

- **主页**：[lsof](https://github.com/lsof-org/lsof)
- **仓库**：[lsof-org/lsof](https://github.com/lsof-org/lsof)
- **简介**：列出打开的文件，修复了 CJK/UTF-8 宽字符显示问题。提供 `lsof` 命令，与官方 `lsof` 冲突。

#### 🗜️ sevenzip-full

- **主页**：[7-Zip](https://7-zip.org)
- **仓库**：[ip7z/7zip](https://github.com/ip7z/7zip)
- **简介**：支持解压 RAR 的 7-Zip。安装 `7z`、`7za`、`7zr` 和 `7zz`，前三个命令会覆盖 `p7zip` 已有的链接。与官方 `sevenzip` 冲突。

#### 🔧 uutils-selected

- **主页**：[uutils-selected](https://github.com/uutils/coreutils)
- **仓库**：[uutils/coreutils](https://github.com/uutils/coreutils)
- **简介**：跨平台 Rust 重写的 GNU coreutils（精选工具）

## 🎨 Cask 列表

### 应用程序

#### 🖥️ cmux-classic

- **主页**：[cmux](https://www.cmux.dev/)
- **仓库**：[manaflow-ai/cmux](https://github.com/manaflow-ai/cmux)
- **简介**：经典版 cmux 0.x 终端，安装 `cmux.app` 和 `cmux` 命令，与 `cmux` Cask 冲突。

#### 📱 macapk

- **主页**：[Mac.apk](https://github.com/kksimp/Mac.apk)
- **仓库**：[kksimp/Mac.apk](https://github.com/kksimp/Mac.apk)
- **描述**：在 Apple Silicon Mac 上原生运行 Android 应用（需要 macOS 26.4 或更新版本）

#### 🔐 gmcurl

- **主页**：[gmcurl](https://curl.gmssl.cn/)
- **仓库**：N/A
- **简介**：支持 TLCP 的 cURL 工具

#### 🖨️ canon-mf-ufr2-printer

- **主页**：[Canon Support](https://hk.canon/en/support)
- **仓库**：N/A
- **简介**：Canon imageCLASS MF 系列打印机的 UFRII/UFRII LT 驱动程序和实用工具

#### 🌐 sfm@beta

- **主页**：[SFM beta](https://sing-box.sagernet.org/)
- **仓库**：[SagerNet/sing-box](https://github.com/SagerNet/sing-box)
- **简介**：sing-box 通用代理平台的独立客户端

#### 🔀 rebased

- **主页**：[rebased](https://github.com/DetachHead/rebased)
- **仓库**：[DetachHead/rebased](https://github.com/DetachHead/rebased)
- **简介**：基于 JetBrains IDE 的 Git 客户端

#### 🖼️ float

- **主页**：[Float](https://www.float.codes/)
- **仓库**：N/A
- **简介**：轻量级画中画浏览器

#### ☕ graalvm-jdk@latest

- **主页**：[GraalVM](https://www.graalvm.org/)
- **仓库**：N/A
- **简介**：最新版 Oracle GraalVM JDK，包含 Innovation 版本（仅支持 Apple Silicon）

#### 🧭 claude-code-router-app

- **主页**：[Claude Code Router Desktop](https://ccrdesk.top/)
- **仓库**：[musistudio/claude-code-router](https://github.com/musistudio/claude-code-router)
- **简介**：用于在多个模型与供应商之间路由 Claude Code 请求的桌面客户端

#### 🐱 flclash

- **主页**：[FlClash](https://github.com/chen08209/FlClash)
- **仓库**：[chen08209/FlClash](https://github.com/chen08209/FlClash)
- **简介**：基于 ClashMeta 的跨平台代理客户端（未公证，Gatekeeper 可能拦截首次启动）

#### 😊 happier

- **主页**：[Happier](https://happier.dev/)
- **仓库**：[happier-dev/happier](https://github.com/happier-dev/happier)
- **简介**：面向编码 Agent 的跨设备伴侣应用

#### 🖥️ hclient-cli

- **主页**：[LazyCat](https://lazycat.cloud/download)
- **仓库**：N/A
- **简介**：LazyCat 微服务器的命令行客户端

#### 📝 lemminx

- **主页**：[Eclipse LemMinX](https://github.com/eclipse-lemminx/lemminx)
- **仓库**：[redhat-developer/vscode-xml](https://github.com/redhat-developer/vscode-xml)
- **简介**：适用于 Neovim 等 LSP 客户端的独立 XML 语言服务器，无需安装 Java 或 VS Code。

#### 📚 ima

- **主页**：[腾讯 ima](https://ima.qq.com/)
- **仓库**：N/A
- **简介**：用于整理资料、检索知识库和辅助写作的 AI 助手

### 从 homebrew/cask 接管

以下 Cask 于 2026-09-01 被 homebrew/cask 以 `because: :fails_gatekeeper_check` 标记为 disabled。
被 disable 的 Cask 完全无法安装或升级——`brew upgrade` 在判断 `--greedy` 之前就会跳过它，
`brew install` 则直接报错，且没有任何参数或环境变量可以绕过。本仓库接管这些 Cask 并移除了
`disable!`，其中部分版本也已更新。

上游至今仍未对它们签名或公证，因此 **Gatekeeper 依然会拦截**。首次启动时请到「**系统设置 → 隐私与安全性**」中放行；若你愿意承担跳过校验的风险，也可以安装时加 `--no-quarantine`。

在 homebrew/cask 尚未删除同名 Cask 之前，其定义具有更高优先级，因此请使用全名安装：

```bash
brew install --cask moonfruit/tap/geogebra
```

#### 📐 geogebra

- **主页**：[GeoGebra](https://www.geogebra.org/)
- **仓库**：N/A
- **简介**：数学软件，可求解、保存和分享数学问题，绘制函数图像等

#### ⚫ katrain

- **主页**：[KaTrain](https://github.com/sanderland/katrain)
- **仓库**：[sanderland/katrain](https://github.com/sanderland/katrain)
- **简介**：利用 KataGo 的 AI 反馈分析围棋棋局及对弈

#### 📺 macast

- **主页**：[Macast](https://github.com/xfangfang/Macast)
- **仓库**：[xfangfang/Macast](https://github.com/xfangfang/Macast)
- **简介**：DLNA 媒体渲染器，将 Mac 变成 DLNA 投屏接收端

#### 🧲 qbittorrent / qbittorrent@lt20

- **主页**：[qBittorrent](https://www.qbittorrent.org/)
- **仓库**：[qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent)
- **简介**：点对点 BitTorrent 下载客户端。`qbittorrent` 基于 libtorrent 1.2.x（官方默认推荐），
  `qbittorrent@lt20` 基于 libtorrent 2.0.x，完整支持 BitTorrent v2；两者互相冲突，只能装其一

#### 🗜️ rar

- **主页**：[RARLAB](https://www.rarlab.com/)
- **仓库**：N/A
- **简介**：数据压缩与备份工具，提供 `rar` 和 `unrar` 命令

### 字体

#### 🔤 JetBrains Mono 系列

##### font-jetbrains-mono-light

- **主页**：[JetBrains Mono](https://www.jetbrains.com/lp/mono)
- **仓库**：[JetBrains/JetBrainsMono](https://github.com/JetBrains/JetBrainsMono/)
- **简介**：为开发者设计的等宽字体（Variable Font 版本）

##### font-jetbrains-mono-nerd-light

- **主页**：[Nerd Fonts](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts/JetBrainsMono)
- **仓库**：[ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts)
- **简介**：JetBrains Mono Nerd Font 完整版，包含所有字重

#### 🈚 思源黑体系列(Source Han Sans)

##### font-source-han-sans

- **主页**：[Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **仓库**：[adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **简介**：Adobe 思源黑体 - OpenType Pan-CJK 字体（TTC 格式，包含所有语言）

##### font-source-han-sans-cn

- **主页**：[Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **仓库**：[adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **简介**：Adobe 思源黑体中文版（Variable Font）

##### font-source-han-sans-sc

- **主页**：[Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **仓库**：[adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **简介**：Adobe 思源黑体简体中文版（Variable Font）

#### 🈚 思源宋体系列(Source Han Serif)

##### font-source-han-serif

- **主页**：[Source Han Serif](https://github.com/adobe-fonts/source-han-serif)
- **仓库**：[adobe-fonts/source-han-serif](https://github.com/adobe-fonts/source-han-serif)
- **简介**：Adobe 思源宋体 - OpenType Pan-CJK 字体（TTC 格式，包含所有语言）

##### font-source-han-serif-sc

- **主页**：[Source Han Serif](https://github.com/adobe-fonts/source-han-serif)
- **仓库**：[adobe-fonts/source-han-serif](https://github.com/adobe-fonts/source-han-serif)
- **简介**：Adobe 思源宋体简体中文版（Variable Font）

#### 🔤 拼音字体系列

##### font-pinyin-regular

- **主页**：[拼音字体](https://github.com/jaywcjlove/pinyin-font)
- **仓库**：[jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **简介**：拼音字体 - Regular 版本

##### font-pinyin-step

- **主页**：[拼音字体](https://github.com/jaywcjlove/pinyin-font)
- **仓库**：[jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **简介**：拼音字体 - Step 版本

##### font-pinyin-wenkai

- **主页**：[拼音文楷](https://github.com/jeffreyxuan/toneoz-font-pinyin-wenkai)
- **仓库**：[jeffreyxuan/toneoz-font-pinyin-wenkai](https://github.com/jeffreyxuan/toneoz-font-pinyin-wenkai)
- **简介**：ToneOZ 拼音文楷字体，包含拼音注音的中文字体

##### font-pinyin-wenkai-light

- **主页**：[拼音字体](https://github.com/jaywcjlove/pinyin-font)
- **仓库**：[jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **简介**：拼音文楷字体 - Light 版本

## 📚 文档

- `brew help` - Homebrew 帮助
- `man brew` - Homebrew 手册
- [Homebrew 官方文档](https://docs.brew.sh)

## 📄 许可证

所有的 Cask 与 Formula 本身使用 MIT 协议，至于具体的包则参考其本身说明。详情请查看对应的 Formula 和 Cask 文件。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request ！

---

_维护者：[Moonfruit](https://github.com/moonfruit)_
