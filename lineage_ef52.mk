#
# Copyright (C) 2015-2016 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from ef52 device
$(call inherit-product, device/pantech/ef52/ef52.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_ef52
PRODUCT_DEVICE := ef52
PRODUCT_MANUFACTURER := PANTECH
PRODUCT_MODEL := VEGA IRON

PRODUCT_BRAND := PANTECH
TARGET_VENDOR := PANTECH
TARGET_VENDOR_PRODUCT_NAME := ef52
TARGET_VENDOR_DEVICE_NAME := ef52

PRODUCT_GMS_CLIENTID_BASE := android-pantech

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="msm8960-user 4.4.2 KOT49H IM-A870K.010 release-keys"

BUILD_FINGERPRINT := VEGA/VEGA_IM-A870K/ef52k:4.4.2/KOT49H/IM-A870K.010:user/release-keys
