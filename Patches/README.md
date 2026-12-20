# 源码与构建 / Sources and builds

每份补丁分别对应下列上游提交。下载对应版本，在各自的源码根目录执行 `git apply --check /path/to/file.patch`，再执行 `git apply /path/to/file.patch`。所有补丁均已在列出的基线上回放并逐文件对比。修改过的二进制保留上游版本字段。

Each patch applies independently to the linked revision. Run the two commands above in its source root with the actual patch path. All four patches were replayed and compared against the local sources. Version strings alone do not distinguish custom builds.

| Patch | Base | Scope |
| --- | --- | --- |
| [WhateverXe-HP](WhateverXe-HP.patch) | [vikenzo196/fb-norefresh 149c6f5](https://github.com/vikenzo196/WhateverXe/tree/149c6f5711f13cea05a586853e65267ea8446d8c) | 基于 0.8.3 的内屏、S4 与视频适配 / eDP, S0ix, S4, video interrupts and queue progress |
| [S0ixStandby-HP](S0ixStandby-HP.patch) | [labrouss v0.10.0](https://github.com/labrouss/S0ixStandby/tree/a6ce3edb41720cbc324f0c08cc4a2602e8d834e1) | PMC / RP08 诊断与驻留统计 / Diagnostics and residency accounting |
| [OpenCore-RTC-LAB](OpenCore-RTC-LAB.patch) | [OpenCorePkg 8087e27](https://github.com/acidanthera/OpenCorePkg/tree/8087e27de870d625ae630c3f9771bcb2cdfd90c0) | AppleRtcRam 模拟区间读写 / Emulated RTC reads and writes |
| [VoodooHDA-SOF-HP](VoodooHDA-SOF-HP.patch) | [new-green v3.6.9-sof5](https://github.com/new-green/VoodooHDA-SOF/tree/2a3a01a8c9243199555bf3625f280f7cccefa852) | 声卡匹配和 DSP 睡眠恢复 / Controller matching and DSP resume |

### WhateverXe 0.8.3

感谢 [b00t0x](https://github.com/b00t0x/WhateverXe)、[vikenzo196](https://github.com/vikenzo196/WhateverXe) 和 [jkbuha 的唤醒工作](https://github.com/b00t0x/WhateverXe/issues/125)。选择性移植了 [0.8.6](https://github.com/b00t0x/WhateverXe/tree/0.8.6) 的视频中断处理和 [0.8.7](https://github.com/b00t0x/WhateverXe/tree/0.8.7) 的任务队列等待修复。未移植完整新版功能。参考机配套 WhateverXe Graphics 0.4.6。

Based on the fork and contributors above, with selected upstream backports only. The tested build uses Graphics 0.4.6. Build with Lilu 1.7.2 development files, MacKernelSDK and the patched build script.

```sh
python3 tools/build.py --release --output "$PWD/out" --lilu /path/to/Lilu.kext --sdk /path/to/MacKernelSDK
```

### S0ixStandby 0.10.0

使用 [MacKernelSDK](https://github.com/acidanthera/MacKernelSDK/tree/05094e5e88cec7caedbfb35e8449ed0db94bf95b) 执行 `make SDK=/path/to/MacKernelSDK`。S4 恢复后应看到 `Last residency valid=false`，单次驻留为零，累计值保留。[SSDT-RP08RD](SSDT-RP08RD.dsl) 提供只读诊断方法。蓝牙唤醒覆盖使用[独立的无代码 kext](../EFI/OC/Kexts/HPHS06Wake.kext/Contents/Info.plist)。

On S4 resume the last residency sample should be invalid with a zero delta and an unchanged total. The RP08 table provides read-only diagnostics. The codeless HS06 override matches 8087:0033 at location 0x14600000.

### OpenCore 1.0.9 DEBUG

按上游 X64 DEBUG 流程构建。RTC-LAB 仅允许写入模拟区间。公开版已清理三处调试路径，代码段与参考机一致。保留 `rtcfx_exclude=80-AB` 及对应的 `rtc-blacklist`。这些选项针对 HP 8979。

Use the upstream X64 DEBUG build process. The modified AppleRtcRam write handler accepts only fully emulated ranges. Three local paths were sanitized in the public binary, with the executable section unchanged. The RTC exclusions are board-specific. Related components include [RTCMemoryFixup 1.0.7](https://github.com/acidanthera/RTCMemoryFixup/tree/1.0.7) and [HibernationFixup 1.5.4](https://github.com/acidanthera/HibernationFixup/tree/1.5.4).

### VoodooHDA-SOF

这是系统侧驱动，EFI 压缩包仅附源码补丁。按上游说明使用 `build-kext.sh` 构建。参考机使用 `voodoosof-test` 设备属性与 `-voodoosof`、`-voodoosofcandidate`，避免同时加载其他 HDA 音频方案。

This system-side driver is supplied as a patch only. Follow the upstream build instructions for `build-kext.sh`. Matching requires the EFI device property and SOF flags above. Avoid loading competing HDA drivers.

[许可证 / Licenses](../Licenses/)
