#!/sbin/sh
# Hardened version of the stock TWRP postrecoveryboot.sh.
# Purpose: if the ROM ships install-recovery.sh that would restore stock
# recovery, repack boot once so the script no longer matches.
# Every step is checked; on ANY failure we abort WITHOUT writing boot.
# A failed repack must never become a bootloop.

LOG=/tmp/recovery.log
BOOT_DEV=/dev/block/by-name/boot
BOOT_PARTITION_SIZE=61865984

log() { echo "I:postrecoveryboot: $*" >> "$LOG"; }
fail() { log "ABORT: $*"; umount /tmp/vendor 2>/dev/null; rm -rf /tmp/vendor /tmp/out; exit 0; }

mkdir -p /tmp/vendor || exit 0
if ! mount -t ext4 -o ro /dev/block/mapper/vendor /tmp/vendor 2>/dev/null; then
  log "EXT4 mount failed, trying EROFS"
  mount -t erofs /dev/block/mapper/vendor /tmp/vendor 2>/dev/null || fail "vendor mount failed"
fi

if [ -f /tmp/vendor/bin/install-recovery.sh ]; then
  BOOT_HASH=$(sha1sum "$BOOT_DEV" | cut -d ' ' -f 1)
  EXPECTED_BOOT_HASH=$(sed -n '5p' /tmp/vendor/bin/install-recovery.sh | cut -d ':' -f 4 | sed 's/ .*//')
  if [ -n "$EXPECTED_BOOT_HASH" ] && [ "$BOOT_HASH" = "$EXPECTED_BOOT_HASH" ]; then
    log "Repacking boot image to prevent stock ROM replacing recovery"
    mkdir -p /tmp/out || fail "mkdir /tmp/out"
    cd /tmp/out || fail "cd /tmp/out"
    cat "$BOOT_DEV" > boot.img || fail "read boot partition"
    cp boot.img boot-backup.img || fail "backup boot image"
    magiskboot unpack boot.img || fail "magiskboot unpack"
    magiskboot repack boot.img || fail "magiskboot repack"
    magiskboot cleanup
    [ -f new-boot.img ] || fail "new-boot.img missing"
    # Validate before writing: magic + size
    MAGIC=$(dd if=new-boot.img bs=8 count=1 2>/dev/null)
    [ "$MAGIC" = "ANDROID!" ] || fail "new boot image has bad magic: $MAGIC"
    SIZE=$(wc -c < new-boot.img)
    [ "$SIZE" -le "$BOOT_PARTITION_SIZE" ] || fail "new boot image too big: $SIZE"
    [ "$SIZE" -gt 0 ] || fail "new boot image empty"
    dd if=new-boot.img of="$BOOT_DEV" conv=notrunc,fsync || fail "dd write to boot"
    log "Boot repack written OK ($SIZE bytes)"
    cd /
    rm -rf /tmp/out
  fi
fi

umount /tmp/vendor 2>/dev/null
rm -rf /tmp/vendor
exit 0
