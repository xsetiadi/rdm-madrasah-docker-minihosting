#!/bin/bash

set -e

ARCH=$(uname -m)

cd /tmp

if [ "$ARCH" = "x86_64" ]; then
    FILE="ioncube_loaders_lin_x86-64.tar.gz"
elif [ "$ARCH" = "aarch64" ]; then
    FILE="ioncube_loaders_lin_aarch64.tar.gz"
else
    echo "Unsupported architecture: $ARCH"
    exit 1
fi

echo "Downloading ionCube for $ARCH..."
wget -q https://downloads.ioncube.com/loader_downloads/${FILE}

tar xzf ${FILE}

PHPVER=$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')
EXT_DIR=$(php-config --extension-dir)

cp ioncube/ioncube_loader_lin_${PHPVER}.so ${EXT_DIR}/

echo "zend_extension=${EXT_DIR}/ioncube_loader_lin_${PHPVER}.so" > /usr/local/etc/php/conf.d/00-ioncube.ini

# Bersihkan file sisa download agar image tetap ringan
rm -rf ${FILE} ioncube

echo "IonCube installed successfully for PHP ${PHPVER} on ${ARCH}"
