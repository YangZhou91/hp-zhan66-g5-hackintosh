# HP ZHAN 66 Pro 14 G5 OpenCore EFI

[简体中文](#简体中文) · [English](#english) · [关于本机 / About This Mac](#about-this-mac)

## 简体中文

适用于惠普战 66 五代 14 英寸 Intel 版，主板 HP 8979，处理器 Core i5-1240P，核显 Iris Xe（`8086:46A6`）。当前目标是引导已安装的 macOS Tahoe 26.7.3（`25G342`）。 [惠普机型规格](https://support.hp.com/ca-en/document/ish_6000404-6000449-16) · [惠普社区的 8979 配置记录](https://h30471.www3.hp.com/t5/bi-ji-ben-dian-nao/zhan66wu-daii5-1240P-ban-dai-ji-hao-dian-hen-kuai/m-p/1163954)

### 功能状态

2026-12-14 在 HP 8979 参考机的现有 Tahoe 26.7.3 系统上验证。公开版 EFI 仍待 U 盘启动实测。

| 已验证项 | 实测结果 |
| --- | --- |
| 内屏与核显 | 内屏以 1920 × 1080、60 Hz 显示，macOS 报告 Iris Xe 支持 Metal 2。 |
| Intel Wi-Fi | `en0` 已连接，且通过该接口完成 HTTPS 请求。 |
| 电池 | 拔电和接电时分别读到了放电和充电状态，以及电量和预计剩余时间。 |
| 空闲睡眠和唤醒 | 本次开机记录到一次空闲睡眠和一次从 Deep Idle 唤醒。 |

**已知问题**

- 早期睡眠测试出现过 `0x0000001F` 固件错误。反复合盖、长时间待机及唤醒后内屏的稳定性仍待实测。
- macOS 报告 4 个物理核和 16 个逻辑线程。i5-1240P 的标称规格为 12 核 16 线程。

**已识别设备**

系统识别 PS/2 键盘、I²C 触控板、扬声器和耳麦接口、内置麦克风、蓝牙控制器、HP HD Camera、USB 端口和有线网卡。音频收发、AirDrop、接力、摄像头画面、外接显示器和各端口的表现留待实测。

### 已合入的修复

| 修复项 | EFI 配置与实测结果 |
| --- | --- |
| Iris Xe 核显加速和内屏接管 | 使用本机适配的 WhateverXe 0.8.3、`SSDT-PNLF` 和 eDP 参数，配合系统内的 WhateverXe Graphics。参考机内屏正常显示，macOS 报告 Metal 2。 |
| 内屏亮度快捷键 | 加入 `BrightnessKeys.kext`。参考机已加载驱动，亮度键实际增减仍待实测。 |
| I²C 触控板兼容性 | 使用 VoodooI2C、VoodooI2CHID 和轮询参数 `-vi2c-force-polling`。参考机已注册 I²C 多点触控设备。 |
| 电池电量与充电状态 | 使用 HP 8979 的 EC 表及 `ECEnabler`、`SMCBatteryManager`。已实测充电和放电状态及电量读数。 |
| AX211 Wi-Fi | 用适配 Tahoe 的 `ForbiddenItlwm` 替代 `itlwm`。已通过 Wi-Fi 完成 HTTPS 请求。 |
| AX211 蓝牙与连续互通 | 使用独立的 `IntelBluetoothFirmware`、`BlueToolFixup` 和 `BTLEAdvFixup`，并启用 AWDL。参考机观察到蓝牙控制器、BLE 钩子及 AWDL 信道，AirDrop 和接力仍待端到端测试。 |
| RTC/AWAC 与校验和 | 保留 HP 8979 的 `SSDT-RTCAWAC`，加入 `DisableRtcChecksum`，用于保护 AppleRTC 的主校验和。RTC 在多次关机重启后的表现仍待单独复测。 [Dortania RTC 说明](https://dortania.github.io/OpenCore-Post-Install/misc/rtc.html) |
| S0ix 睡眠和内屏恢复 | 加入 `S0ixStandby`、`SSDT-DEEPIDLE` 及 WhateverXe 的图形上下文恢复和 eDP 链路训练参数。参考机记录到 Deep Idle 唤醒，内屏反复唤醒的稳定性仍待实测。 |
| 开盖唤醒 | 加入 HP EC 开盖唤醒表 `SSDT-LIDWAKE`。参考机日志记录过与机盖事件相关的 Deep Idle 唤醒。 |
| 扬声器、耳麦接口和内置麦克风 | EFI 启用 SOF 音频选项，目标系统需另装 VoodooHDA-SOF。扬声器、耳机、耳麦麦克风和内置麦克风端点已识别，实际音频收发仍待实测。 |
| 混合核心启动与超线程 | 使用含 AMP 拓扑修复的 OpenCore 构建、`ProvideCurrentCpuInfo` 和 `CpuTopologyRebuild`。参考机可启动并报告 16 个逻辑线程，物理核计数仍显示为 4。 [OpenCore 上游修复](https://github.com/acidanthera/OpenCorePkg/commit/8087e27) |
| 处理器名称显示 | 通过 `RestrictEvents` 设置 `Intel Core i5-1240P`。「关于本机」已显示对应型号。 |
| HP 8979 USB 端口和供电映射 | 使用实机生成的 `UTBMap`、`USBToolBox` 和 `SSDT-USBX`。系统已识别 USB 端口，各外部接口的速率和供电仍待实测。 |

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

Tested on December 14, 2026, using the existing Tahoe 26.7.3 installation on the HP 8979 reference laptop. The public EFI is still awaiting a USB boot test.

| Verified feature | Test result |
| --- | --- |
| Internal display and graphics | The internal display runs at 1920 × 1080 at 60 Hz, and macOS reports Metal 2 support for Iris Xe. |
| Intel Wi-Fi | `en0` was connected and completed an HTTPS request. |
| Battery | macOS reported discharging on battery power and charging on AC, along with the battery level and estimated time remaining. |
| Idle sleep and wake | The current boot log records one idle sleep and one wake from Deep Idle. |

**Known issues**

- Earlier sleep tests logged the firmware error `0x0000001F`. Repeated lid cycles, extended standby, and internal panel wake reliability still need testing.
- macOS reports four physical cores and 16 logical threads. The i5-1240P is specified as a 12-core, 16-thread processor.

**Detected devices**

macOS detects the PS/2 keyboard, I²C trackpad, speakers and headset jack, internal microphone, Bluetooth controller, HP HD Camera, USB ports, and Ethernet interface. Audio playback and recording, AirDrop, Handoff, video capture, external displays, and per-port behavior still need testing.

### Fixes included

| Fix | EFI change and test result |
| --- | --- |
| Iris Xe acceleration and internal panel handoff | Uses the machine-specific WhateverXe 0.8.3 build, `SSDT-PNLF`, and eDP options with WhateverXe Graphics installed in macOS. The reference laptop drives its internal panel, and macOS reports Metal 2. |
| Internal display brightness keys | Adds `BrightnessKeys.kext`. The driver loads on the reference laptop. Brightness changes from the keys still need testing. |
| I²C trackpad compatibility | Uses VoodooI2C, VoodooI2CHID, and the polling option `-vi2c-force-polling`. The reference laptop registers the I²C multitouch device. |
| Battery level and charging status | Uses the HP 8979 EC table, `ECEnabler`, and `SMCBatteryManager`. Battery level, charging, and discharging were observed. |
| AX211 Wi-Fi | Replaces `itlwm` with the Tahoe build of `ForbiddenItlwm`. An HTTPS request completed over Wi-Fi. |
| AX211 Bluetooth and Continuity | Uses separate `IntelBluetoothFirmware`, `BlueToolFixup`, and `BTLEAdvFixup` drivers and enables AWDL. The controller, BLE hook, and AWDL channel were observed. AirDrop and Handoff still need end-to-end tests. |
| RTC/AWAC and RTC checksum | Retains the HP 8979 `SSDT-RTCAWAC` and adds `DisableRtcChecksum` to protect the primary AppleRTC checksum. RTC behavior across repeated shutdowns and reboots still needs a dedicated test. [Dortania RTC documentation](https://dortania.github.io/OpenCore-Post-Install/misc/rtc.html) |
| S0ix sleep and internal panel recovery | Adds `S0ixStandby`, `SSDT-DEEPIDLE`, and WhateverXe options for graphics context recovery and eDP link training. Deep Idle wakes were logged. Internal panel stability over repeated wakes still needs testing. |
| Wake on lid open | Adds the HP EC wake table `SSDT-LIDWAKE`. Reference logs include Deep Idle wakes associated with lid events. |
| Speakers, headset jack, and built-in microphone | Enables the SOF audio options in EFI. VoodooHDA-SOF must be installed in the target macOS system. The speaker, headphones, headset microphone, and built-in microphone endpoints are detected. Playback and recording still need testing. |
| Hybrid CPU boot and Hyper-Threading | Uses an OpenCore build with the AMP topology fix, `ProvideCurrentCpuInfo`, and `CpuTopologyRebuild`. The reference laptop boots and reports 16 logical threads. The reported physical core count is still four. [Upstream OpenCore fix](https://github.com/acidanthera/OpenCorePkg/commit/8087e27) |
| Processor name | Sets `Intel Core i5-1240P` through `RestrictEvents`. About This Mac displays the correct processor model. |
| HP 8979 USB port and power mapping | Uses a `UTBMap` built from this laptop, `USBToolBox`, and `SSDT-USBX`. macOS detects the USB ports. External port speeds and power delivery still need testing. |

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
