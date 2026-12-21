FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

do_compile:prepend() {
	if [ "${MACHINE}" = "ucm-imx8m-mini" ]; then
		BOOTLOADER="flash.bin-${MACHINE}-${UBOOT_CONFIG}"
	else
		BOOTLOADER=$(basename $(ls ${UNPACKDIR}/recipe-sysroot/boot/imx-boot-* | head -1))
	fi
	sed -i "s|##BOOTLOADER##|${BOOTLOADER}|" ${UNPACKDIR}/boot.script
}

DEPENDS += "imx-boot"
do_compile[depends] += "u-boot-compulab:do_deploy"
