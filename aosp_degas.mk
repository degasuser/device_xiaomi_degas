#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# PixelExperience ships bundled GMS (vendor/gms); device.mk keys EROFS + VABC off WITH_GMS.
WITH_GMS := true

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/degas/device.mk)

# PixelExperience 14 / 14 Plus configuration flags
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_INCLUDE_LIVE_WALLPAPERS := true
TARGET_INCLUDE_STOCK_ARCORE := true
TARGET_SUPPORTS_CALL_RECORDING := true
TARGET_SUPPORTS_GOOGLE_RECORDER := true
TARGET_SUPPORTS_QUICK_TAP := false
TARGET_USES_AOSP_RECOVERY := true

# Inherit common PixelExperience 14 / 14 Plus phone configuration.
$(call inherit-product, vendor/aosp/config/common_full_phone.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := degas
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 2406APNFAG
PRODUCT_NAME := aosp_degas
PRODUCT_SYSTEM_NAME := degas_eea

PRODUCT_CHARACTERISTICS := nosdcard
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Stock HyperOS OS1.0.12.0.UNEEUXM (Android 14 EEA, 2024-11-15)
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="missi_phone_eea_only64-user 14 UP1A.231005.007 V816.0.12.0.UNEEUXM release-keys" \
    TARGET_PRODUCT=$(PRODUCT_SYSTEM_NAME)

BUILD_FINGERPRINT := Xiaomi/degas_eea/degas:14/UP1A.231005.007/V816.0.12.0.UNEEUXM:user/release-keys

ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_SYSTEM_PROPERTIES += \
    persist.sys.usb.config=adb \
    ro.adb.secure=0
endif
