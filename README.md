# Xiaomi 14T (`degas`) — Lunaris AOSP 16.2 (LineageOS 23.2)

> **Lunaris AOSP 16.2 (Android 16 QPR2) adaptation.** This branch builds
> `lineage_degas` for [Lunaris AOSP 16.2](https://github.com/Lunaris-AOSP/android/tree/16.2)
> with bundled Pixel GMS (from Lunaris's own manifest) and complete MiuiCamera
> 6.x + Leica support (`lunch lineage_degas-bp2a-userdebug && m bacon`, local
> manifest: `lunaris-16` branch of `degasuser/local_manifests`).
> All device work, history and attribution belong to the original authors:
> Mikhail Mlhcnn (Advnirr), Degas Developers, saiquer (`mt6897-degas`), and the
> `mt6897-devs` duchamp contributors.

| Item | Specification |
| --- | --- |
| Device | Xiaomi 14T, codename `degas`, model `2406APNFAG` |
| SoC | MediaTek Dimensity 8300-Ultra (`MT6897`) |
| GPU | Arm Mali-G615 MC6 |
| Display | 6.67-inch AMOLED, 1220 × 2712, 60/90/120/144 Hz, HBM |
| Battery | 5000 mAh, 67W fast charging |
| Connectivity | Wi-Fi 6E (`gen4m`), Bluetooth 5.4 (LE Audio), NFC (`SN220U`), eSIM (`eUICC`/`MEP`) |
| ROM target | Lunaris AOSP 16.2 (Android 16 QPR2 / LineageOS 23.2 base), `lineage_degas` |
| Stock base | HyperOS **OS3.0.4.0.WNEMIXM** (Android 16, Global) |

## MiuiCamera 6.x & Leica Support

This branch fixes the camera pipeline and MiuiCamera 6.x integration on Lunaris AOSP 16.2:

- **Real Xiaomi 14T camera stack (`OS3.0.4.0.WNEMIXM`)**: `degasimx906wide` (IMX906 50 MP), `degasov13b10ultra` (12 MP ultrawide), `degass5kjn1tele` (JN1 50 MP 2x tele), `degass5kkd1front` (32 MP front), `vendor.xiaomi.hardware.aidlbgservice`, `camera_extensions.xml`, and `129_LeicaVivid.png` / `130_LeicaNatural.png`.
- **Leica Watermark persistence (`MiSys`/`HypSys`)**: `init.misys.rc` (`/mnt/vendor/persist/misys` and `/mnt/vendor/persist/camera`), VINTF declarations (`vendor.xiaomi.hardware.misys.common` v3, `vendor.xiaomi.hardware.misys.core` v1, `vendor.xiaomi.hardware.mtkblackbox` v2), and dedicated `hal_misys_vendor` / `hal_misyscore` SELinux policy.
- **Dedicated `miuicamera_app` SELinux domain**: isolates `com.android.camera` via `seapp_contexts` with access to `vendor_hal_camera_bgservice`, bidirectional `mtk_hal_camera` binder/FD transfer, MediaTek APU NPU (`apusys_device`), thermal sysfs, `vendor_camera_data_file`, `hal_misys_vendor`, and Android 16 framework/camera services and properties.
- **MiuiCamera runtime properties & shims**:
  - `camera.debug.safe.check.disable=true` (re-signed MiuiCamera 6.x signature check bypass, properly labeled in `property_contexts`)
  - `ro.theme_customize=LCC` (Leica theme/watermark styles) and `ro.product.camera.livephoto.support=3`
  - `persist.vendor.camera.privapp.list=com.android.camera` (enables 50 MP Ultra HD & privileged camera sessions in Lunaris `CameraService`)
  - `privapp-permissions-miuicamera-degas.xml`, `miuicamera-hiddenapi-allowlist-degas.xml`, `default-permissions-miuicamera-degas.xml`, and `libgui_shim_miuicamera`.
- **Aperture fallback intact**: `LineageApertureOverlayDegas` and `platform_app` `vendor_hal_camera_bgservice` access remain wired so Lineage Aperture also works if built without a MiuiCamera vendor package.

To bundle MiuiCamera into the ROM build, place the prebuilt MiuiCamera package at `vendor/xiaomi/miuicamera/` (`miuicamera.mk` or `config.mk`) or `device/xiaomi/degas-miuicamera/` (`device.mk`); it will be inherited automatically.

## Building Lunaris AOSP 16.2

Flash stock **OS3.0.4.0.WNEMIXM** (fastboot) first — no low-level firmware is packaged in the ROM zip.

```bash
repo init -u https://github.com/Lunaris-AOSP/android.git -b 16.2 --git-lfs
git clone -b lunaris-16 https://github.com/degasuser/local_manifests.git .repo/local_manifests
repo sync -c -j$(nproc) --no-clone-bundle --no-tags

source build/envsetup.sh
lunch lineage_degas-bp2a-userdebug
m bacon
```

> Note: Lunaris AOSP 16.2 already syncs `vendor/pixel/gms` in its own manifest (`snippets/lunaris.xml`), so the `lunaris-16` local manifest intentionally does **not** redeclare `vendor/pixel/gms`.

## Validation

```bash
python3 device/xiaomi/degas/tools/validate-tree.py --root device/xiaomi/degas --profile lineage-23.2
python3 -m unittest discover -s device/xiaomi/degas/tools/tests -v
```

## Credits and License

Original `degas` device tree by [Mikhail Mlhcnn (Advnirr)](https://github.com/Advnirr) / [Degas Developers](https://github.com/degas-developers/android_device_xiaomi_degas), Android 16 hardening and MiSys/MiuiCamera integration by saiquer ([`mt6897-degas`](https://github.com/mt6897-degas/android_device_xiaomi_degas)), derived from the [`mt6897-devs` duchamp tree](https://github.com/mt6897-devs/device_xiaomi_duchamp). See [LICENSE](LICENSE) and [NOTICE](NOTICE).
