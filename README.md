# WheelOnly

<img src="Resources/WheelOnly.png" alt="WheelOnly 应用图标" width="96">

让 Mac 上的鼠标滚轮用 Windows 式方向上下滚动，同时保留触控板的自然滚动。WheelOnly 是一个轻量的原生菜单栏应用，支持 **macOS 13 及以上**，兼容 Apple 芯片和 Intel Mac。

[下载 WheelOnly.dmg](https://github.com/Dominic-Feiyang-Li/WheelOnly/releases/latest/download/WheelOnly.dmg) · [所有版本](https://github.com/Dominic-Feiyang-Li/WheelOnly/releases) · [English](#english)

## 安装与使用

1. 打开下载的 `WheelOnly.dmg`，把 **WheelOnly** 拖到窗口里的「应用程序」，再从「应用程序」打开 WheelOnly。
2. 点菜单栏的鼠标图标，选择 **打开辅助功能设置…**，为 WheelOnly 开启权限。如果没有看到 WheelOnly，点 **＋** 从「应用程序」添加它。
3. 在 **系统设置 → 触控板 → 滚动与缩放** 中开启「自然滚动」，就可以同时使用自然触控板滚动和 Windows 式的鼠标滚轮方向。如果你习惯其他触控板方向，保留自己喜欢的设置即可。

滚轮反转默认开启。点菜单栏里的 **反转鼠标滚轮上下方向** 可随时暂停或恢复。

下载包采用 ad hoc 签名，未经过 Apple 公证。如果 macOS 在首次打开时拦截了应用，在确认它来自本仓库后，可到 **系统设置 → 隐私与安全性** 中选择「仍要打开」。[Apple 的打开应用指南](https://support.apple.com/zh-cn/102445)

## 支持范围

WheelOnly 针对普通滚轮产生的离散垂直滚动。触控板、Magic Mouse 这类触控设备、横向滚动，以及某些鼠标驱动生成的连续滚动，都沿用原来的方向。辅助功能权限用于修改滚轮事件，应用没有联网功能或遥测。

## 从源码构建

在安装了 Xcode 命令行工具的 Mac 上，从仓库根目录运行下面的命令。

```sh
bash build.sh
```

脚本会在 `dist/` 生成通用版 `WheelOnly.app` 和 ZIP。接着运行 `bash package-dmg.sh` 可生成 `dist/WheelOnly.dmg`。

## English

WheelOnly is a native menu bar app that reverses vertical scrolling on a conventional mouse wheel while keeping your trackpad’s scroll direction. It runs on macOS 13 or later on Apple silicon and Intel Macs.

1. Open the downloaded `WheelOnly.dmg`, drag **WheelOnly** onto Applications in the disk image window, then open WheelOnly from Applications. [Download WheelOnly.dmg](https://github.com/Dominic-Feiyang-Li/WheelOnly/releases/latest/download/WheelOnly.dmg)
2. Click the mouse icon in the menu bar and choose **Open Accessibility Settings…**. Enable WheelOnly, or use **＋** to add it from Applications.
3. Keep **Natural scrolling** on in **System Settings → Trackpad → Scroll & Zoom** for natural trackpad scrolling and Windows-style wheel direction. Use **Reverse mouse wheel** in the menu bar to pause or resume.

The download is ad hoc signed and has no Apple notarization. If Gatekeeper blocks the first launch and you trust the download, use **Open Anyway** in **System Settings → Privacy & Security**. [Apple’s guide to opening apps safely](https://support.apple.com/en-us/102445)

WheelOnly handles discrete vertical wheel events. Horizontal scrolling and continuous scrolling from trackpads, Magic Mouse, and some mouse drivers pass through. Accessibility permission lets the app modify wheel events. WheelOnly has no network features or telemetry.

To build the universal app and ZIP into `dist/`, run `bash build.sh` on a Mac with the Xcode Command Line Tools. Run `bash package-dmg.sh` afterward to create the DMG.
