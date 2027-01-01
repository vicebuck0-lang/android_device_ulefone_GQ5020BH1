#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Project
# SPDX-License-Identifier: Apache-2.0
#
# Ulefone Armor X16 Pro (codename GQ5020BH1, board Armor_X16_Pro, mt6835)
# Values verified 2026-12-16 from Huna's slot-A dump; see ../../../../README.md
# and dump/SHA256SUMS.txt. Remaining TODO/VERIFY items are genuinely unknown.
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_GQ5020BH1.mk

COMMON_LUNCH_CHOICES := \
    twrp_GQ5020BH1-user \
    twrp_GQ5020BH1-userdebug \
    twrp_GQ5020BH1-eng
