PKG_CODE="SSTxz"
VERSION="5.8.3"
URL="https://github.com/tukaani-project/xz/releases/download/v5.8.3/xz-5.8.3.tar.gz"
SHA256=""

build_xz() {
    banner "Building: xz ${VERSION}"
    local dest="${STAGING}/xz"
    rm -rf "$dest" "${WORK}/xz-${VERSION}"

    download "${URL}" "${SOURCES}/xz-${VERSION}.tar.gz"
    cd "$WORK" && tar xf "${SOURCES}/xz-${VERSION}.tar.gz"

    std_cross_build xz "${WORK}/xz-${VERSION}" "$dest" \
        --disable-doc --disable-nls

    # Stage for downstream (tar needs liblzma)
    cp "${dest}${PREFIX}/lib"/liblzma.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp "${dest}${PREFIX}/include"/lzma.h "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    cp -r "${dest}${PREFIX}/include"/lzma "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/xz"
}
