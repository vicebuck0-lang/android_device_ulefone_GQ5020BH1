#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Project
# SPDX-License-Identifier: Apache-2.0
#
# Ulefone Armor X16 Pro (codename GQ5020BH1, board Armor_X16_Pro, mt6835)
# Values verified 2026-12-16 from Huna's slot-A dump; see ../../../../README.md
# and dump/SHA256SUMS.txt. Remaining TODO/VERIFY items are genuinely unknown.
#

DEVICE_PATH := device/ulefone/GQ5020BH1

# Building with the TWRP minimal manifest (twrp-12.1): vendor-side modules
# such as bootctrl.mt6835 are not in the manifest, and recovery/root files
# can duplicate PRODUCT_COPY_FILES destinations.
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true

# Architecture (verified: ro.product.cpu.abilist=arm64-v8a,armeabi-v7a,armeabi)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := generic
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := generic

# Platform (verified: ro.board.platform/ro.hardware/ro.boot.hardware=mt6835,
# ro.product.board=Armor_X16_Pro, Dimensity 6300 / MT6835T)
TARGET_BOARD_PLATFORM := mt6835
TARGET_BOOTLOADER_BOARD_NAME := mt6835
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt

# Kernel / boot image (verified by parsing stock slot-A images)
# boot_a: header v4, kernel 22677316 B (LZ4-legacy compressed,
#   Linux 5.15.206-android13-Wild), ramdisk 553575 B (KernelSU-patched, see README)
# init_boot_a: header v4, ramdisk 2570326 B, no kernel
# vendor_boot_a: header v4, page 4096, vendor ramdisk 27108379 B in ONE
#   platform fragment (type 1, unnamed) that also contains recovery
#   (system/bin/recovery, init.recovery.mt6835.rc, modules.load.recovery),
#   DTB 181850 B, cmdline below, no bootconfig.
# twrp-12.1 build/make only recognizes BOARD_BOOT_HEADER_VERSION; without it
# BUILDING_VENDOR_BOOT_IMAGE stays empty and board_config.mk aborts with
# "Should not set BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT if not
# building vendor_boot image" (run #2 failure, 2027-01-01).
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --dtb $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --vendor_cmdline "$(BOARD_KERNEL_CMDLINE)"
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE) --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --kernel_offset 0x00000000 --ramdisk_offset 0x26f00000
BOARD_MKBOOTIMG_ARGS += --tags_offset 0x07c80000 --dtb_offset 0x07c80000
# TODO/VERIFY offsets against chosen branch's mkbootimg conventions:
# stock vendor_boot addrs: kernel 0x40000000, ramdisk 0x66f00000, dtb/tags 0x47c80000.
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
# ^ present: extracted LZ4-legacy compressed stock kernel (22677316 B)
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
# ^ present: 181850 B, extracted from vendor_boot
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
# ^ present: stock dtbo_a trimmed to header total_size 113305 B
#   (1 DT entry, 113241 B, page 2048); partition itself is 8388608 B
# NOTE: do not set BOARD_INCLUDE_DTB_IN_BOOTIMG here: on twrp-12.1 that makes
# vendor_boot depend on $(PRODUCT_OUT)/dtb.img, which only has a build rule
# when BOARD_PREBUILT_DTBIMAGE_DIR is set (kernel build output). The prebuilt
# DTB is passed to mkbootimg directly via --dtb above instead.
# BOARD_INCLUDE_RECOVERY_DTBO is for header-v2 recovery images; dtbo is its
# own partition here, so it is not set either.
BOARD_RAMDISK_USE_LZ4 := true

# A/B, Virtual A/B, dynamic partitions (verified from getprop + fstab.mt6835)
AB_OTA_UPDATER := true
TARGET_NO_RECOVERY := true
BOARD_USES_RECOVERY_AS_BOOT := false
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
# Pack recovery as its own (type-2) ramdisk fragment in vendor_boot.
# Without this, run #7 "succeeded" with a ~186KB vendor_boot containing
# no recovery at all. Stock uses a single platform fragment containing
# recovery; the built recovery fragment is meant to be repacked into /
# referenced against the stock vendor_boot (platform modules) rather
# than flashing a bare built image. Var verified in build/make
# board_config.mk + core/Makefile (twrp-12.1/fox_12.1 base).
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
# PRODUCT_USE_DYNAMIC_PARTITIONS is set in device.mk; assigning it here
# aborts lunch on twrp-12.1 (readonly variable, run #1 log).
# Logical partitions verified in stock fstab + lpdump (erofs/ext4, slotselect):
# system system_ext product vendor vendor_dlkm odm_dlkm system_dlkm.
# system_dlkm is omitted from the build list: twrp-12.1 config.mk only allows
# system vendor product system_ext odm vendor_dlkm odm_dlkm in
# BOARD_<group>_PARTITION_LIST and aborts on system_dlkm. The stock partition
# still exists on-device; it is just not declared to this build branch.
BOARD_DYNAMIC_PARTITION_LIST := system system_ext product vendor vendor_dlkm odm_dlkm
# vendor/product/system_ext are separate logical partitions (verified in
# fstab + lpdump), not directories under system. Without these, twrp-12.1
# board_config.mk defaults TARGET_COPY_OUT_VENDOR to system/vendor, so
# BOARD_USES_VENDORIMAGE stays empty and system/core/rootdir creates
# root/vendor as a symlink to /system/vendor in the baseline ramdisk.
# Recovery-variant vendor modules (boot HAL impl etc.) install into a real
# recovery/root/vendor directory, and the recovery ramdisk rsync of the
# baseline ramdisk over recovery/root then fails: "could not make way for
# new symlink: root/vendor / cannot delete non-empty directory: root/vendor"
# (run #4, 2027-01-01). TARGET_COPY_OUT_VENDOR := vendor sets
# BOARD_USES_VENDORIMAGE, so root/vendor is a directory and rsync merges.
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
# vendor_dlkm/odm_dlkm are also separate logical partitions (fstab + lpdump).
# Declaring their image FS types below without these copy-outs defaults them
# to vendor/vendor_dlkm and vendor/odm_dlkm, and twrp-12.1 board_config.mk
# check_image_config then aborts: "TARGET_COPY_OUT_VENDOR_DLKM must be set
# to 'vendor_dlkm' to use a vendor_dlkm image" (run #6, 2027-01-01, line 691;
# odm_dlkm would fail the same way at line 760).
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm

# Declaring separate product/system_ext copy-outs makes twrp-12.1
# board_config.mk require an image file system type for each logical
# partition (run #5, 2027-01-01: "If TARGET_COPY_OUT_PRODUCT is 'product',
# either BOARD_PREBUILT_PRODUCTIMAGE or BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE
# must be set"). Stock logical partitions are erofs (fstab.mt6835, with ext4
# fallback entries); this build only produces vendorbootimage, so these
# declarations satisfy config validation and no system/vendor/product image
# is built from them. ext4 is used because it is unambiguously supported by
# the twrp-12.1 build system.
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_ODM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
# Verified 2026-12-16 from lpdump (dump/lpdump.txt): metadata version 10.2,
# header flag virtual_ab_device, groups main_a/main_b each max 9661579264,
# super block device 9663676416 (difference = 2097152 metadata reserve).
# AOSP/TWRP convention: BOARD_SUPER_PARTITION_GROUPS names the group WITHOUT
# the _a/_b suffix; the build appends the slot suffix to produce main_a/main_b
# in LP metadata. So group "main" here == stock main_a/main_b. Do NOT write
# "main_a main_b" as two groups; that would generate main_a_a etc.
BOARD_SUPER_PARTITION_SIZE := 9663676416
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 9661579264
BOARD_MAIN_PARTITION_LIST := $(BOARD_DYNAMIC_PARTITION_LIST)

# Partition sizes = dumped full-partition file sizes (slot A)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_DTBOIMG_PARTITION_SIZE := 8388608
BOARD_FLASH_BLOCK_SIZE := 262144
# Verified 2026-12-16 via blockdev --getsize64 (dump/sizes.txt):
BOARD_USERDATAIMAGE_PARTITION_SIZE := 244485947392
BOARD_METADATAIMAGE_PARTITION_SIZE := 67108864
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_METADATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_USES_METADATA_PARTITION := true

# AVB (verified parsing vbmeta_a: AVB 1.0 header, algorithm SHA256_RSA2048,
# flags=1 i.e. hashtree-disabled, rollback_index=0, avbtool 1.3.0;
# chain partitions: boot rbloc 3, vbmeta_system rbloc 2, vbmeta_vendor rbloc 4;
# hash descriptors: dtbo, init_boot, vendor_boot;
# hashtree descriptors: product, system_ext, vendor_dlkm, odm_dlkm, system_dlkm)
BOARD_AVB_ENABLE := true
BOARD_AVB_VBMETA_SYSTEM := system
BOARD_AVB_VBMETA_VENDOR := vendor
# TODO/VERIFY exact vbmeta_system/vendor partition groupings from their images.
# Custom vendor_boot will not match stock hash descriptor; bootloader is
# unlocked (verifiedbootstate=orange). Plan: disable verification via
# BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3  # TODO/VERIFY before any flash

# Crypto (verified: ro.crypto.type=file, metadata.enabled=true,
# /data f2fs fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized,
# keydirectory=/metadata/vold/metadata_encryption; Trustonic keymint/gatekeeper)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_QCOM_FBE_DECRYPTION := false
# TODO/VERIFY decryption actually works with Trustonic keymint blobs; unproven.

# TWRP display/input (panel 1612x720; panel modules in modules.load.recovery:
# panel-jingtai-gc7272-hdplus-dsi-vdo, panel-txd-hdplus-td4160-dsi-vdo{,-gms},
# mediatek-drm, mediatek-drm-panel-drv, mtk_panel_ext; touch DT compatible
# mediatek,touch / gcore,touchscreen, no obvious touch .ko in ramdisk)
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1612
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
# Brightness verified on device 2026-12-16 (dump/leds.txt screenshot):
# /sys/class/backlight/ is empty; leds are blue/green/lcd-backlight/red/vibrator,
# lcd-backlight max_brightness=259, brightness was 8 at capture.
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 259
TW_DEFAULT_BRIGHTNESS := 128
TW_LOAD_VENDOR_MODULES := "panel-jingtai-gc7272-hdplus-dsi-vdo.ko panel-txd-hdplus-td4160-dsi-vdo.ko panel-txd-hdplus-td4160-dsi-vdo-gms.ko mtk_panel_ext.ko mediatek-drm-panel-drv.ko mediatek-drm.ko"
# TODO/VERIFY full recovery module set: stock modules.load.recovery has 181
# modules (dump/extracted/vendor_platform-modules.load.recovery); TWRP build
# must include the vendor ramdisk modules or display/touch/USB may not work.
TW_EXCLUDE_DEFAULT_USB_INIT := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_USE_TOOLBOX := true
TW_INPUT_BLACKLIST := "hbtp_vm"

PLATFORM_SECURITY_PATCH := 2025-11-05
VENDOR_SECURITY_PATCH := 2025-11-05
PLATFORM_VERSION := 15
