#!/bin/sh
set -eu
cd "$(dirname "$0")/nginx-conf/certs"
umask 077
key='illia-ohonovskyi.key'
crt='illia-ohonovskyi.crt'
if [ ! -s "$key" ]; then
    openssl genrsa -out "$key" 2048
fi
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
openssl req -new -x509 -sha256 -days 365 -key "$key" -out "$tmp" \
    -subj '/CN=illia-ohonovskyi.local' \
    -addext 'subjectAltName=DNS:illia-ohonovskyi.local,DNS:www.illia-ohonovskyi.local' \
    -addext 'basicConstraints=critical,CA:FALSE' \
    -addext 'extendedKeyUsage=serverAuth'
install -m 644 "$tmp" "$crt.new"
mv "$crt.new" "$crt"
