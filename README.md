# 🌙 Moonfruit Tap

> **[中文文档](README_zh.md)** | **English**

This is a personal Homebrew Tap repository that contains packages and fonts not included in the official repository.

## 📦 Installation

### Add Tap

```bash
brew tap moonfruit/tap
```

### Install Packages

```bash
brew install moonfruit/tap/<formula>
# or
brew install --cask moonfruit/tap/<cask>
```

### Update / Uninstall

```bash
brew update && brew upgrade
brew uninstall moonfruit/tap/<formula>
brew untap moonfruit/tap        # remove the tap entirely
```

## 🍺 Formula List

### Applications & Tools

#### 🎨 aseprite

- **Homepage**: [Aseprite](https://www.aseprite.org/)
- **Repository**: [aseprite/aseprite](https://github.com/aseprite/aseprite)
- **Description**: Pixel art and animation editor for macOS (Apple Silicon and Intel) and Linux (x86_64). Built locally for personal use. The [Aseprite EULA](https://github.com/aseprite/aseprite/blob/main/EULA.txt) prohibits redistribution of compiled builds.

#### 🌐 browse

- **Homepage**: [browse](https://github.com/anomalyco/browse)
- **Repository**: [anomalyco/browse](https://github.com/anomalyco/browse)
- **Description**: Native CLI and MCP server for browser automation. Run `browse install` to configure your agents. Homebrew manages CLI updates. The Chromium extension is installed separately.

#### 📱 swipt

- **Homepage**: [Swipt](https://swipt.io/)
- **Repository**: [swipt-automation/swipt](https://github.com/swipt-automation/swipt)
- **Description**: Host CLI for mobile device automation. Run `swipt driver` to serve the Swipt API and MCP for a connected device.

#### 🔌 ccstatusline

- **Homepage**: [ccstatusline](https://github.com/sirmalloc/ccstatusline)
- **Repository**: [sirmalloc/ccstatusline](https://github.com/sirmalloc/ccstatusline)
- **Description**: Status line formatter for Claude Code

#### 🧠 claude-mem

- **Homepage**: [claude-mem](https://github.com/thedotmack/claude-mem)
- **Repository**: [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem)
- **Description**: Persistent memory compression system for Claude Code (run `claude-mem install` to register the plugin)

#### 🔍 lmfpd

- **Homepage**: [Dubias](https://lm.ikale.io/)
- **Repository**: [Ikaleio/dubias](https://github.com/Ikaleio/dubias)
- **Description**: Detect language model fingerprints and collect reference samples with `fpd`.

#### 🦑 cuttle

- **Homepage**: [Cuttle](https://github.com/ginuerzh/cuttle)
- **Repository**: [ginuerzh/cuttle](https://github.com/ginuerzh/cuttle)
- **Description**: Self-hosted LLM gateway with an embedded web console for routing requests across providers and monitoring usage.

#### 🛠️ gitee

- **Homepage**: [Gitee CLI](https://gitee.com/oschina/gitee-cli)
- **Repository**: [oschina/gitee-cli](https://gitee.com/oschina/gitee-cli)
- **Description**: Manage Gitee repositories, issues, pull requests, and releases with the `gitee` command.

#### 🌐 sing-box-beta

- **Homepage**: [sing-box](https://sing-box.sagernet.org/)
- **Repository**: [SagerNet/sing-box](https://github.com/SagerNet/sing-box)
- **Description**: Universal proxy platform supporting multiple protocols for network proxying (beta/alpha)

#### 🌐 sing-box-ref1nd

- **Homepage**: [moonfruit/sing-box](https://github.com/moonfruit/sing-box)
- **Repository**: [moonfruit/sing-box](https://github.com/moonfruit/sing-box) (fork of [reF1nd/sing-box](https://github.com/reF1nd/sing-box))
- **Description**: Universal proxy platform supporting multiple protocols for network proxying (reF1nd variant)

#### 🪵 sing2seq

- **Homepage**: [sing2seq](https://github.com/moonfruit/sing2seq)
- **Repository**: [moonfruit/sing2seq](https://github.com/moonfruit/sing2seq)
- **Description**: Transporter that forwards sing-box logs to a Seq server

#### 🪵 seqcli

- **Homepage**: [Seq](https://datalust.co/seq)
- **Repository**: [datalust/seqcli](https://github.com/datalust/seqcli)
- **Description**: Command-line client for Seq structured logging

#### 🗺️ geo

- **Homepage**: [geo](https://github.com/MetaCubeX/geo)
- **Repository**: [MetaCubeX/geo](https://github.com/MetaCubeX/geo)
- **Description**: Geographic resource manager for managing IP geolocation databases and routing rules

#### 🌐 ethr

- **Homepage**: [ethr](https://github.com/microsoft/ethr)
- **Repository**: [microsoft/ethr](https://github.com/microsoft/ethr)
- **Description**: Comprehensive network measurement tool supporting TCP, UDP, and ICMP protocols

#### ✍️ inkos

- **Homepage**: [inkos](https://github.com/Narcooo/inkos)
- **Repository**: [Narcooo/inkos](https://github.com/Narcooo/inkos)
- **Description**: Autonomous novel-writing CLI AI agent

#### 💬 imsg

- **Homepage**: [imsg](https://github.com/openclaw/imsg)
- **Repository**: [openclaw/imsg](https://github.com/openclaw/imsg)
- **Description**: Send and read iMessage / SMS from the terminal

#### ✅ remindctl

- **Homepage**: [remindctl](https://github.com/openclaw/remindctl)
- **Repository**: [openclaw/remindctl](https://github.com/openclaw/remindctl)
- **Description**: Fast CLI for Apple Reminders

#### 📄 officecli-bundled

- **Homepage**: [OfficeCLI](https://officecli.ai)
- **Repository**: [iOfficeAI/OfficeCLI](https://github.com/iOfficeAI/OfficeCLI)
- **Description**: AI-friendly CLI for Office documents (.docx, .xlsx, .pptx)

#### 📊 quota-mux

- **Homepage**: [quota-mux](https://github.com/moonfruit/quota-mux)
- **Repository**: [moonfruit/quota-mux](https://github.com/moonfruit/quota-mux)
- **Description**: HTTP service aggregating subscription quotas of several providers for T3 Code

#### 💬 t3-code-frontend

- **Homepage**: [T3 Code](https://github.com/pingdotgg/t3code)
- **Repository**: [pingdotgg/t3code](https://github.com/pingdotgg/t3code)
- **Description**: Custom T3 Code frontend with per-reply model IDs and compact account labels
- **Setup**: In T3 Code, open **View → Use Custom Frontend…** and select the folder printed by `echo "$(brew --prefix)/var/t3-code-frontend"`. This folder persists across upgrades and remains after uninstall.

### Programming Tools

#### 💻 impl

- **Homepage**: [impl](https://github.com/josharian/impl)
- **Repository**: [josharian/impl](https://github.com/josharian/impl)
- **Description**: Go method stub generator for automatically generating interface implementation code

#### 🕸️ codegraph

- **Homepage**: [codegraph](https://github.com/colbymchenry/codegraph)
- **Repository**: [colbymchenry/codegraph](https://github.com/colbymchenry/codegraph)
- **Description**: Local-first code intelligence for AI agents via MCP

#### 🔬 rea-agents

- **Homepage**: [rea](https://github.com/morluto/rea)
- **Repository**: [morluto/rea](https://github.com/morluto/rea)
- **Description**: Reverse engineer anything from your terminal or agent via CLI and MCP (installs `rea`)

#### 🛰️ sonarqube-mcp-server

- **Homepage**: [sonarqube-mcp-server](https://github.com/SonarSource/sonarqube-mcp-server)
- **Repository**: [SonarSource/sonarqube-mcp-server](https://github.com/SonarSource/sonarqube-mcp-server)
- **Description**: Code quality and security tools for AI agents via SonarQube

#### 🖼️ zai-mcp-server

- **Homepage**: [Z.AI Docs](https://docs.z.ai/)
- **Repository**: N/A
- **Description**: MCP server for Z.AI image and video analysis

#### 🔤 cspell-lsp

- **Homepage**: [cspell-lsp](https://github.com/moonfruit/cspell-lsp)
- **Repository**: [moonfruit/cspell-lsp](https://github.com/moonfruit/cspell-lsp)
- **Description**: Language server for spell checking source code with CSpell

#### 📝 marksman-bundled

- **Homepage**: [Marksman](https://github.com/artempyanykh/marksman)
- **Repository**: [artempyanykh/marksman](https://github.com/artempyanykh/marksman)
- **Description**: Language Server Protocol for Markdown

#### 🪟 zenity-go

- **Homepage**: [zenity](https://pkg.go.dev/github.com/ncruces/zenity)
- **Repository**: [ncruces/zenity](https://github.com/ncruces/zenity)
- **Description**: Zenity dialogs for Go on Windows, macOS and Linux

#### ⌨️ ngrrram

- **Homepage**: [ngrrram](https://github.com/wintermute-cell/ngrrram/)
- **Repository**: [wintermute-cell/ngrrram](https://github.com/wintermute-cell/ngrrram)
- **Description**: TUI typing practice tool for improving typing speed and learning new keyboard layouts

#### 🛠️ lzc-cli

- **Homepage**: [lzc-cli](https://www.npmjs.com/package/@lazycatcloud/lzc-cli)
- **Repository**: N/A
- **Description**: Lazycat hardware client tool

#### 🐹 gotools

- **Homepage**: [gotools](https://github.com/moonfruit/gotools)
- **Repository**: [moonfruit/gotools](https://github.com/moonfruit/gotools)
- **Description**: Monorepo of small Go command-line utilities

#### ☕ gwt@2.4 / gwt@2.5 / gwt@2.6 / gwt@2.7

- **Homepage**: [GWT Project](https://www.gwtproject.org/)
- **Repository**: [gwtproject/gwt](https://github.com/gwtproject/gwt)
- **Description**: Google Web Toolkit (versioned, keg-only). Pick the version matching the Java/legacy project you need

#### ☕ lombok

- **Homepage**: [Project Lombok](https://projectlombok.org/)
- **Repository**: [projectlombok/lombok](https://github.com/projectlombok/lombok)
- **Description**: Generate Java boilerplate from annotations. Includes the `lombok` CLI.
  The Java agent for Eclipse JDT LS stays at `$(brew --prefix)/opt/lombok/libexec/lombok.jar` across upgrades.

### Language Runtimes

Oracle GraalVM runtimes. They are shipped as prebuilt archives (no bottles),
and on macOS they are available for Apple Silicon only.

#### 🟢 graalnode

- **Homepage**: [GraalJS](https://www.graalvm.org/javascript/)
- **Repository**: [oracle/graaljs](https://github.com/oracle/graaljs)
- **Description**: GraalVM implementation of Node.js (installs `graalnode`)

#### 🐍 graalpy

- **Homepage**: [GraalPython](https://www.graalvm.org/python/)
- **Repository**: [oracle/graalpython](https://github.com/oracle/graalpython)
- **Description**: GraalVM implementation of Python (installs `graalpy`)

#### 💎 truffleruby

- **Homepage**: [TruffleRuby](https://github.com/truffleruby/truffleruby)
- **Repository**: [truffleruby/truffleruby](https://github.com/truffleruby/truffleruby)
- **Description**: GraalVM implementation of Ruby (installs `truffleruby`)

### Security & Encryption

#### 🔐 macos-totp-cli

- **Homepage**: [macos-totp-cli](https://github.com/simnalamburt/macos-totp-cli)
- **Repository**: [simnalamburt/macos-totp-cli](https://github.com/simnalamburt/macos-totp-cli)
- **Description**: Simple TOTP command-line tool based on macOS Keychain

#### 🔒 tongsuo

- **Homepage**: [Tongsuo](https://www.tongsuo.net/)
- **Repository**: [Tongsuo-Project/Tongsuo](https://github.com/Tongsuo-Project/Tongsuo)
- **Description**: Modern cryptographic primitives and protocols library with support for
  Chinese national cryptographic algorithms

#### 🌐 tscurl

- **Homepage**: [Tongsuo cURL](https://github.com/Tongsuo-Project/curl)
- **Repository**: [Tongsuo-Project/curl](https://github.com/Tongsuo-Project/curl)
- **Description**: cURL tool with TLCP support using Tongsuo

#### 🔑 openssl@1.0

- **Homepage**: [OpenSSL](https://openssl.org/)
- **Repository**: [openssl/openssl](https://github.com/openssl/openssl)
- **Description**: SSL/TLS encryption library version 1.0

### Database & Enterprise Applications

#### 🗄️ oracle-instantclient

- **Homepage**: [Oracle Instant Client](https://www.oracle.com/database/technologies/instant-client.html)
- **Repository**: N/A
- **Description**: Oracle Database instant client

#### 🏢 wlp-webprofile8

- **Homepage**: [WebSphere Liberty](https://www.ibm.com/cloud/websphere-liberty)
- **Repository**: N/A
- **Description**: Jakarta EE and MicroProfile application server (Jakarta EE Web Profile 8)

#### 🏢 wlp-webprofile11

- **Homepage**: [WebSphere Liberty](https://www.ibm.com/cloud/websphere-liberty)
- **Repository**: N/A
- **Description**: Jakarta EE and MicroProfile application server (Jakarta EE Web Profile 11)

### Utilities

#### ⌨️ im-select

- **Homepage**: [im-select](https://github.com/moonfruit/im-select)
- **Repository**: [moonfruit/im-select](https://github.com/moonfruit/im-select)
- **Description**: macOS input methods selector

#### ⌨️ macism

- **Homepage**: [macism](https://github.com/laishulu/macism)
- **Repository**: [laishulu/macism](https://github.com/laishulu/macism)
- **Description**: Reliable CLI macOS input source manager

#### 🔒 tunblkctl

- **Homepage**: [tunblkctl](https://github.com/azhuchkov/tunblkctl)
- **Repository**: [azhuchkov/tunblkctl](https://github.com/azhuchkov/tunblkctl)
- **Description**: Command-line frontend for Tunnelblick (OpenVPN)

#### 📊 btop-glob

- **Homepage**: [btop](https://github.com/aristocratos/btop)
- **Repository**: [aristocratos/btop](https://github.com/aristocratos/btop)
- **Description**: Resource monitor with `?`, `*` and `**` support in `disks_filter`. Installs `btop` and conflicts with the `btop` formula.

#### 📂 lsof-wchar

- **Homepage**: [lsof](https://github.com/lsof-org/lsof)
- **Repository**: [lsof-org/lsof](https://github.com/lsof-org/lsof)
- **Description**: Lists open files with corrected CJK/UTF-8 display widths. Installs `lsof` and conflicts with the `lsof` formula.

#### 🗜️ sevenzip-full

- **Homepage**: [7-Zip](https://7-zip.org)
- **Repository**: [ip7z/7zip](https://github.com/ip7z/7zip)
- **Description**: 7-Zip with RAR extraction. Installs `7z`, `7za`, `7zr` and `7zz`, replacing the first three command links if `p7zip` is already linked. Conflicts with `sevenzip`.

#### 🔧 uutils-selected

- **Homepage**: [uutils-selected](https://github.com/uutils/coreutils)
- **Repository**: [uutils/coreutils](https://github.com/uutils/coreutils)
- **Description**: Cross-platform Rust reimplementation of GNU coreutils (selected utilities)

## 🎨 Cask List

### Applications

#### 🖥️ cmux-classic

- **Homepage**: [cmux](https://www.cmux.dev/)
- **Repository**: [manaflow-ai/cmux](https://github.com/manaflow-ai/cmux)
- **Description**: Classic cmux 0.x terminal. Installs `cmux.app` and the `cmux` CLI. Conflicts with the `cmux` cask.

#### 📱 macapk

- **Homepage**: [Mac.apk](https://github.com/kksimp/Mac.apk)
- **Repository**: [kksimp/Mac.apk](https://github.com/kksimp/Mac.apk)
- **Description**: Run Android apps natively on Apple Silicon Macs (requires macOS 26.4 or later)

#### 🔐 gmcurl

- **Homepage**: [gmcurl](https://curl.gmssl.cn/)
- **Repository**: N/A
- **Description**: cURL tool with TLCP support

#### 🖨️ canon-mf-ufr2-printer

- **Homepage**: [Canon Support](https://hk.canon/en/support)
- **Repository**: N/A
- **Description**: UFRII/UFRII LT driver and utilities for Canon imageCLASS MF series printers

#### 🌐 sfm@beta

- **Homepage**: [SFM beta](https://sing-box.sagernet.org/)
- **Repository**: [SagerNet/sing-box](https://github.com/SagerNet/sing-box)
- **Description**: Standalone client for sing-box, the universal proxy platform

#### 🔀 rebased

- **Homepage**: [rebased](https://github.com/DetachHead/rebased)
- **Repository**: [DetachHead/rebased](https://github.com/DetachHead/rebased)
- **Description**: JetBrains-based Git client

#### 🖼️ float

- **Homepage**: [Float](https://www.float.codes/)
- **Repository**: N/A
- **Description**: Lightweight picture-in-picture browser

#### ☕ graalvm-jdk@latest

- **Homepage**: [GraalVM](https://www.graalvm.org/)
- **Repository**: N/A
- **Description**: Latest Oracle GraalVM JDK, including Innovation releases (Apple Silicon only)

#### 🧭 claude-code-router-app

- **Homepage**: [Claude Code Router Desktop](https://ccrdesk.top/)
- **Repository**: [musistudio/claude-code-router](https://github.com/musistudio/claude-code-router)
- **Description**: Desktop client for routing Claude Code requests across models and providers

#### 🐱 flclash

- **Homepage**: [FlClash](https://github.com/chen08209/FlClash)
- **Repository**: [chen08209/FlClash](https://github.com/chen08209/FlClash)
- **Description**: Multi-platform proxy client based on ClashMeta (not notarized, Gatekeeper may block the first launch)

#### 😊 happier

- **Homepage**: [Happier](https://happier.dev/)
- **Repository**: [happier-dev/happier](https://github.com/happier-dev/happier)
- **Description**: Cross-device companion for coding agents

#### 🖥️ hclient-cli

- **Homepage**: [LazyCat](https://lazycat.cloud/download)
- **Repository**: N/A
- **Description**: Command-line client for LazyCat MicroServer

#### 📝 lemminx

- **Homepage**: [Eclipse LemMinX](https://github.com/eclipse-lemminx/lemminx)
- **Repository**: [redhat-developer/vscode-xml](https://github.com/redhat-developer/vscode-xml)
- **Description**: Standalone XML language server for Neovim and other LSP clients. No Java or VS Code required.

#### 📚 ima

- **Homepage**: [Tencent ima](https://ima.qq.com/)
- **Repository**: N/A
- **Description**: AI assistant for organizing documents, searching your knowledge base and drafting text

### Adopted from homebrew/cask

homebrew/cask disabled the casks below on 2026-09-01 with `because: :fails_gatekeeper_check`.
A disabled cask cannot be installed or upgraded at all — `brew upgrade` skips it before
`--greedy` is even considered, and `brew install` raises outright, with no flag or environment
variable to override. They are adopted here with the `disable!` stanza removed; some are also
updated beyond the homebrew/cask version.

Upstream still ships these unsigned or un-notarized, so **Gatekeeper will block them**. Approve
the app on first launch under **System Settings → Privacy & Security**, or install with
`--no-quarantine` if you accept the risk of skipping that check.

While homebrew/cask still carries the same tokens, its definitions take priority, so install these by full name:

```bash
brew install --cask moonfruit/tap/geogebra
```

#### 📐 geogebra

- **Homepage**: [GeoGebra](https://www.geogebra.org/)
- **Repository**: N/A
- **Description**: Solve, save and share math problems, graph functions, etc

#### ⚫ katrain

- **Homepage**: [KaTrain](https://github.com/sanderland/katrain)
- **Repository**: [sanderland/katrain](https://github.com/sanderland/katrain)
- **Description**: Analyze and play Go games with AI feedback from KataGo

#### 📺 macast

- **Homepage**: [Macast](https://github.com/xfangfang/Macast)
- **Repository**: [xfangfang/Macast](https://github.com/xfangfang/Macast)
- **Description**: DLNA media renderer, turning your Mac into a DLNA screen casting receiver

#### 🧲 qbittorrent / qbittorrent@lt20

- **Homepage**: [qBittorrent](https://www.qbittorrent.org/)
- **Repository**: [qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent)
- **Description**: Peer to peer BitTorrent client. `qbittorrent` uses libtorrent 1.2.x (upstream's
  default); `qbittorrent@lt20` uses libtorrent 2.0.x for full BitTorrent v2 support. They conflict,
  so install only one

#### 🗜️ rar

- **Homepage**: [RARLAB](https://www.rarlab.com/)
- **Repository**: N/A
- **Description**: Archive manager for data compression and backups, providing the `rar` and `unrar` commands

### Fonts

#### 🔤 JetBrains Mono Series

##### font-jetbrains-mono-light

- **Homepage**: [JetBrains Mono](https://www.jetbrains.com/lp/mono)
- **Repository**: [JetBrains/JetBrainsMono](https://github.com/JetBrains/JetBrainsMono/)
- **Description**: Monospace font designed for developers (Variable Font version)

##### font-jetbrains-mono-nerd-light

- **Homepage**: [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts/JetBrainsMono)
- **Repository**: [ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts)
- **Description**: JetBrains Mono Nerd Font complete version with all font weights

#### 🈚 Source Han Sans Series

##### font-source-han-sans

- **Homepage**: [Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **Repository**: [adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **Description**: Adobe Source Han Sans - OpenType Pan-CJK font (TTC format, all languages included)

##### font-source-han-sans-cn

- **Homepage**: [Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **Repository**: [adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **Description**: Adobe Source Han Sans Chinese version (Variable Font)

##### font-source-han-sans-sc

- **Homepage**: [Source Han Sans](https://github.com/adobe-fonts/source-han-sans)
- **Repository**: [adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)
- **Description**: Adobe Source Han Sans Simplified Chinese version (Variable Font)

#### 🈚 Source Han Serif Series

##### font-source-han-serif

- **Homepage**: [Source Han Serif](https://github.com/adobe-fonts/source-han-serif)
- **Repository**: [adobe-fonts/source-han-serif](https://github.com/adobe-fonts/source-han-serif)
- **Description**: Adobe Source Han Serif - OpenType Pan-CJK font (TTC format, all languages included)

##### font-source-han-serif-sc

- **Homepage**: [Source Han Serif](https://github.com/adobe-fonts/source-han-serif)
- **Repository**: [adobe-fonts/source-han-serif](https://github.com/adobe-fonts/source-han-serif)
- **Description**: Adobe Source Han Serif Simplified Chinese version (Variable Font)

#### 🔤 Pinyin Font Series

##### font-pinyin-regular

- **Homepage**: [Pinyin Font](https://github.com/jaywcjlove/pinyin-font)
- **Repository**: [jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **Description**: Pinyin font - Regular version

##### font-pinyin-step

- **Homepage**: [Pinyin Font](https://github.com/jaywcjlove/pinyin-font)
- **Repository**: [jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **Description**: Pinyin font - Step version

##### font-pinyin-wenkai

- **Homepage**: [Pinyin Wenkai](https://github.com/jeffreyxuan/toneoz-font-pinyin-wenkai)
- **Repository**: [jeffreyxuan/toneoz-font-pinyin-wenkai](https://github.com/jeffreyxuan/toneoz-font-pinyin-wenkai)
- **Description**: ToneOZ Pinyin Wenkai font, Chinese font with pinyin annotations

##### font-pinyin-wenkai-light

- **Homepage**: [Pinyin Font](https://github.com/jaywcjlove/pinyin-font)
- **Repository**: [jaywcjlove/pinyin-font](https://github.com/jaywcjlove/pinyin-font)
- **Description**: Pinyin Wenkai font - Light version

## 📚 Documentation

- `brew help` - Homebrew help
- `man brew` - Homebrew manual
- [Homebrew Official Documentation](https://docs.brew.sh)

## 📄 License

All Casks and Formulae themselves are licensed under the MIT License. However, each package follows
its respective license. Please check the corresponding Formula and Cask files for details.

## 🤝 Contributing

Issues and Pull Requests are welcome!

---

_Maintainer: [Moonfruit](https://github.com/moonfruit)_
