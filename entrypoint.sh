#!/bin/bash

set -e

# Cek apakah folder web kosong atau belum ada index.php
if [ ! -f /var/www/html/index.php ]; then
    echo "========================================="
    echo "  Initializing RDM MiniHosting Installer  "
    echo "========================================="
    
    # Copy semua file dari folder /opt/minihosting ke /var/www/html
    cp -R /opt/minihosting/* /var/www/html/
    
    # Pastikan folder writable (izinkan Apache menulis file instalasi)
    chown -R www-data:www-data /var/www/html
    chmod -R 755 /var/www/html
else
    echo "RDM sudah terinstal. Melewati proses MiniHosting..."
fi

# Jalankan Apache di foreground agar container tetap hidup
exec apache2-foreground
