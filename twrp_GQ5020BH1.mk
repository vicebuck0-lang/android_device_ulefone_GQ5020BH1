#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Project
# SPDX-License-Identifier: Apache-2.0
#
# Ulefone Armor X16 Pro (codename GQ5020BH1, board Armor_X16_Pro, mt6835)
# Values verified 2026-12-16 from Huna's slot-A dump; see ../../../../README.md
# and dump/SHA256SUMS.txt. Remaining TODO/VERIFY items are genuinely unknown.
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/ulefone/GQ5020BH1/device.mk)

PRODUCT_DEVICE := GQ5020BH1
PRODUCT_NAME := twrp_GQ5020BH1
PRODUCT_BRAND := Ulefone
PRODUCT_MODEL := Armor X16 Pro
PRODUCT_MANUFACTURER := Ulefone
PRODUCT_GMS_CLIENTID_BASE := android-ulefone

BUILD_FINGERPRINT := Ulefone/GQ5020BH1/GQ5020BH1:15/AP3A.240905.015.A2/1764319343:user/release-keys
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="GQ5020BH1-user 15 AP3A.240905.015.A2 1764319343 release-keys"
