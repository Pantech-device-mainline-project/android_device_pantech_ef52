#!/bin/bash
#
# Copyright (C) 2016 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

set -e

export DEVICE=ef52
export DEVICE_COMMON=msm8960-common
export VENDOR=pantech

./../$DEVICE_COMMON/setup-makefiles.sh "$@"
