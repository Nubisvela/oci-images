#!/bin/sh
set -eu

eval "$(xx-info env)"
TRIPLET="$(xx-info triple)"
export CC="xx-cc"
export PKG_CONFIG_PATH="/${TRIPLET}/lib/pkgconfig:/${TRIPLET}/usr/lib/pkgconfig"
export LIBRARY_PATH="/${TRIPLET}/lib:/${TRIPLET}/usr/lib"
export LDFLAGS="-L/${TRIPLET}/lib -L/${TRIPLET}/usr/lib"
export CPPFLAGS="-I/${TRIPLET}/include -I/${TRIPLET}/usr/include"

apk update
apk add --no-cache make clang lld file curl ca-certificates
xx-apk update
xx-apk add --no-cache gcc linux-headers musl-dev curl-dev openssl-dev expat-dev zlib-dev pcre2-dev

update-ca-certificates

if [ "$TARGET_TRIPLET" = "x86_64-alpine-linux-musl" ]; then
    CURL_CONFIG_PATH="/usr/bin/curl-config"
else
    CURL_CONFIG_PATH="/${TARGET_TRIPLET}/usr/bin/curl-config"
fi
if [ ! -x "$CURL_CONFIG_PATH" ]; then
    echo "ERROR: curl-config not found or not executable at: $CURL_CONFIG_PATH" >&2
    echo "TARGET_TRIPLET is: $TARGET_TRIPLET" >&2
    echo "Available curl-config candidates:" >&2
    find / -name "curl-config" 2>/dev/null >&2 || true
    exit 1
fi
export CURL_CONFIG="$CURL_CONFIG_PATH"

curl -fsSL -o /tmp/git.tar.gz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.gz"
mkdir -p /usr/src/git
tar -xzf /tmp/git.tar.gz -C /usr/src/git --strip-components=1

cd /usr/src/git
./configure \
    --build=$(gcc -dumpmachine) \
    --host=$(xx-info) \
    --prefix=/usr/local \
    ac_cv_iconv_omits_bom=yes \
    ac_cv_fread_reads_directories=no \
    ac_cv_snprintf_returns_bogus=no \
    ac_cv_sane_mode_bits=yes \
    ac_cv_prog_cc_cross=yes > /tmp/configure.out 2>&1 || {
        echo "===== configure stdout ====="; cat /tmp/configure.out
        echo "===== config.log ====="; tail -n 80 config.log
        exit 1
    }
{ echo 'NO_GETTEXT=YesPlease';
    echo 'NO_MSGFMT=YesPlease';
    echo 'NO_REGEX=YesPlease';
    echo 'NO_SYS_POLL_H=1';
    echo 'ICONV_OMITS_BOM=Yes';
    echo 'INSTALL_SYMLINKS=1';
    echo 'USE_LIBPCRE2=YesPlease';
    echo 'USE_ZLIB=YesPlease';
    echo 'NO_RUST=YesPlease';
    echo 'NO_TCLTK=YesPlease';
    echo 'NO_PYTHON=YesPlease';
    echo 'NO_PERL=YesPlease';
    echo 'NO_CURSES=YesPlease'; } > config.mak
make -j"$(nproc)" QUIET_MAKE=YesPlease all
make QUIET_MAKE=YesPlease install DESTDIR=/out
