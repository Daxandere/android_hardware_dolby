#
# Copyright (C) 2022 FlamingoOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DOLBY_PATH := hardware/dolby

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DOLBY_PATH)/sepolicy/vendor

# HIDL / VINTF
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DOLBY_PATH)/dolby_framework_matrix.xml
DEVICE_MANIFEST_FILE += \
    $(DOLBY_PATH)/vendor.dolby.hardware.dms@2.0-service.xml

ifneq ($(TARGET_PRODUCT),lineage_tundra)
DEVICE_MANIFEST_FILE += $(DOLBY_PATH)/vendor.dolby.media.c2.xml
endif
