# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present Team LibreELEC (https://libreelec.tv)

PKG_NAME="s9082c"
PKG_VERSION="1.1.0"
PKG_SHA256="25165acb003ab6ff52817b0591ab33618e31cebb00fefaa4f8ac280373dc8683"
PKG_LICENSE="GPL"
PKG_SITE="https://github.com/Neur-alx/s9082c-linux-driver"
PKG_URL="https://github.com/Neur-alx/s9082c-linux-driver/archive/refs/tags/v${PKG_VERSION}.tar.gz"
PKG_SOURCE_NAME="s9082c-linux-driver-${PKG_VERSION}.tar.gz"
PKG_LONGDESC="SmartChip S9082C / S9082xs (02E7:9082) SDIO Wi-Fi Linux driver"
PKG_IS_KERNEL_PKG="yes"

make_target() {
  kernel_make \
    KSRC=$(kernel_path) \
    USER_MODULE_NAME=s9082c
}

makeinstall_target() {
  mkdir -p ${INSTALL}/$(get_full_module_dir)/${PKG_NAME}
  cp *.ko ${INSTALL}/$(get_full_module_dir)/${PKG_NAME}
}
