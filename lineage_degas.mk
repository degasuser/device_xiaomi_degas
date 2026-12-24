#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# The stock Xiaomi face service supplies IFace/default.
TARGET_PROVIDES_FACE_UNLOCK_HAL := true
TARGET_FACE_UNLOCK_SUPPORTED := false

# RisingOS Revived 17 flags
WITH_GMS := true
TARGET_ENABLE_BLUR := true
TARGET_HAS_UDFPS := true
TARGET_DEFAULT_PIXEL_LAUNCHER := true
TARGET_SCREEN_HEIGHT := 2712
TARGET_SCREEN_WIDTH := 1220
RISING_MAINTAINER := degasuser

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/degas/device.mk)

# Inherit RisingOS Revived (vendor/lineage) phone configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := degas
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 2406APNFAG
PRODUCT_NAME := lineage_degas

PRODUCT_CHARACTERISTICS := nosdcard
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    RisingChipset="MediaTek Dimensity 8300-Ultra" \
    RisingMaintainer="degasuser" \
    BuildDesc="missi-user 16 BP2A.250605.031.A3 OS3.0.306.0.WNEEUXM release-keys" \
    DeviceProduct=degas_eea
