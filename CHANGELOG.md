# 更新日志 / Changelog

## v1.1.0 · 2026-12-20

### 简体中文

- 更新 HP 8979 的 WhateverXe 0.8.3 定制版。加入 S4 内屏和共享显示资源恢复，移植 0.8.6 视频中断和 0.8.7 队列等待修复。
- 增加 OpenCore RTC-LAB、NVRAM 休眠检测与 RTC 排除设置。正常启动倒计时 20 秒，检测到休眠恢复时跳过菜单。
- 加入蓝牙 HS06 远程唤醒覆盖、EC 过滤、PCIe 节能选项和两张 HP ACPI 表的条件修复。S0ixStandby 忽略 S4 计数清零时产生的错误增量。
- 参考机一次过夜测试恢复原会话。新版统计逻辑已通过离线回放并加载，跨 S4 复测和长期显卡稳定性仍待验证。

### English

- Update the custom WhateverXe 0.8.3 with S4 panel and shared display recovery, 0.8.6 video IRQ handling and the 0.8.7 queue wait fix.
- Add RTC-LAB, NVRAM hibernation detection and RTC exclusions. The normal picker waits 20 seconds and skips the menu on detected resume.
- Add the HS06 Bluetooth wake override, EC filtering, PCIe power options and conditional fixes for two HP ACPI tables. S0ixStandby excludes the false S4 counter delta.
- One overnight test resumed the original session. The subsequent accounting fix passed replay and loaded on hardware. A new S4 cycle and longer GPU stability tests remain pending.

[测试与设置 / Sleep results](SLEEP.md) · [源码 / Sources](Patches/README.md)
