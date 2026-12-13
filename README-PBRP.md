# PBRP device tree — Galaxy Note20 Ultra 5G (c2s, Exynos990)

PitchBlack Recovery built from source (manifest_pb android-12.1) using the
benly-binh24/twrp_exynos990 device tree adapted to `pb_c2s`.

- Kernel: prebuilt ExtremeKernel 4.19.325 (EROFS+ZIP, F2FS compression,
  sdfat/exFAT, NTFS, overlayfs), fetched at build time.
- Crypto: TW_INCLUDE_CRYPTO + FBE + fscrypt policy 2 + metadata decrypt.
  /data is encrypted; first test must verify decrypt + internal storage
  browsing/copy before anything else.
- Build: GitHub Actions workflow `.github/workflows/build-pbrp.yml`
  (push to android-12.1 or manual dispatch). Outputs recovery.img,
  PitchBlack zip (if produced) and OdinPack tar as artifacts + release.
- Flash: from current PBRP Install > Install Image > Recovery, or Odin
  USERDATA slot with Auto Reboot off. Keep rollback OdinPack handy.

## Feature hardening (2026-12-13, latest-source audit)

- Workflow builds BOTH manifest branches in parallel: `android-12.1`
  (closest to the working Vulcan homemade build) and `android-14.0`
  (latest PBRP manifest; only branch with device EROFS tools
  mkfs/fsck/dump.erofs). Artifacts/releases are suffixed per branch.
  Whichever decrypts /data on-device wins; keep the other as fallback.
- Sync fix: `remove-minimal.xml` is already included by
  `pbrp-default.xml`; adding it again as a local manifest breaks sync.
- USB init restored verbatim from the working Vulcan ramdisk
  (adb/MTP/fastboot/mass_storage configfs; the tree copy was a broken
  884-byte stub). Note: kernel has no CONFIG_USB_CONFIGFS_MASS_STORAGE,
  same as Vulcan, so mass-storage may silently no-op; MTP is the path.
- Added flags: TW_INCLUDE_FASTBOOTD, TW_ENABLE_BLKDISCARD,
  TW_INCLUDE_FB2PNG (screenshots), TW_INCLUDE_JPEG,
  TW_USE_SAMSUNG_HAPTICS, PB_TORCH_PATH (rear_flash node from Vulcan),
  TARGET_OTA_ASSERT_DEVICE (c2s/c2slte/SM-N986B/SM-N985F),
  lpflash/avbctl/bootctl packages, vbmeta+boot backup/flashimg in
  twrp.flags.
- Kernel (prebuilt ExtremeKernel 4.19.325): EROFS+ZIP, F2FS compression
  (lzo/lz4/zstd), sdfat/exFAT, NTFS (ro kernel + ntfs-3g userspace),
  overlayfs, dm-verity, FS encryption. NOT in kernel: SquashFS,
  dm-snapshot (no Virtual A/B snapshot merge), USB mass-storage gadget.
  Those need a kernel rebuild, not a device-tree flag.
- Decryption: unchanged crypto setup (FBE + fscrypt policy 2 + metadata
  decrypt + keymaster@3.0/gatekeeper@1.0 libs). TW_FORCE_KEYMASTER_VER
  deliberately NOT set. Android 16/17 / OneUI 8.5/9 decryption is NOT
  guaranteed until tested on-device; first test is always
  decrypt + browse/copy internal storage, rollback OdinPack in hand.
- Branch decision (latest-source audit 2026-12-13): android-12.1 is the
  live PBRP branch (bootable/recovery updated 2025-11, manifest 2025-09)
  and the first-test candidate. android-14.0 is frozen since 2024-09,
  same PBRP 4.0/TWRP 3.7.1 series, gains AIDL gatekeeper + device EROFS
  tools but no proven Samsung decryption benefit: EXPERIMENTAL only.
  No official PBRP/TWRP 15/16 branch exists (TeamWin latest is
  android-14.1, default still 12.1).
- Reviewer fixes: vbmeta flags=3; first flash = recovery.img only, do
  not touch vbmeta. Partition/super/brightness vars moved to root
  BoardConfig.mk (c2s/BoardConfig.mk was never included). Header
  os_version back to 14.0.0 matching both proven images. Prebuilt
  kernel/dtbo/dtb SHA256 pinned in workflow; firmware fetch failures
  warn loudly; build target (pbrp vs recoveryimage fallback) recorded
  in release notes; verify step parses boot header + ramdisk cpio and
  enforces size <= 69,009,408.
- fstab intentionally identical to the working Vulcan build
  (fileencryption=ice, no metadata_encryption line): it decrypts the
  current ROM as-is; do not "fix" it without matching the ROM fstab.
- BoardConfig structure: no device/samsung/c2s symlink (it caused
  "Multiple board config files for TARGET_DEVICE c2s"). The single
  wildcard match is device/samsung/exynos990/c2s/BoardConfig.mk, which
  includes the root BoardConfig.mk; device/samsung/c2s/ is a real
  folder with only pb.dependencies for roomservice lookup, and other
  devices' folders are removed from the copied tree in CI.
