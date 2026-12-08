#!/bin/sh
# xz/test.sh — runs on the Solaris 7 VM after pkgadd of SSTxz.
# Exit 0 = pass; non-zero = fail.

set -e
SST_PREFIX="${SST_PREFIX:-/opt/sst}"
XZ=${SST_PREFIX}/bin/xz
UNXZ=${SST_PREFIX}/bin/unxz

[ -x "$XZ"   ] || { echo "FAIL: $XZ not executable"; exit 1; }
[ -x "$UNXZ" ] || { echo "FAIL: $UNXZ not executable"; exit 1; }
file "$XZ" | grep -qi sparc \
    || { echo "FAIL: $XZ is not SPARC ELF: $(file $XZ)"; exit 1; }

$XZ --version | head -1

tmp=/tmp/sst-xz-test.$$
trap 'rm -f "$tmp" "$tmp.xz"' EXIT

# Round-trip: compress with xz, decompress with unxz, verify bytes.
printf "the quick brown fox jumps over the lazy dog\n" > "$tmp"
original_sum=$(sum "$tmp")
$XZ -z "$tmp" || { echo "FAIL: xz compress"; exit 1; }
[ -f "$tmp.xz" ] || { echo "FAIL: $tmp.xz not created"; exit 1; }
[ -f "$tmp"    ] && { echo "FAIL: original $tmp should be removed"; exit 1; }
$UNXZ "$tmp.xz" || { echo "FAIL: unxz decompress"; exit 1; }
[ -f "$tmp" ] || { echo "FAIL: decompressed $tmp missing"; exit 1; }
decompressed_sum=$(sum "$tmp")
[ "$original_sum" = "$decompressed_sum" ] \
    || { echo "FAIL: xz round-trip checksum mismatch"; exit 1; }

echo "PASS: xz round-trip smoke test"
