# HP 8979 · S0ix / S4

[简体中文](#简体中文) · [English](#english) · [README](README.md)

## 简体中文

### 2026-12-20 电池过夜实测

内置 SSD 上的参考配置在合盖约三小时后自动从普通睡眠转为磁盘休眠。开盖后回到原来的会话，启动会话标识未变，内核休眠计数从 0 增至 1。电源日志记录了 `Wake from Standby`。

| 阶段 | 时间 | 系统电量 |
| --- | --- | --- |
| 拔电后合盖 | 02:01:49 | 86% |
| 最后一次维护唤醒，随后开始准备休眠镜像 | 05:03:34 | 83% |
| 从待机恢复 | 12:43:14 | 82% |
| 仍在放电，电量读数回调 | 12:43:55 | 84% |

- 总计 10 小时 41 分 25 秒。按首次唤醒读数下降 4 个百分点，按稍后读数下降 2 个百分点。单次测试无法预测其他机器的续航。
- 进入 S4 前的 10,905 秒内，SLP_S0 有效驻留 10,810.35 秒，约 **99.13%**。后续约 7 小时 39 分钟的磁盘休眠和切换耗时不计入驻留率。
- 5 次后台唤醒都标为 RTC/Maintenance，均发生在转入 S4 前。没有 LID 或 XDCI 后台唤醒。EC 过滤器另行拦下 3 次空事件。
- 过夜测试使用旧版统计逻辑。S4 后 PMC 读数从 88,612,448 变为 0，按 32 位回绕误算出约 142 小时。以上结果已扣除误差。发布版仅累计 Deep Idle 有效样本，离线回放通过，仍需实机复测。

### 如何复测

先保存工作并备份可启动的 EFI。用 U 盘验证开机、Metal 和短睡唤醒。测 S4 时确认固件能在唤醒时走同一套 OpenCore。参考机曾在 USB 引导入睡后改走 SSD 恢复。以下只读命令可检查策略和会话。

```sh
pmset -g custom
pmset -g batt
pmset -g stats
sysctl kern.bootsessionuuid kern.hibernatecount
pmset -g log | grep -E 'Entering Sleep|DarkWake from|Wake from|HibernateStats' | tail -30
ioreg -r -c S0ixStandby -l -d 1 | grep -E 'Last sleep type|Last residency|Total residency'
```

参考机的电池策略见下表。接电时 `standby=0`、`hibernatemode=0`。先记录原设置。确实要复现本机策略时才执行下面的电池设置命令。用完按自己的记录恢复。早期测试曾出现黑屏和 CMOS 报错，避免在未保存工作时强制休眠。

| 电池设置 / Battery setting | 值 / Value |
| --- | --- |
| hibernatemode | 3 |
| standby | 1 |
| highstandbythreshold | 50% |
| standbydelayhigh | 10800 s |
| standbydelaylow | 1800 s |

```sh
sudo pmset -b hibernatemode 3 standby 1 highstandbythreshold 50 standbydelayhigh 10800 standbydelaylow 1800
```

## English

### Overnight test on battery, December 20, 2026

The SSD reference system automatically entered disk hibernation after about three hours. The boot session stayed the same, the hibernation count increased from zero to one and the power log reported `Wake from Standby`.

| Event | Time | Charge |
| --- | --- | --- |
| Lid closed on battery | 02:01:49 | 86% |
| Final maintenance wake before image preparation | 05:03:34 | 83% |
| Resume from standby | 12:43:14 | 82% |
| Gauge adjustment while still discharging | 12:43:55 | 84% |

- Elapsed time was 10 h 41 min 25 s. The drop was four percentage points at wake and two using the later reading. This is a single run.
- Before S4, SLP_S0 residency was 10,810.35 of 10,905 seconds, or **99.13%**. This excludes the remaining 7 h 39 min in hibernation and transition time.
- All five background wakes were RTC/Maintenance events before S4. There were no LID or XDCI dark wakes. The EC filter separately suppressed three empty events.
- The test predates the accounting fix. The PMC reading fell from 88,612,448 to zero on S4 resume. The previous code treated this as a 32-bit wrap, adding about 142 hours. The reported figure excludes that sample. The new build counts valid Deep Idle samples only. Replay passed and hardware verification across S4 remains pending.

### Retesting

Save your work and keep a bootable backup. Check USB boot, Metal and short sleep first. Ensure firmware uses the same OpenCore for sleep and resume. This machine previously booted from USB and resumed through the SSD. The first command block above reads the settings, counters and logs. Record your original values before applying the optional battery settings in the second block. Restore your own values after testing. The reference AC policy has standby and hibernatemode at zero. Earlier forced hibernation tests produced black screens and CMOS checksum errors.
