#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Project
# SPDX-License-Identifier: Apache-2.0
#
# Ulefone Armor X16 Pro (codename GQ5020BH1, board Armor_X16_Pro, mt6835)
# Values verified 2026-12-16 from Huna's slot-A dump; see ../../../../README.md
# and dump/SHA256SUMS.txt. Remaining TODO/VERIFY items are genuinely unknown.
#

LOCAL_PATH := device/ulefone/GQ5020BH1

PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_SHIPPING_API_LEVEL := 35
# Vendor/odm build SDK is 33 (Android 13 base) while system is Android 15;
# verified from ro.vendor.build.version.sdk / ro.build.version.sdk.

AB_OTA_PARTITIONS += \
    boot \
    vendor_boot \
    init_boot \
    dtbo \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    system \
    system_ext \
    product \
    vendor \
    vendor_dlkm \
    odm_dlkm \
    system_dlkm
# TODO/VERIFY against OTA metadata if OTA support is ever a goal.

PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-service \
    bootctrl.mt6835 \
    update_engine \
    update_verifier \
    fastbootd
# TODO/VERIFY boot HAL version against stock vendor manifest.

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6835.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6835.rc
