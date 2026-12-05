#
# Copyright (C) 2022 The Android Open Source Project
# Copyright (C) 2022 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Only the below variable(s) need to be changed!
#
# Define hardware platform
PRODUCT_PLATFORM := kona

# The below variables will be generated automatically
#
# Release name (automatically taken from this file's suffix)
PRODUCT_RELEASE_NAME := c2q

# Custom vendor used in build tree (automatically taken from this file's prefix)
CUSTOM_VENDOR := twrp

# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Inherit from our custom product configuration
$(call inherit-product, vendor/$(CUSTOM_VENDOR)/config/common.mk)

# OEM Info (automatically taken from device tree path)
BOARD_VENDOR := samsung

## Device identifier. This must come after all inclusions
PRODUCT_DEVICE := c2q
PRODUCT_NAME := twrp_c2q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := Galaxy Note20 Ultra 5G
PRODUCT_MANUFACTURER := samsung

# Default device path for tree
DEVICE_PATH := device/samsung/c2q

# Inherit from hardware-specific part of the product configuration
$(call inherit-product, device/$(PRODUCT_BRAND)/$(PRODUCT_DEVICE)/device.mk)
