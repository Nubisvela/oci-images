#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends build-essential curl ca-certificates
xx-apt install -y libcurl4-openssl-dev libssl-dev libexpat1-dev zlib1g-dev libpcre2-dev

update-ca-certificates

curl -fsSL -o /tmp/git.tar.gz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.gz"
mkdir -p /usr/src/git
tar -xzf /tmp/git.tar.gz -C /usr/src/git --strip-components=1
cd /usr/src/git

TRIPLET="$(xx-info triple)"
export PKG_CONFIG_PATH="/usr/${TRIPLET}/lib/pkgconfig:/usr/${TRIPLET}/usr/lib/pkgconfig"
export LIBRARY_PATH="/usr/${TRIPLET}/lib:/usr/${TRIPLET}/usr/lib"
export LDFLAGS="-L/usr/${TRIPLET}/lib -L/usr/${TRIPLET}/usr/lib"
export CPPFLAGS="-I/usr/${TRIPLET}/include -I/usr/${TRIPLET}/usr/include"
eval "$(xx-info env)"
echo "LIBRARY_PATH: $LIBRARY_PATH"
echo "CPPFLAGS: $CPPFLAGS"
echo "LDFLAGS: $LDFLAGS"
echo "PKG_CONFIG_PATH" $PKG_CONFIG_PATH"
./configure \
    --build=$(xx-info) \
    --host=$(xx-info) \
    --prefix=/usr/local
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
