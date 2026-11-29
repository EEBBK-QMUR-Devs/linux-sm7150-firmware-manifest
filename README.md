# linux-sm7150-firmware-manifest

EEBBK S6/H130 上 Linux 需要的固件清单与提取方法。

**本仓库不分发高通固件二进制**（版权/许可限制），只提供：

- `manifest.txt`：设备 `/lib/firmware/qcom/sm7150/eebbk/h1300/` 下实际文件的 SHA256
- `scripts/fetch-vendor-firmware.sh`：从本机 vendor 分区提取

## 需要的固件

| 文件 | 来源 | 用途 |
|---|---|---|
| `adsp.mdt` + `adsp.b*` | vendor `modem` 分区 (vfat, `/dev/sde4`) | ADSP |
| `modem.mdt` + `modem.b*` | 同上 | Modem |
| `modemuw.jsn` | 同上 | wlan_pd 描述 |
| `wlanmdsp.mbn` | 同上 | WLAN 固件 |
| `a615_zap.mbn` / `a618_gmu.bin` | vendor 分区（未完成 GPU 时不需要） | Adreno |
| `bdwlan.bin` / `regdb.bin` | 待补 | ath10k 校准（当前缺失，有频率告警） |

## 用法

```sh
sudo ./scripts/fetch-vendor-firmware.sh /dev/sde4
```
