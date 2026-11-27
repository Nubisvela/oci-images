#!/bin/sh
set -eu

eval "$(xx-info env)"
TRIPLET="$(xx-info triple)"
export CC="xx-cc"
export PKG_CONFIG_PATH="/${TRIPLET}/lib/pkgconfig:/${TRIPLET}/usr/lib/pkgconfig"
export LIBRARY_PATH="/${TRIPLET}/lib:/${TRIPLET}/usr/lib"
export LDFLAGS="-L/${TRIPLET}/lib -L/${TRIPLET}/usr/lib"
export CPPFLAGS="-I/${TRIPLET}/include -I/${TRIPLET}/usr/include"

apt-get update
apt-get install -y --no-install-recommends clang lld file build-essential curl ca-certificates
xx-apt-get update
xx-apt-get install -y gcc libc6-dev libcurl4-openssl-dev libssl-dev libexpat1-dev zlib1g-dev libpcre2-dev

update-ca-certificates

which clang
xx-cc -dumpmachine

curl -fsSL -o /tmp/git.tar.gz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.gz"
mkdir -p /usr/src/git
tar -xzf /tmp/git.tar.gz -C /usr/src/git --strip-components=1

cd /usr/src/git
./configure \
    --build=$(gcc -dumpmachine) \
    --host=$(xx-info) \
    --prefix=/usr/local \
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
