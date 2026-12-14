# HP ZHAN 66 Pro 14 G5 OpenCore EFI

[简体中文](#简体中文) · [English](#english)

## 简体中文

适用于惠普战 66 五代 14 英寸 Intel 版，主板 HP 8979，处理器 Core i5-1240P，核显 Iris Xe（`8086:46A6`）。当前目标是引导已安装的 macOS Tahoe 26.7.3（`25G342`）。 [惠普机型规格](https://support.hp.com/ca-en/document/ish_6000404-6000449-16) · [惠普社区的 8979 配置记录](https://h30471.www3.hp.com/t5/bi-ji-ben-dian-nao/zhan66wu-daii5-1240P-ban-dai-ji-hao-dian-hen-kuai/m-p/1163954)

### 功能状态

以下结果来自参考机器上正在运行的系统，核对日期为 2026-12-14。仓库中的脱敏 EFI 已通过静态校验，仍待从 U 盘实际启动验证。

| 项目 | 状态 | 说明 |
| --- | --- | --- |
| 内屏和核显加速 | 可用 | 内屏 1920 × 1080 @ 60 Hz，系统报告 Metal 2。依赖 WhateverXe 和系统内的 WhateverXe Graphics。 |
| Intel Wi-Fi | 可用 | `en0` 已连接并承担默认网络路由，加载 ForbiddenItlwm。 |
| 电池状态 | 可用 | 系统能读出电量、充放电状态和预计剩余时间。 |
| 键盘和触控板 | 已识别 | PS/2 键盘与 I²C 多点触控均已注册。快捷键和全部手势待验证。 |
| 扬声器、耳机和内置麦克风 | 已识别 | 系统内的 VoodooHDA-SOF 提供这些端点，扬声器已选为默认输出。试听、耳机插拔和录音质量待验证。 |
| 蓝牙、AirDrop 和接力 | 部分验证 | 蓝牙控制器已开启，BTLEAdvFixup 和 AWDL 已加载。蓝牙音频、AirDrop 双向传输和接力待验证。 |
| 摄像头和 USB | 已识别 | 系统识别 HP HD Camera 和 USB 2/3 控制器端口。摄像头画面及各外部接口的速率待验证。 |
| 有线网、HDMI、USB-C 视频输出 | 待验证 | 系统识别有线网接口。网线传输、外接屏及热插拔待验证。 |
| 睡眠和唤醒 | 有已知问题 | 日志确认能进入 Deep Idle 并唤醒，也记录过 `0x0000001F` 固件睡眠失败。多轮合盖、长时间待机和唤醒后内屏稳定性待验证。 |
| CPU 核心数显示 | 有已知问题 | macOS 报告 4 个物理核和 16 个逻辑线程，i5-1240P 的标称规格是 12 核 16 线程。 |

### 填写 SMBIOS

打开 `EFI/OC/config.plist` 的 `PlatformInfo → Generic`，保留 `MacBookPro16,2`。填写自己的 `SystemSerialNumber`、`MLB`、`SystemUUID` 和 6 字节 `ROM`。同一台机器已有可用 EFI 时，可从自己的配置复制这四项。首次配置可按 OpenCore 指南生成。 [OpenCore PlatformInfo 指南](https://dortania.github.io/OpenCore-Install-Guide/config-laptop.plist/ice-lake.html#platforminfo)

### 从 U 盘启动

1. 将整个 `EFI` 文件夹复制到测试 U 盘的 FAT32 EFI 分区根目录。启动入口为 `EFI/BOOT/BOOTx64.efi`，配置文件为 `EFI/OC/config.plist`。已有同名文件夹时，先备份再替换。 [Dortania U 盘 EFI 指南](https://dortania.github.io/OpenCore-Install-Guide/installer-guide/mac-install.html)
2. 重启时按 `Esc`，再按 `F9`。选择 U 盘的 UEFI 启动项，在 OpenCore 里选择已安装的 macOS。 [惠普维修手册](https://kaas.hpcloud.hp.com/pdf-public/pdf_5825055_en-US-1.pdf)
3. 如果启动失败，关机并拔下 U 盘，再用内置引导启动。

### 组件与校验

- 使用 Dortania 的 OpenCore 1.0.9 DEBUG（`8087e27`）和 CpuTopologyRebuild 2.0.2。配置关闭了 OpenCore 启动项自动注册和在菜单中设置默认启动项的功能。 [OpenCore 构建](https://github.com/dortania/build-repo/releases/tag/OpenCorePkg-8087e27) · [CpuTopologyRebuild](https://github.com/b00t0x/CpuTopologyRebuild/releases/tag/2.0.2)
- ACPI、USB 映射和主要驱动来自参考机器。WhateverXe 0.8.3、ForbiddenItlwm 和 S0ixStandby 的二进制与参考机器加载的版本一致。这里的 WhateverXe 二进制与同版本上游发行包不同。 [WhateverXe](https://github.com/b00t0x/WhateverXe) · [ForbiddenItlwm](https://github.com/retropineaple/ForbiddenItlwm) · [S0ixStandby](https://github.com/labrouss/S0ixStandby)
- 核显加速和 SOF 音频分别依赖目标系统安装的 WhateverXe Graphics 和 VoodooHDA-SOF。全新安装需要另行准备 macOS 安装介质和对应的系统驱动。 [WhateverXe Graphics](https://github.com/b00t0x/WhateverXe-Graphics) · [VoodooHDA-SOF](https://github.com/new-green/VoodooHDA-SOF)
- `plutil` 和同版 `ocvalidate` 均通过。已检查 8 个 ACPI 表、27 个启用的 kext 条目和 3 个 UEFI 驱动。

## English

This EFI targets the 14-inch Intel HP ZHAN 66 Pro G5 with an HP 8979 system board, a Core i5-1240P, and Iris Xe graphics (`8086:46A6`). It is intended to boot an existing installation of macOS Tahoe 26.7.3 (`25G342`). [HP specifications](https://support.hp.com/ca-en/document/ish_6000404-6000449-16) · [HP community report for board 8979](https://h30471.www3.hp.com/t5/bi-ji-ben-dian-nao/zhan66wu-daii5-1240P-ban-dai-ji-hao-dian-hen-kuai/m-p/1163954)

### Hardware status

These observations were recorded on the running reference laptop on December 14, 2026. The public EFI passed static validation and is still awaiting a USB boot test.

| Feature | Status | Notes |
| --- | --- | --- |
| Internal display and GPU acceleration | Working | The internal panel runs at 1920 × 1080 at 60 Hz, and macOS reports Metal 2. Requires WhateverXe and WhateverXe Graphics on the macOS installation. |
| Intel Wi-Fi | Working | `en0` was connected and carried the default network route with ForbiddenItlwm loaded. |
| Battery status | Working | macOS reports the battery level, charging or discharging state, and estimated time remaining. |
| Keyboard and trackpad | Detected | The PS/2 keyboard and I²C multitouch trackpad register. Function keys and the full gesture set still need testing. |
| Speakers, headphones, and internal microphone | Detected | VoodooHDA-SOF on the macOS installation exposes these endpoints, and the speakers are selected as the default output. Playback, headphone hot-plug, and recording quality still need testing. |
| Bluetooth, AirDrop, and Handoff | Partially verified | The Bluetooth controller is on, and BTLEAdvFixup and AWDL are active. Bluetooth audio, two-way AirDrop, and Handoff still need testing. |
| Webcam and USB | Detected | macOS detects the HP HD Camera and USB 2/3 controller ports. Video capture and per-port external USB speeds still need testing. |
| Ethernet, HDMI, and USB-C video | Untested | macOS detects the Ethernet interface. Wired networking, external displays, and hot-plug still need testing. |
| Sleep and wake | Known issue | Logs confirm entry into Deep Idle and successful wakes. They also record firmware sleep failures (`0x0000001F`). Repeated lid cycles, extended standby, and internal panel wake reliability still need testing. |
| CPU core count | Known issue | macOS reports four physical cores and 16 logical threads. The i5-1240P is specified as a 12-core, 16-thread processor. |

### Set up SMBIOS

Open `PlatformInfo → Generic` in `EFI/OC/config.plist` and keep `MacBookPro16,2`. Enter your own `SystemSerialNumber`, `MLB`, `SystemUUID`, and six-byte `ROM`. If you already have a working EFI on this laptop, copy those four fields from your own configuration. For a first-time setup, generate them using the OpenCore guide. [OpenCore PlatformInfo guide](https://dortania.github.io/OpenCore-Install-Guide/config-laptop.plist/ice-lake.html#platforminfo)

### Boot from USB

1. Copy the entire `EFI` folder to the root of the test USB drive's FAT32 EFI partition. The boot entry is `EFI/BOOT/BOOTx64.efi`, and the configuration file is `EFI/OC/config.plist`. Back up any existing EFI folder before replacing it. [Dortania USB EFI guide](https://dortania.github.io/OpenCore-Install-Guide/installer-guide/mac-install.html)
2. Restart, press `Esc`, then press `F9`. Select the USB UEFI boot entry, then select your existing macOS installation in OpenCore. [HP service guide](https://kaas.hpcloud.hp.com/pdf-public/pdf_5825055_en-US-1.pdf)
3. If booting fails, shut down, disconnect the USB drive, and boot with the internal EFI.

### Components and validation

- Uses Dortania's OpenCore 1.0.9 DEBUG build (`8087e27`) and CpuTopologyRebuild 2.0.2. The configuration disables automatic OpenCore boot entry registration and setting the default boot entry from the picker. [OpenCore build](https://github.com/dortania/build-repo/releases/tag/OpenCorePkg-8087e27) · [CpuTopologyRebuild](https://github.com/b00t0x/CpuTopologyRebuild/releases/tag/2.0.2)
- The ACPI tables, USB map, and main drivers come from the reference laptop. The WhateverXe 0.8.3, ForbiddenItlwm, and S0ixStandby binaries match the ones loaded on that laptop. The WhateverXe binary differs from the upstream release of the same version. [WhateverXe](https://github.com/b00t0x/WhateverXe) · [ForbiddenItlwm](https://github.com/retropineaple/ForbiddenItlwm) · [S0ixStandby](https://github.com/labrouss/S0ixStandby)
- GPU acceleration and SOF audio require WhateverXe Graphics and VoodooHDA-SOF installed on the target macOS system, respectively. A clean installation requires separate macOS installation media and the appropriate system drivers. [WhateverXe Graphics](https://github.com/b00t0x/WhateverXe-Graphics) · [VoodooHDA-SOF](https://github.com/new-green/VoodooHDA-SOF)
- The configuration passed `plutil` and the matching `ocvalidate`. The checks covered eight ACPI tables, 27 enabled kext entries, and three UEFI drivers.
