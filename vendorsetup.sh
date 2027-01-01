# OrangeFox build vars for Ulefone Armor X16 Pro (GQ5020BH1)
# A/B, Virtual A/B, recovery in vendor_boot (header v4), no recovery partition.
# Var names verified 2027-01-01 against OrangeFox fox_12.1 build_vars
# (wiki.orangefox.tech/dev/build_vars):
# - FOX_VENDOR_BOOT_RECOVERY is the current name (renamed from
#   OF_VENDOR_BOOT_RECOVERY); vendor_boot-as-recovery is experimental.
# - OF_PATCH_AVB20 dropped: ignored on A/B devices and with FOX_VANILLA_BUILD.
# - OF_USE_MAGISKBOOT dropped: now enabled automatically in all cases.
# - OF_DONT_PATCH_ENCRYPTED_DEVICE dropped: always enabled now.
export FOX_BUILD_DEVICE=GQ5020BH1
export FOX_AB_DEVICE=1
export FOX_VIRTUAL_AB_DEVICE=1
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=0
export FOX_VENDOR_BOOT_RECOVERY=1
export FOX_VANILLA_BUILD=1
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_FORCE_PREBUILT_KERNEL=1
