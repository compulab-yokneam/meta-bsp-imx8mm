# Copyright 2017-2022 NXP

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://iw612_wlan.conf "

do_install:append () {
    install -m 0644 ${UNPACKDIR}/iw612_wlan.conf    ${D}${nonarch_base_libdir}/firmware/nxp
}

PACKAGES =+ "${PN}-iw612-config"
FILES:${PN}-iw612-config = "${nonarch_base_libdir}/firmware/nxp/iw612_wlan.conf"

