PKG_CODE="SSTxz"
VERSION="5.8.4"
URL="https://github.com/tukaani-project/xz/releases/download/v5.8.4/xz-5.8.4.tar.gz"
SHA256="0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9"

build_xz() {
    banner "Building: xz ${VERSION}"
    local dest="${STAGING}/xz"
    rm -rf "$dest" "${WORK}/xz-${VERSION}"

    download "${URL}" "${SOURCES}/xz-${VERSION}.tar.gz" || return 1
    verify_sha256 "${SOURCES}/xz-${VERSION}.tar.gz" "${SHA256}" || return 1
    cd "$WORK" && tar xf "${SOURCES}/xz-${VERSION}.tar.gz"

    std_cross_build xz "${WORK}/xz-${VERSION}" "$dest" \
        --disable-doc --disable-nls

    # Stage for downstream (tar needs liblzma)
    cp "${dest}${PREFIX}/lib"/liblzma.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp "${dest}${PREFIX}/include"/lzma.h "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    cp -r "${dest}${PREFIX}/include"/lzma "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/xz"
}
