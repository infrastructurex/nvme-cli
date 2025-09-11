#!/usr/bin/env sh
set -e

VERSION=2.15
SOURCE=https://github.com/linux-nvme/nvme-cli/archive/refs/tags/v$VERSION.tar.gz

echo Downloading nvme-cli "$VERSION" ...
cd /build
wget "$SOURCE"

echo Extracting nvme-cli "$VERSION" ...
tar -xf v$VERSION.tar.gz
mv nvme-cli-$VERSION nvme-cli

echo Building nvme-cli ...
cd /build/nvme-cli

sed -i -E "/^sources \+= \[/,/^\]/c\
sources += [\
  'plugins/amzn/amzn-nvme.c'\
]" plugins/meson.build
cat plugins/meson.build
find plugins -mindepth 1 -maxdepth 1 -type d ! -name amzn ! -name feat ! -name lm ! -name ocp ! -name solidigm ! -name sed -exec rm -rf {} +

make "-j$(nproc)" static

echo Packaging nvme-cli ...
mkdir -p /export/usr/sbin
cd /export

cp /build/nvme-cli/.build/nvme usr/sbin
chmod 755 usr/sbin/nvme
upx usr/sbin/nvme

mkdir legal
cat > legal/nvme-cli<< EOF
Source  : $SOURCE
Version : $VERSION
Package : https://github.com/infrastructurex/nvme-cli/nvme-cli/download/$TAG/nvme-cli-$ARCH-$TAG.tar.gz
License :

EOF
cat /build/nvme-cli/LICENSE >> legal/nvme-cli
gzip legal/nvme-cli

tar -czvf /nvme-cli.tar.gz *
