FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:beagley-ai = "file://uEnv-sk.txt"

do_deploy:beagley-ai() {
    install -d ${DEPLOYDIR}
    install -m 0644 ${S}/uEnv-sk.txt ${DEPLOYDIR}/uEnv.txt
}

SRC_URI:append:beagley-ai = " file://beagley-ai-grub.cfg"

do_deploy:append:beagley-ai() {
    SRC_DIR="${UNPACKDIR}"
    [ -f "${SRC_DIR}/beagley-ai-grub.cfg" ] || SRC_DIR="${WORKDIR}"
    install -m 0644 ${SRC_DIR}/beagley-ai-grub.cfg ${DEPLOYDIR}/beagley-ai-grub.cfg
}

