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
# Device shipped with API 35 (Android 15; vendor/odm build SDK is 33,
# verified from ro.vendor.build.version.sdk / ro.build.version.sdk), but
# this tree builds on the twrp-12.1 branch (PLATFORM_SDK_VERSION 32).
# PRODUCT_SHIPPING_API_LEVEL must not exceed BOARD_SYSTEMSDK_VERSIONS
# (which defaults to PLATFORM_SDK_VERSION) or config.mk aborts lunch with
# "BOARD_SYSTEMSDK_VERSIONS (32) must all be greater than or equal to
# PRODUCT_SHIPPING_API_LEVEL (35)". Cap it at the branch SDK for the build.
PRODUCT_SHIPPING_API_LEVEL := 32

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
