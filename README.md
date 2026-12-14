# 惠普战 66 五代 14 英寸 Intel 版 EFI

适用于 HP 8979 主板、Core i5-1240P、Iris Xe 46A6，并以已安装的 macOS Tahoe 26.7.3（25G342）为目标。 [惠普机型规格](https://support.hp.com/ca-en/document/ish_6000404-6000449-16) · [惠普社区的 8979 配置记录](https://h30471.www3.hp.com/t5/bi-ji-ben-dian-nao/zhan66wu-daii5-1240P-ban-dai-ji-hao-dian-hen-kuai/m-p/1163954)

## 填写 SMBIOS

`EFI/OC/config.plist` 的 `PlatformInfo → Generic` 保留机型 `MacBookPro16,2`。首次使用前，填写自己的 `SystemSerialNumber`、`MLB`、`SystemUUID` 和 6 字节 `ROM`。同一台机器已有可用 EFI 时，从自己的现有配置复制这四项，首次配置时按 OpenCore 指南生成。 [OpenCore 的 PlatformInfo 指南](https://dortania.github.io/OpenCore-Install-Guide/config-laptop.plist/ice-lake.html#platforminfo)

## 从 U 盘启动

1. 把整个 `EFI` 文件夹复制到测试 U 盘的 FAT32 EFI 分区根目录。检查入口路径为 `EFI/BOOT/BOOTx64.efi`，配置路径为 `EFI/OC/config.plist`。U 盘上已有同名文件夹时，先备份再替换，避免混合两套配置。 [Dortania 的 U 盘 EFI 指南](https://dortania.github.io/OpenCore-Install-Guide/installer-guide/mac-install.html)
2. 重启时按 `Esc`，再按 `F9` 打开 HP 启动菜单。选择 U 盘的 UEFI 启动项，再在 OpenCore 里选现有的 `Macintosh HD`。 [惠普战 66 五代维修手册](https://kaas.hpcloud.hp.com/pdf-public/pdf_5825055_en-US-1.pdf)
3. 进系统后可检查内屏和亮度、Wi‑Fi、蓝牙、扬声器和麦克风、USB，以及合盖后唤醒。如果启动失败，关机后拔掉 U 盘，再用原来的内置引导开机。

## 组件和验证

- 采用 Dortania 构建的 OpenCore 1.0.9 DEBUG（`8087e27`），引导文件和运行时驱动已和 GitHub 构建核对。CPU 拓扑使用 GitHub 发布的 CpuTopologyRebuild 2.0.2。U 盘配置禁用了启动项自动注册及菜单设置默认启动项。 [OpenCore 构建](https://github.com/dortania/build-repo/releases/tag/OpenCorePkg-8087e27) · [CpuTopologyRebuild 2.0.2](https://github.com/b00t0x/CpuTopologyRebuild/releases/tag/2.0.2)
- ACPI、USB 映射及主要驱动来自本机备份。保留了与本机正在加载的二进制一致的 WhateverXe 0.8.3、ForbiddenItlwm 和 S0ixStandby。该 WhateverXe 构建的二进制与同版本上游发行包不同。 [WhateverXe](https://github.com/b00t0x/WhateverXe) · [ForbiddenItlwm](https://github.com/retropineaple/ForbiddenItlwm) · [S0ixStandby](https://github.com/labrouss/S0ixStandby)
- 核显加速和 SOF 音频依赖目标 macOS 上另行安装的 WhateverXe Graphics 和 VoodooHDA-SOF。这个 EFI 以引导已装系统为目标。全新安装时需另行准备系统安装介质和对应的系统驱动。 [WhateverXe Graphics](https://github.com/b00t0x/WhateverXe-Graphics) · [VoodooHDA-SOF](https://github.com/new-green/VoodooHDA-SOF)
- `plutil` 和同版 `ocvalidate` 均通过。已检查 8 个 ACPI 表的校验值、27 个启用的 kext 条目和 3 个 UEFI 驱动的文件路径。这个包尚未从 U 盘实际启动。
