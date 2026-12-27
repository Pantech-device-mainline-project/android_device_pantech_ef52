#
# Copyright (C) 2016 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Pantech VEGA Iron (EF52) on the mainline kernel: board configuration.
#

DEVICE_PATH := device/pantech/ef52

include device/pantech/msm8960-common/BoardConfigCommon.mk

# Display
TARGET_SCREEN_DENSITY := 300

# Init
TARGET_INIT_VENDOR_LIB := libinit_ef52
TARGET_RECOVERY_DEVICE_MODULES := libinit_ef52

# Kernel: one DTB for the S, K and L
BOARD_KERNEL_APPEND_DTBS := qcom/qcom-apq8064-pantech-ef52.dtb
TARGET_KERNEL_CONFIG := \
    qcom_defconfig \
    pantech-apq8064.config \
    ef52.config

# OTA
TARGET_OTA_ASSERT_DEVICE := ef52l,ef52s,ef52k,ef52

# Partitions. The first 512 KiB of the boot partition are lk2nd: the image
# goes behind it.
BOARD_BOOTIMAGE_PARTITION_SIZE := 20447232
BOARD_CACHEIMAGE_PARTITION_SIZE := 419430400
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 20971520
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1782579200
BOARD_USERDATAIMAGE_PARTITION_SIZE := 27577531392

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop

-include vendor/pantech/ef52/BoardConfigVendor.mk
