# 1. Gunakan base image resmi PHP 8.2 dengan Apache
FROM php:8.2-apache

# 2. Set environment agar apt-get tidak memunculkan prompt interaktif saat build
ENV DEBIAN_FRONTEND=noninteractive

# 3. Install dependensi sistem yang dibutuhkan RDM & PHP Extensions
# Trik: gabungkan semua perintah dan hapus /var/lib/apt/lists/* agar image tidak bengkak
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    curl \
    unzip \
    ca-certificates \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    libonig-dev \
    && rm -rf /var/lib/apt/lists/*

# 4. Konfigurasi dan install ekstensi PHP yang dibutuhkan RDM
# -j$(nproc) membuat proses kompilasi lebih cepat dengan menggunakan semua core CPU
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
    mysqli \
    mbstring \
    gd \
    zip \
    intl \
    dom

# 5. Aktifkan mod_rewrite Apache & Izinkan .htaccess (SANGAT PENTING untuk CodeIgniter)
# RDM menggunakan .htaccess untuk routing, jika AllowOverride None, aplikasi akan error 404
RUN a2enmod rewrite \
    && sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

# 6. Jalankan script installer ionCube
COPY install-ioncube.sh /tmp/install-ioncube.sh
RUN chmod +x /tmp/install-ioncube.sh \
    && /tmp/install-ioncube.sh \
    && rm -f /tmp/install-ioncube.sh

# 7. Copy file MiniHosting Installer ke dalam folder /opt
COPY minihosting /opt/minihosting

# 8. Copy dan beri izin eksekusi pada entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# 9. Tentukan entrypoint (script yang jalan pertama kali saat container menyala)
ENTRYPOINT ["/entrypoint.sh"]

# 10. Expose port default Apache
EXPOSE 80
