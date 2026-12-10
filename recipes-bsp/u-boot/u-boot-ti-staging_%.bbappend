FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:ecu1270 = " file://keys"

#SRC_URI:append:j722s-ecu1270 = " file://0001-u-boot-ti-staging-init-commit-for-ecu1270-es2-1.patch "
SRC_URI:append:ecu1270 = " file://0001-source-code-mod-for-ECU1270.patch "
SRC_URI:append:ecu1270 = " file://0002-modify-dts-for-ecu1270.patch "
SRC_URI:append:ecu1270 = " file://0003-add-ddr-config-for-4g-version.patch "
SRC_URI:append:ecu1270 = " file://0004-addd-dtsi-for-2G-DDR-used-by-sunday-powers.patch "
SRC_URI:append:ecu1270 = " file://0005-enable-phy-on-u-boot-for-SI-testing.patch "
SRC_URI:append:ecu1270 = " file://0006-ecu1270-cxmt-4G-DDR-support.patch "
SRC_URI:append:ecu1270 = " file://0007-ecu1270-print-adv_board_id-in-k3-ddrss-probe.patch "

# Platform baseline — always. Sets default bootcmd = run normal_bootcmd.
SRC_URI:append:j722s-ecu1270 = " file://board-base.cfg "

# RAUC bootcmd override — ONLY when enabled, and AFTER board-base.cfg so it wins.
SRC_URI:append:j722s-ecu1270 = "${@' file://rauc_env.cfg' if d.getVar('RAUC_ENABLED') == '1' else ''}"

do_configure:prepend:ecu1270() {
	if [[ -f "${WORKDIR}/keys/custMpk.pem" ]] && [[ -f "${WORKDIR}/keys/custMpk.crt" ]] && [[ -f "${WORKDIR}/keys/custMpk.key" ]]; then
		echo "Overwriting U-Boot built-in key"
		cp -f ${WORKDIR}/keys/custMpk.pem ${S}/arch/arm/mach-k3/keys/custMpk.pem
		cp -f ${WORKDIR}/keys/custMpk.crt ${S}/arch/arm/mach-k3/keys/custMpk.crt
		cp -f ${WORKDIR}/keys/custMpk.key ${S}/arch/arm/mach-k3/keys/custMpk.key
	fi
}


