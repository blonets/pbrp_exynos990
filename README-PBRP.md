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
