# Xiaomi 14T (`degas`) — PixelExperience 14 / 14 Plus

> **PixelExperience 14 / 14 Plus (Android 14) adaptation.** This branch builds
> `aosp_degas` (`lunch aosp_degas-userdebug && mka bacon`, local manifest:
> `pe-14` branch of `degasuser/local_manifests`) for both **PixelExperience 14**
> (`fourteen`) and **PixelExperience 14 Plus** (`fourteen-plus`).
> All device work, history and attribution belong to the original authors:
> Mikhail Mlhcnn (Advnirr), Degas Developers, saiquer (`mt6897-degas`), and the
> `mt6897-devs` duchamp contributors.

| Item | Specification |
| --- | --- |
| Device | Xiaomi 14T, codename `degas`, model `2406APNFAG` |
| SoC | MediaTek Dimensity 8300-Ultra (`MT6897`) |
| GPU | Arm Mali-G615 MC6 |
| Display | 6.67-inch AMOLED, 1220 × 2712, up to 144 Hz |
| ROM target | PixelExperience 14 / 14 Plus (`vendor/aosp`), `aosp_degas`, `userdebug` |
| Stock base | HyperOS **OS1.0.12.0.UNEEUXM** (`V816.0.12.0.UNEEUXM`), EEA, Android 14 (`UP1A.231005.007`, 2024-11-15) |
| Kernel | Prebuilt stock GKI `6.1.78-android14-11` (`prebuilts/` inside this branch) |
| Vendor API / VINTF level | 34 / 8 |
| Security patch (vendor) | `2024-10-01` (system: `2024-11-01`, `anti_version=1`) |
| Super partition | 9,663,676,416 bytes |

> **Note on HyperOS 1.0 EU version:** Xiaomi never released `OS1.0.8.0.UNEEUXM`
> for Europe (EEA) — `OS1.0.8.0.UNEMIXM` is the Global build (`2024-11-15`),
> while the EEA (EU) release from the exact same `2024-11-15` build date is
> **`OS1.0.12.0.UNEEUXM`** (EEA progressed `1.0.4 -> 1.0.6 -> 1.0.10 -> 1.0.11 -> 1.0.12`).

## Status

- Built against stock **HyperOS `OS1.0.12.0.UNEEUXM`** (Android 14 EEA) with self-contained kernel (`6.1.78-android14-11`), DTB, DTBO, and partition-specific modules (`system_dlkm`, `vendor_dlkm`, `vendor_ramdisk`) under `prebuilts/`.
- Vendor blobs on `degasuser/vendor_xiaomi_degas` (`pe-14`) are extracted directly from stock `OS1.0.12.0.UNEEUXM` (firmware-less: flash stock `OS1.0.12.0.UNEEUXM` fastboot first).
- Configured for `vendor/aosp/config/common_full_phone.mk` (bundled Pixel GMS from `vendor/gms`), Pixel `power-libperfmgr` (`hardware/google/pixel`), LineageOS 21 MediaTek/Xiaomi HALs, and stock `OS1.0.12.0.UNEEUXM` `mfp-daemon` AIDL fingerprint + Xiaomi 14T camera stack (`degasimx906wide`, `degasov13b10ultra`, `degass5kjn1tele`, `degass5kkd1front`).

## Building PixelExperience 14 / 14 Plus

Flash stock **OS1.0.12.0.UNEEUXM** (fastboot) first — no low-level firmware is packaged in the ROM zip.

```bash
# PixelExperience 14 (or use -b fourteen-plus for PixelExperience 14 Plus)
repo init -u https://github.com/PixelExperience/manifest -b fourteen --git-lfs
git clone -b pe-14 https://github.com/degasuser/local_manifests.git .repo/local_manifests
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags

source build/envsetup.sh
lunch aosp_degas-userdebug
mka bacon
```

> Note: PixelExperience already declares `hardware/xiaomi` in `snippets/pixel-extras-dependencies.xml`, so the `pe-14` local manifest includes `<remove-project name="hardware_xiaomi" />` before syncing `LineageOS/android_hardware_xiaomi` (`lineage-21`).

## Credits and License

Original `degas` device tree by [Mikhail Mlhcnn (Advnirr)](https://github.com/Advnirr) / [Degas Developers](https://github.com/degas-developers/android_device_xiaomi_degas), Android 14 MT6897 foundation from [`mt6897-devs/device_xiaomi_duchamp`](https://github.com/mt6897-devs/device_xiaomi_duchamp) (`lineage-21`), and hardening by saiquer ([`mt6897-degas`](https://github.com/mt6897-degas/android_device_xiaomi_degas)). See [LICENSE](LICENSE) and [NOTICE](NOTICE).
