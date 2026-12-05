#!/bin/bash

set -e

# Jika ada perintah yang dioper (misal: bash, ls, php -v), jalankan itu.
# Ini sangat berguna untuk debugging image.
if [ $# -gt 0 ]; then
    exec "$@"
fi

# Jika tidak ada perintah, jalankan inisialisasi RDM dan Apache
if [ ! -f /var/www/html/index.php ]; then
    echo "========================================="
    echo "  Initializing RDM MiniHosting Installer  "
    echo "========================================="
    
    cp -R /opt/minihosting/* /var/www/html/
    
    chown -R www-data:www-data /var/www/html
    chmod -R 755 /var/www/html
else
    echo "RDM sudah terinstal. Melewati proses MiniHosting..."
fi

# Jalankan Apache di foreground
exec apache2-foreground
