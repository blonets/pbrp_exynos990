#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Enable project quotas and casefolding for emulated storage without sdcardfs
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# VNDK
PRODUCT_TARGET_VNDK_VERSION := 30

# API
PRODUCT_SHIPPING_API_LEVEL := 29

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.0-impl-mock \
    fastbootd

# Screen
TARGET_SCREEN_WIDTH := 1440
TARGET_SCREEN_HEIGHT := 3200

# Manual workaround for common tree
PRODUCT_COPY_FILES += $(call find-copy-subdir-files,*,$(DEVICE_PATH)/recovery/root,recovery/root)


# EROFS userspace tools: device binaries only exist in the android-14
# manifest (12.1 external/erofs-utils is host-only mkfs.erofs, and
# fsck.erofs/dump.erofs do not exist there at all). Kernel EROFS mount
# works on both; tools are added only where the modules exist.
ifneq ($(filter 34 35 36,$(PLATFORM_SDK_VERSION)),)
PRODUCT_PACKAGES += \
    mkfs.erofs.recovery \
    fsck.erofs.recovery \
    dump.erofs.recovery
endif

# Dynamic-partition / verified-boot tools (device binaries in both
# manifests; lpmake/lpadd/lpunpack are host-only, do not add them)
PRODUCT_PACKAGES += \
    lpflash \
    avbctl \
    bootctl

# Decryption HAL interface libs (present in the working homemade PBRP ramdisk)
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0 \
    android.hardware.gatekeeper@1.0

# Credit properties (About page uses MAINTAINER; these are for getprop)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.pb.maintainer=Osama_Abotammaa_blonets \
    ro.pb.device=c2s
