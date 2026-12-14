# HP ZHAN 66 Pro 14 G5 OpenCore EFI

[简体中文](#简体中文) · [English](#english) · [关于本机 / About This Mac](#about-this-mac)

## 简体中文

适用于惠普战 66 五代 14 英寸 Intel 版，主板 HP 8979，处理器 Core i5-1240P，核显 Iris Xe（`8086:46A6`）。当前目标是引导已安装的 macOS Tahoe 26.7.3（`25G342`）。 [惠普机型规格](https://support.hp.com/ca-en/document/ish_6000404-6000449-16) · [惠普社区的 8979 配置记录](https://h30471.www3.hp.com/t5/bi-ji-ben-dian-nao/zhan66wu-daii5-1240P-ban-dai-ji-hao-dian-hen-kuai/m-p/1163954)

### 功能状态

2026-12-13 至 14 日在 HP 8979 参考机上实测，记录包括从内置 SSD 启动和使用 U 盘测试 EFI 的结果。仓库中的公开版 EFI 仍待单独做 U 盘启动测试。

| 已验证项 | 实测结果 |
| --- | --- |
| 内置 SSD 启动 | 拔掉测试 U 盘后可从内置 SSD 启动 macOS Tahoe 26.7.3。 |
| 内屏与核显 | 内屏以 1920 × 1080、60 Hz 显示，macOS 报告 Iris Xe 支持 Metal 2。 |
| 内屏亮度 | 系统亮度滑块可用，F3/F4 亮度减加通过实测。 |
| ELAN 触控板 | 指针移动、按压点击和双指滚动正常。 |
| Intel Wi-Fi | `en0` 已连接，且通过该接口完成 HTTPS 请求。 |
| AX211 蓝牙 | 蓝牙能保持开启并发现 iPhone。 |
| AirDrop、Safari 接力和通用剪贴板 | 已从 iPhone 向 Mac 隔空投送网页链接、接力 Safari 网页，并在 Mac 粘贴从 iPhone 复制的文字。 |
| 内置扬声器与麦克风 | 睡眠前后均能从内置扬声器听到提示音。内置麦克风输入和录音已实测。 |
| 电池与 USB-C 供电 | 已读到电量、充放电状态和预计剩余时间。系统也识别了 60 W USB-C 电源并使用外接供电。 |
| USB | 已测试 USB 设备可正常使用。 |
| 睡眠与开盖唤醒 | 电池供电下合盖睡眠约 37 秒后，仅打开盖子即可恢复内屏，无需按电源键。SSD 启动后的接电合盖唤醒也已通过。 |

**已知问题**

- 早期睡眠测试出现过 `0x0000001F` 固件错误。长时间电池待机和反复开盖后的内屏稳定性仍待复测。早期也记录过显卡卡死，触发条件尚未确定。
- 实体麦克风静音键仍未生效。曾有重启后系统默认选到耳机输出的情况，手动切回内置扬声器后恢复外放。
- macOS 报告 4 个物理核和 16 个逻辑线程。i5-1240P 的标称规格为 12 核 16 线程。

**待进一步实测**

有线耳机及耳麦插拔和自动切换、摄像头画面、有线网络、HDMI 和 USB-C 视频输出，以及各 USB 端口的速率和供电。

### 已合入的修复

| 修复项 | EFI 配置与实测结果 |
| --- | --- |
| Iris Xe 核显加速和内屏接管 | 使用本机适配的 WhateverXe 0.8.3、`SSDT-PNLF` 和 eDP 参数，配合系统内的 WhateverXe Graphics。参考机内屏正常显示，macOS 报告 Metal 2。 |
| 内屏亮度快捷键 | 加入 `BrightnessKeys.kext`。亮度滑块和 F3/F4 亮度减加均已实测通过。 |
| I²C 触控板兼容性 | 使用 VoodooI2C、VoodooI2CHID 和轮询参数 `-vi2c-force-polling`。ELAN 触控板的指针移动、按压点击和双指滚动均已实测通过。 |
| 电池电量与充电状态 | 使用 HP 8979 的 EC 表及 `ECEnabler`、`SMCBatteryManager`。已实测充电和放电状态及电量读数。 |
| AX211 Wi-Fi | 用适配 Tahoe 的 `ForbiddenItlwm` 替代 `itlwm`。已通过 Wi-Fi 完成 HTTPS 请求。 |
| AX211 蓝牙与连续互通 | 使用独立的 `IntelBluetoothFirmware`、`BlueToolFixup` 和 `BTLEAdvFixup`，并启用 AWDL。蓝牙发现、AirDrop 网页链接传输、Safari 接力和通用剪贴板均已在 iPhone → Mac 的场景实测通过。 |
| RTC/AWAC 与校验和 | 保留 HP 8979 的 `SSDT-RTCAWAC`，加入 `DisableRtcChecksum`，用于保护 AppleRTC 的主校验和。RTC 在多次关机重启后的表现仍待单独复测。 [Dortania RTC 说明](https://dortania.github.io/OpenCore-Post-Install/misc/rtc.html) |
| S0ix 睡眠和内屏恢复 | 加入 `S0ixStandby`、`SSDT-DEEPIDLE` 及 WhateverXe 的图形上下文恢复和 eDP 链路训练参数。已完成短时合盖唤醒测试并恢复内屏。长时间电池待机和反复唤醒的稳定性仍待复测。 |
| 开盖唤醒 | 加入 HP EC 开盖唤醒表 `SSDT-LIDWAKE`。电池供电下合盖约 37 秒后，仅开盖即可恢复内屏，系统日志记录到机盖唤醒事件。 |
| 扬声器、耳麦接口和内置麦克风 | EFI 启用 SOF 音频选项，目标系统需另装 VoodooHDA-SOF。内置扬声器播放和内置麦克风录音已实测。耳机及耳麦插拔和自动切换仍待测试。 |
| 混合核心启动与超线程 | 使用含 AMP 拓扑修复的 OpenCore 构建、`ProvideCurrentCpuInfo` 和 `CpuTopologyRebuild`。参考机可启动并报告 16 个逻辑线程，物理核计数仍显示为 4。 [OpenCore 上游修复](https://github.com/acidanthera/OpenCorePkg/commit/8087e27) |
| 处理器名称显示 | 通过 `RestrictEvents` 设置 `Intel Core i5-1240P`。「关于本机」已显示对应型号。 |
| HP 8979 USB 端口和供电映射 | 使用实机生成的 `UTBMap`、`USBToolBox` 和 `SSDT-USBX`。USB 设备已实测可用，逐端口速率和供电仍待实测。 |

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

The closest international counterpart is the **HP ProBook 440 14-inch G9**. HP lists both laptops under the regulatory model `HSN-Q32C-4`. [HP declaration of conformity](https://device.report/m/371a530003226fc7c47ac219b912fea30141d2758d0fd68ad0a0b2ed5b41fcdb.pdf#page=1)

For the i5-1240P configuration with integrated graphics, HP lists system-board spare `N03342-xx1` for the ZHAN 66 and `N01274-xx1` for the ProBook 440 G9. Check the board, ACPI tables, and USB port map before reusing this EFI on a ProBook. [ZHAN 66 service guide](https://kaas.hpcloud.hp.com/pdf-public/pdf_5825055_en-US-1.pdf) · [ProBook 440 G9 service guide](https://kaas.hpcloud.hp.com/pdf-public/pdf_5802591_en-US-1.pdf)

### Hardware status

Tested on the HP 8979 reference laptop on December 13–14, 2026. The results cover internal SSD boots and USB test EFI configurations. The public EFI is still awaiting a separate USB boot test.

| Verified feature | Test result |
| --- | --- |
| Internal SSD boot | macOS Tahoe 26.7.3 booted from the internal SSD after the test USB drive was removed. |
| Internal display and graphics | The internal display runs at 1920 × 1080 at 60 Hz, and macOS reports Metal 2 support for Iris Xe. |
| Internal display brightness | The system brightness slider and the F3/F4 brightness keys worked in testing. |
| ELAN trackpad | Pointer movement, physical clicks, and two-finger scrolling worked. |
| Intel Wi-Fi | `en0` was connected and completed an HTTPS request. |
| AX211 Bluetooth | Bluetooth stayed enabled and discovered an iPhone. |
| AirDrop, Safari Handoff, and Universal Clipboard | An iPhone sent a webpage link to the Mac via AirDrop, handed off a Safari page, and copied text that was pasted on the Mac. |
| Built-in speakers and microphone | The built-in speakers played a test sound before and after sleep. The internal microphone passed input and recording tests. |
| Battery and USB-C power | macOS reported battery level, charging and discharging states, and estimated time remaining. It also recognized and drew power from a 60 W USB-C adapter. |
| USB | A USB device was tested and worked. |
| Sleep and lid-open wake | On battery power, opening the lid after about 37 seconds of closed-lid sleep brought the screen back without pressing the power button. Closed-lid sleep and wake on AC power also passed after booting from the SSD. |

**Known issues**

- Earlier sleep tests logged firmware error `0x0000001F`. Extended battery standby and internal panel reliability across repeated lid cycles still need retesting. An earlier graphics freeze was also recorded, and its trigger remains unknown.
- The physical microphone mute key remains unmapped. macOS once selected headphone output after a reboot. Switching back to the built-in speakers restored playback.
- macOS reports four physical cores and 16 logical threads. The i5-1240P is specified as a 12-core, 16-thread processor.

**Further testing**

Wired headphones and headset hot-plug and automatic switching, webcam video capture, wired networking, HDMI and USB-C video output, and per-port USB speed and power delivery.

### Fixes included

| Fix | EFI change and test result |
| --- | --- |
| Iris Xe acceleration and internal panel handoff | Uses the machine-specific WhateverXe 0.8.3 build, `SSDT-PNLF`, and eDP options with WhateverXe Graphics installed in macOS. The reference laptop drives its internal panel, and macOS reports Metal 2. |
| Internal display brightness keys | Adds `BrightnessKeys.kext`. The system slider and F3/F4 brightness changes passed testing. |
| I²C trackpad compatibility | Uses VoodooI2C, VoodooI2CHID, and the polling option `-vi2c-force-polling`. Pointer movement, physical clicks, and two-finger scrolling passed testing on the ELAN trackpad. |
| Battery level and charging status | Uses the HP 8979 EC table, `ECEnabler`, and `SMCBatteryManager`. Battery level, charging, and discharging were observed. |
| AX211 Wi-Fi | Replaces `itlwm` with the Tahoe build of `ForbiddenItlwm`. An HTTPS request completed over Wi-Fi. |
| AX211 Bluetooth and Continuity | Uses separate `IntelBluetoothFirmware`, `BlueToolFixup`, and `BTLEAdvFixup` drivers and enables AWDL. Bluetooth discovery, AirDrop link transfer, Safari Handoff, and Universal Clipboard passed in the iPhone-to-Mac scenario. |
| RTC/AWAC and RTC checksum | Retains the HP 8979 `SSDT-RTCAWAC` and adds `DisableRtcChecksum` to protect the primary AppleRTC checksum. RTC behavior across repeated shutdowns and reboots still needs a dedicated test. [Dortania RTC documentation](https://dortania.github.io/OpenCore-Post-Install/misc/rtc.html) |
| S0ix sleep and internal panel recovery | Adds `S0ixStandby`, `SSDT-DEEPIDLE`, and WhateverXe options for graphics context recovery and eDP link training. The internal panel recovered in short closed-lid sleep tests. Extended battery standby and repeated wakes still need retesting. |
| Wake on lid open | Adds the HP EC wake table `SSDT-LIDWAKE`. After about 37 seconds of sleep on battery, opening the lid restored the display. The system logged a lid wake event. |
| Speakers, headset jack, and built-in microphone | Enables the SOF audio options in EFI. VoodooHDA-SOF must be installed in the target macOS system. Built-in speaker playback and internal microphone recording passed testing. Headphone and headset hot-plug and automatic switching still need testing. |
| Hybrid CPU boot and Hyper-Threading | Uses an OpenCore build with the AMP topology fix, `ProvideCurrentCpuInfo`, and `CpuTopologyRebuild`. The reference laptop boots and reports 16 logical threads. The reported physical core count is still four. [Upstream OpenCore fix](https://github.com/acidanthera/OpenCorePkg/commit/8087e27) |
| Processor name | Sets `Intel Core i5-1240P` through `RestrictEvents`. About This Mac displays the correct processor model. |
| HP 8979 USB port and power mapping | Uses a `UTBMap` built from this laptop, `USBToolBox`, and `SSDT-USBX`. A USB device worked in testing. Per-port throughput and power delivery still need testing. |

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

## About This Mac

![关于本机，序列号已遮盖 / About This Mac with the serial number redacted](about-this-mac.png)

macOS 显示当前配置的 `MacBookPro16,2` 机型。 / macOS shows the configured `MacBookPro16,2` model.
