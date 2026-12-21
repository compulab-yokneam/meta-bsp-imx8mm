do_install:append() {
	if ${@bb.utils.contains('MACHINE_FEATURES', 'nxpiw612-sdio', 'true', 'false', d)}; then
		install -dm 0755 ${D}${libdir}/modules-load.d
		echo "btnxpuart" > ${D}${libdir}/modules-load.d/20btnxpuart.conf
	fi
}

# The firmware package owns the board's moal configuration.  The module
# class would otherwise generate a second, conflicting modprobe file.
module_conf_moal:ucm-imx8m-mini = ""

FILES:${PN} += "${libdir}/modules-load.d/*"
