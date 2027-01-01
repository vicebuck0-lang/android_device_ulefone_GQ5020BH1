# android_device_ulefone_GQ5020BH1

TWRP device tree for the **Ulefone Armor X16 Pro** (codename `GQ5020BH1`,
board `Armor_X16_Pro`).

> ⚠️ **Work in progress — bring-up tree, not a finished recovery.**
> Nothing built from this tree has been tested on the device yet.
> Expect iterations: display/touch, USB, module loading, and especially
> `/data` decryption may not work on the first build.

## Device specs (verified from device dump, 2026-12-16)

| | |
|---|---|
| Model | Ulefone Armor X16 Pro |
| Codename | `GQ5020BH1` |
| Platform | MediaTek mt6835 (Dimensity 6300 / MT6835T) |
| Android | 15 (SDK 35 system, SDK 33 vendor base) |
| Kernel | Linux 5.15.206-android13 (prebuilt, see below) |
| Display | 6.56" 1612×720, 120 Hz |
| RAM / storage | 8 GB / 256 GB |
| Partitions | A/B + Virtual A/B, dynamic partitions (`super` 9,663,676,416 B, group `main` 9,661,579,264 B) |
| Recovery | **In `vendor_boot`** — there is no recovery partition |
| Brightness | `/sys/class/leds/lcd-backlight/brightness`, max 259 |

## Important warnings

- **Recovery lives in `vendor_boot`.** Build target is `vendorbootimage`,
  never `recoveryimage`. A bad `vendor_boot` can break normal boot, not
  just recovery.
- **Prebuilts are KernelSU-patched.** `prebuilt/kernel`, `dtb.img`, and
  `dtbo.img` were extracted from a rooted (KernelSU), bootloader-unlocked
  phone — they are not pristine stock. Keep your own stock
  `vendor_boot_a` / `boot_a` / `init_boot_a` backups off-phone, in two
  places, with hashes verified, before flashing anything.
- **Decryption is untested.** FBE (`aes-256-xts:aes-256-cts`) with Trustonic
  keymint/gatekeeper; TWRP on the `twrp-12.1` base may not decrypt `/data`.
  Do not format data to "fix" that without a full backup.
- **Test on the inactive slot first.** Confirm current slot with
  `fastboot getvar current-slot`, flash only the inactive
  `vendor_boot_<slot>`, set it active, reboot recovery. Keep the stock
  backup ready to restore from fastboot. `fastboot boot vendor_boot.img`
  generally does not test vendor_boot recovery on A/B MediaTek devices.
- **Never relock the bootloader** with custom images flashed.

## Building

### GitHub Actions (included workflow)

`.github/workflows/build-twrp.yml` runs on push to `main`/`twrp-12.1` and
via **Actions → Build TWRP vendor_boot (GQ5020BH1) → Run workflow**.
It syncs the `twrp-12.1` minimal manifest, checks this repo out to
`device/ulefone/GQ5020BH1`, builds `vendorbootimage`, and uploads
`vendor_boot.img` (+ sha256, build log) as a run artifact.

### Locally

```bash
mkdir -p ~/twrp && cd ~/twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync -c --no-clone-bundle --no-tags -j$(nproc)
# clone/copy this repo to device/ulefone/GQ5020BH1/
export ALLOW_MISSING_DEPENDENCIES=true
. build/envsetup.sh
lunch twrp_GQ5020BH1-eng
mka vendorbootimage
# Output: out/target/product/GQ5020BH1/vendor_boot.img  (must be <= 67108864 bytes)
```

## Status / TODO

- [x] BoardConfig from real dump values (platform, header v4, AVB, super/group sizes, fstab from vendor ramdisk, brightness path/max)
- [x] Prebuilt kernel / DTB / DTBO wired in
- [ ] First successful build
- [ ] Display / touch / brightness verified in TWRP
- [ ] Recovery module set (stock `modules.load.recovery` has 181 modules; tree currently loads panel/DRM subset)
- [ ] `/data` decryption (Trustonic keymint)
- [ ] USB / adbd / fastbootd, storage, backup/restore
