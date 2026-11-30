FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:beagley-ai = " \
    file://vx_app_rtos_linux_c7x_1.out \
    file://vx_app_rtos_linux_c7x_2.out \
    file://vx_app_rtos_linux_mcu2_0.out \
"

do_install:append:beagley-ai() {
    FW_SRC="${UNPACKDIR}"
    [ -f "${FW_SRC}/vx_app_rtos_linux_c7x_1.out" ] || FW_SRC="${WORKDIR}"

    install -d ${D}${nonarch_base_libdir}/firmware/vision_apps_eaik
    rm -f ${D}${nonarch_base_libdir}/firmware/vision_apps_eaik/*.signed

    install -m 0644 ${FW_SRC}/vx_app_rtos_linux_c7x_1.out ${D}${nonarch_base_libdir}/firmware/vision_apps_eaik/
    install -m 0644 ${FW_SRC}/vx_app_rtos_linux_c7x_2.out ${D}${nonarch_base_libdir}/firmware/vision_apps_eaik/
    install -m 0644 ${FW_SRC}/vx_app_rtos_linux_mcu2_0.out ${D}${nonarch_base_libdir}/firmware/vision_apps_eaik/
}

