# WheelOnly

<img src="Resources/WheelOnly.png" alt="WheelOnly 应用图标" width="96">

让 Mac 上的鼠标滚轮用 Windows 式方向上下滚动，同时保留触控板的自然滚动。WheelOnly 是一个轻量的原生菜单栏应用，支持 **macOS 13 及以上**，兼容 Apple 芯片和 Intel Mac。

[下载 WheelOnly.dmg](https://github.com/Dominic-Feiyang-Li/WheelOnly/releases/latest/download/WheelOnly.dmg) · [常见问题](#常见问题) · [所有版本](https://github.com/Dominic-Feiyang-Li/WheelOnly/releases) · [English](#english)

## 安装与使用

1. 打开下载的 `WheelOnly.dmg`，把 **WheelOnly** 拖到窗口里的「应用程序」，再从「应用程序」打开 WheelOnly。
2. 点菜单栏的鼠标图标，选择 **打开辅助功能设置…**，为 WheelOnly 开启权限。如果没有看到 WheelOnly，点 **＋** 从「应用程序」添加它。
3. 在 **系统设置 → 触控板 → 滚动与缩放** 中开启「自然滚动」，就可以同时使用自然触控板滚动和 Windows 式的鼠标滚轮方向。如果你习惯其他触控板方向，保留自己喜欢的设置即可。

滚轮反转默认开启。点菜单栏里的 **反转鼠标滚轮上下方向** 可随时暂停或恢复。

## 常见问题

### 打开了，但没有窗口或滚轮没反转

WheelOnly 的控件在屏幕顶部的菜单栏。先确认是从「应用程序」打开的 WheelOnly，再点鼠标图标，确认 **反转鼠标滚轮上下方向** 已勾选。如果菜单显示 **打开辅助功能设置…**，请为 WheelOnly 开启辅助功能权限。如果显示 **反转暂未生效，点此重试**，授权后点一下该选项，或退出 WheelOnly 再打开。

### 升级后，辅助功能开着也没生效

新版的签名可能与 macOS 保存的旧授权不匹配，即使列表里的开关显示为开启。

1. 从菜单栏退出 WheelOnly。
2. 到 **系统设置 → 隐私与安全性 → 辅助功能**，选中旧的 WheelOnly 记录，点 **－** 移除。
3. 点 **＋**，从「应用程序」里重新添加 WheelOnly，打开权限开关，再启动 WheelOnly。

[Apple 的辅助功能授权指南](https://support.apple.com/zh-cn/guide/mac-help/mh43185/mac)

### macOS 拦截了首次打开

发布包采用 ad hoc 签名，未经过 Apple 公证。确认文件来自本仓库后，先尝试打开应用，再到 **系统设置 → 隐私与安全性** 找到 WheelOnly，点 **仍要打开** 并按提示确认。[Apple 的打开应用指南](https://support.apple.com/zh-cn/102445)

### 已启用，但鼠标滚轮方向还是不对

先把系统滚动方向调成你希望触控板使用的方向。若想要触控板自然滚动、鼠标滚轮像 Windows，就在 **系统设置 → 触控板 → 滚动与缩放** 中开启「自然滚动」。如果还运行着别的滚轮反转工具，先退出它们再测试。若鼠标驱动开启了平滑滚动，可以暂时关闭后再试。部分驱动会把实体滚轮转换为连续滚动，WheelOnly 会原样传递这种事件。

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

### Troubleshooting

**The app opened but I see no window, or scrolling did not change.** Open WheelOnly from Applications and click the mouse icon in the menu bar. Check **Reverse mouse wheel**. If you see **Open Accessibility Settings…**, grant WheelOnly permission. If you see **Retry enabling reversal**, choose it after granting permission or quit and reopen the app.

**Reversal stopped after an upgrade, even though Accessibility is enabled.** macOS may still have the permission record for the previous build. Quit WheelOnly, go to **System Settings → Privacy & Security → Accessibility**, and remove the old WheelOnly entry with **−**. Use **＋** to add WheelOnly from Applications again, turn on permission, and reopen it. [Apple’s Accessibility permissions guide](https://support.apple.com/guide/mac-help/mh43185/mac)

**macOS blocked the first launch.** The download is ad hoc signed and has no Apple notarization. If you trust the download, try opening the app, then go to **System Settings → Privacy & Security** and use **Open Anyway**. [Apple’s guide to opening apps safely](https://support.apple.com/en-us/102445)

**Reversal is enabled but the wheel direction is still wrong.** Set the system scroll direction the way you want it for your trackpad. For natural trackpad scrolling and Windows-style wheel direction, turn on **Natural scrolling** under **System Settings → Trackpad → Scroll & Zoom**. Quit any other wheel reversal tools and test again. If your mouse driver has a smooth-scrolling option, try turning it off. Some drivers generate continuous scroll events, which WheelOnly passes through.

WheelOnly handles discrete vertical wheel events. Horizontal scrolling and continuous scrolling from trackpads, Magic Mouse, and some mouse drivers pass through. Accessibility permission lets the app modify wheel events. WheelOnly has no network features or telemetry.

To build the universal app and ZIP into `dist/`, run `bash build.sh` on a Mac with the Xcode Command Line Tools. Run `bash package-dmg.sh` afterward to create the DMG.
