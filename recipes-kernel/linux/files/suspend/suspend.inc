# s2idle suspend/resume fixes for ECU-1270 (TI J722S).
#
# Not from CIP: the problems are in the TI base kernel together with the
# J722S DM firmware 11.1.9 (the TI-SCI power/clock firmware on the WKUP R5F),
# which reports no low power mode support (fw_caps 0x101). Without these
# patches an s2idle suspend leaves TI-SCI without answers, USB1 crashes at
# resume and four remote cores stop answering rpmsg.
#   0001       TI-SCI: set IO isolation only if the firmware supports it
#   0002       TI-SCI: query the wake reason only with low power mode (local)
#   0003-0009  USB1 (cdns3): re-initialise the TI wrapper at resume
#   0010       C7x: no suspend message; shut down, boot again after resume
#   0011       TI-SCI PM domains: GENPD_FLAG_ACTIVE_WAKEUP
#   0012       R5F: keep running cores running and powered (local)
# Applied after the CIP patches and the product patches 0001-0004.
SRC_URI:append:j722s-ecu1270 = " \
    file://suspend/0001-UPSTREAM-firmware-ti_sci-set-IO-Isolation-only-if-th.patch \
    file://suspend/0002-firmware-ti_sci-query-the-wake-reason-only-with-low-.patch \
    file://suspend/0003-UPSTREAM-usb-xhci-tegra-rename-runtime-boolean-to-is.patch \
    file://suspend/0004-UPSTREAM-usb-cdns3-ti-move-reg-writes-to-separate-fu.patch \
    file://suspend/0005-UPSTREAM-usb-cdns3-ti-run-HW-init-at-resume-if-HW-wa.patch \
    file://suspend/0006-UPSTREAM-usb-xhci-change-xhci_resume-parameters-to-e.patch \
    file://suspend/0007-UPSTREAM-usb-host-xhci-plat-allow-upper-layers-to-si.patch \
    file://suspend/0008-UPSTREAM-usb-host-cdns3-forward-lost-power-informati.patch \
    file://suspend/0009-PENDING-usb-cdns3-host-Handle-XHCI-device-nullptr-ex.patch \
    file://suspend/0010-TI-HACK-remoteproc-k3-dsp-Don-t-send-suspend-msg-for.patch \
    file://suspend/0011-pmdomain-ti-sci-set-the-GENPD_FLAG_ACTIVE_WAKEUP-fla.patch \
    file://suspend/0012-remoteproc-k3-r5-keep-running-cores-running-across-s.patch \
    "
