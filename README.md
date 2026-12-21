# Devilsparta Homebrew Tap

Official Homebrew casks for Apple silicon Macs running macOS 14 Sonoma or later.<br>
适用于 Apple 芯片 Mac 的官方 Homebrew 安装源，需要 macOS 14 Sonoma 或更高版本。

## Install · 安装

**[AgentCurtain](https://github.com/Devilsparta/AgentCurtain)** — 3D privacy curtain for desktop agents, including the `agent-curtain` and `curtain` commands.<br>
为桌面智能体提供 3D 隐私幕布，同时安装 `agent-curtain` 和 `curtain` 两个命令。

```bash
brew install --cask devilsparta/tap/agent-curtain
```

The curtain hides the desktop but leaves the Mac unlocked. Press **⌃⌘Q** to lock it before you leave.<br>
幕布只遮挡画面，Mac 仍处于解锁状态。离开时请按 **⌃⌘Q** 锁定系统。

**[OpenScepter](https://github.com/Devilsparta/OpenScepter)** — Menu bar dictation, voice editing and window switching.<br>
在菜单栏使用语音输入、改稿和窗口切换。

```bash
brew install --cask devilsparta/tap/open-scepter
```

## First launch · 首次打开

Both apps are ad-hoc signed and have not been notarized by Apple. If macOS blocks the first launch, verify the download and source before choosing **System Settings → Privacy & Security → Open Anyway**. Stop if the file appears damaged or unsafe.

两款应用均采用临时签名，未经 Apple 公证。若首次打开受阻，请先核实下载文件与来源，再到 **系统设置 → 隐私与安全性 → 仍要打开** 放行。若提示文件损坏或存在安全风险，请停止安装。

## Update or remove · 更新或卸载

Quit the app first. Replace `agent-curtain` with `open-scepter` for OpenScepter.<br>
请先退出应用。要管理 OpenScepter，请把下面的 `agent-curtain` 换成 `open-scepter`。

```bash
brew upgrade --cask devilsparta/tap/agent-curtain
brew uninstall --cask devilsparta/tap/agent-curtain
```

Use `--zap` only if you also want to discard saved data, including OpenScepter credentials and dictation history.<br>
仅当你也要清除本地数据时才加 `--zap`。这会移除对应应用的配置，包括 OpenScepter 保存的凭据与听写历史。

[MIT License](LICENSE)
