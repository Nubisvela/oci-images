#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends ca-certificates gnupg wget

update-ca-certificates

now="$(date '+%s')"
arch="$(dpkg --print-architecture)"; arch="${arch##*-}"
url=
case "$arch" in
	'amd64')
		url='https://dl.google.com/go/go1.27.4.linux-amd64.tar.gz'
		sha256='7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840'
		;;
	'arm64')
		url='https://dl.google.com/go/go1.27.4.linux-arm64.tar.gz'
		sha256='3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92'
		;;
	'riscv64')
		url='https://dl.google.com/go/go1.27.4.linux-riscv64.tar.gz'
		sha256='19e9c376178180588954a896baca95f8baa03b69216f18316af4ee2c251cc623'
		;;
	*) echo >&2 "error: unsupported architecture '$arch' (likely packaging update needed)"; exit 1 ;;
esac

wget -O go.tgz.asc "$url.asc"
wget -O go.tgz "$url" --progress=dot:giga
echo "$sha256 *go.tgz" | sha256sum -c -

# https://github.com/golang/go/issues/14739#issuecomment-324767697
GNUPGHOME="$(mktemp -d)"; export GNUPGHOME
# https://www.google.com/linuxrepositories/
gpg --batch --keyserver keyserver.ubuntu.com --recv-keys 'EB4C 1BFD 4F04 2F6D DDCC  EC91 7721 F63B D38B 4796'
# let's also fetch the specific subkey of that key explicitly that we expect "go.tgz.asc" to be signed by, just to make sure we definitely have it
gpg --batch --keyserver keyserver.ubuntu.com --recv-keys '2F52 8D36 D67B 69ED F998  D857 78BD 6547 3CB3 BD13'
gpg --batch --verify go.tgz.asc go.tgz
gpgconf --kill all
rm -rf "$GNUPGHOME" go.tgz.asc

tar -C /usr/local -xzf go.tgz
rm go.tgz

# save the timestamp from the tarball so we can restore it for reproducibility, if necessary (see below)
SOURCE_DATE_EPOCH="$(stat -c '%Y' /usr/local/go)"
export SOURCE_DATE_EPOCH
touchy="$(date -d "@$SOURCE_DATE_EPOCH" '+%Y%m%d%H%M.%S')"
# for logging validation/edification
date --date "@$SOURCE_DATE_EPOCH" --rfc-2822
# sanity check (detected value should be older than our wall clock)
[ "$SOURCE_DATE_EPOCH" -lt "$now" ]

if [ "$arch" = 'armhf' ]; then
	[ -s /usr/local/go/go.env ]
	before="$(go env GOARM)"; [ "$before" != '7' ]
	{
		echo
		echo '# https://github.com/docker-library/golang/issues/494'
		echo 'GOARM=7'
	} >> /usr/local/go/go.env
	after="$(go env GOARM)"; [ "$after" = '7' ]
# (re-)clamp timestamp for reproducibility (allows "COPY --link" to be more clever/useful)
	touch -t "$touchy" /usr/local/go/go.env /usr/local/go
fi

# ideally at this point, we would just "COPY --link ... /usr/local/go/ /usr/local/go/" but BuildKit insists on creating the parent directories (perhaps related to https://github.com/opencontainers/image-spec/pull/970), and does so with unreproducible timestamps, so we instead create a whole new "directory tree" that we can "COPY --link" to accomplish what we want
mkdir /target /target/usr /target/usr/local
mv -vT /usr/local/go /target/usr/local/go
ln -svfT /target/usr/local/go /usr/local/go
touch -t "$touchy" /target/usr/local /target/usr /target

# smoke test
go version
# make sure our reproducibile timestamp is probably still correct (best-effort inline reproducibility test)
epoch="$(stat -c '%Y' /target/usr/local/go)"
[ "$SOURCE_DATE_EPOCH" = "$epoch" ]
fd . /target -H -I --newer "@$(stat -c %Y /target/usr/local/go)" -X sh -c 'ls -ld "$@" && exit "$#"' _
