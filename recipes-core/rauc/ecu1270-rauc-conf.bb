SUMMARY = "ECU-1270 RAUC system configuration, keyring and setup service"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"

COMPATIBLE_MACHINE = "j722s-ecu1270"
PACKAGE_ARCH = "${MACHINE_ARCH}"

inherit systemd

RPROVIDES:${PN} += "virtual-rauc-conf"

INHIBIT_DEFAULT_DEPS = "1"
do_compile[noexec] = "1"

SRC_URI = " \
    file://ca.cert.pem \
    file://rauc-setup-env.sh \
    file://rauc-setup-env.service \
"

RDEPENDS:${PN} += "util-linux-lsblk util-linux-mountpoint"

SYSTEMD_SERVICE:${PN} = "rauc-setup-env.service"
SYSTEMD_AUTO_ENABLE:${PN} = "enable"

RAUC_SYSTEM_COMPATIBLE ?= "ecu1270"
RAUC_BUNDLE_FORMAT ?= "plain"

do_install() {
    install -d ${D}${sysconfdir}/rauc
    install -m 0644 ${WORKDIR}/ca.cert.pem ${D}${sysconfdir}/rauc/
    echo "# Placeholder - generated at boot by rauc-setup-env.service" \
        > ${D}${sysconfdir}/rauc/system.conf

    install -d ${D}${bindir}
    install -m 0755 ${WORKDIR}/rauc-setup-env.sh ${D}${bindir}/rauc-setup-env.sh
    sed -i \
        -e 's/@RAUC_SYSTEM_COMPATIBLE@/${RAUC_SYSTEM_COMPATIBLE}/g' \
        -e 's/@RAUC_BUNDLE_FORMATS@/${RAUC_BUNDLE_FORMAT}/g' \
        ${D}${bindir}/rauc-setup-env.sh

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/rauc-setup-env.service ${D}${systemd_system_unitdir}/

    install -d ${D}/data
}

FILES:${PN} += "${systemd_system_unitdir}/rauc-setup-env.service ${sysconfdir}/rauc/system.conf /data"
