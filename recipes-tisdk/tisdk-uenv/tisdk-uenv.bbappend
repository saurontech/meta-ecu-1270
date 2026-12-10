# meta-ti-foundational adds "file://uEnv-sk.txt" to SRC_URI for every j722s
# machine, but only ships it for j722s-evm. This copy lets tisdk-uenv parse and
# fetch for j722s-ecu1270. It is NOT deployed: SDK 11.x does not set the
# "foundational" override, and the ECU1270 U-Boot bootcmd does not read uEnv.txt.
# Do not remove this file.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
