# RDM Madrasah Docker (Minihosting Auto-Installer)

[![Docker Pulls](https://img.shields.io/docker/pulls/xsetiadi/rdm-madrasah.svg)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)
[![Docker Image Size](https://img.shields.io/docker/image-size/xsetiadi/rdm-madrasah/latest)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)
[![Platform](https://img.shields.io/badge/platform-amd64%20%7C%20arm64-blue)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)

## 📖 Latar Belakang (The "Chicken and Egg" Paradox)

Proyek ini lahir dari pengalaman frustrasi saat mencoba melakukan *deploy* menggunakan image Docker resmi dari Kemenag. Terdapat sebuah "paradoks" teknis yang dialami oleh banyak pengguna di lapangan:

1. Image Docker resmi yang beredar di Docker Hub seringkali sudah tertinggal (outdated).
2. Saat aplikasi dijalankan, RDM mendeteksi versi lama dan **memaksa pengguna untuk melakukan update** melalui web interface.
3. Untuk melakukan update, pengguna harus login sebagai **Proktor**.
4. **Masalahnya:** Pengguna tidak bisa login karena build versi lama seringkali menolak akses atau *crash* (misalnya karena ketidakcocokan versi PHP dan ionCube).
5. Jika mencoba melakukan update otomatis secara online, proses tersebut seringkali digagalkan oleh **WAF (Web Application Firewall)** Kemenag atau masalah resolusi DNS, sehingga muncul pesan *"Update Gagal"*.

**Solusinya:**
Daripada menggunakan image *pre-built* yang sulit di-update secara manual, repositori ini menggunakan pendekatan **MiniHosting Installer**. Image Docker ini sengaja dibuat "kosong" (hanya berisi PHP, Apache, dan ionCube). Saat pertama kali dijalankan, pengguna akan disuguhi halaman instalasi murni yang langsung mengunduh source code RDM paling baru langsung dari server Kemenag, tanpa terhalang WAF atau masalah sesi login.

---

## ✨ Fitur
- **Selalu Up-to-Date:** Selalu mengunduh source code versi terbaru saat instalasi pertama.
- **Multi-Arsitektur:** Berjalan mulus di `linux/amd64` (Intel/AMD) dan `linux/arm64` (Raspberry Pi, Orange Pi 5, dsb).
- **IonCube Loader Otomatis:** Mendeteksi arsitektur dan memasang ekstensi ionCube secara otomatis saat *build*.
- **Database Andal:** Menggunakan MariaDB 10.11 dengan pengaturan charset `utf8mb4`.

---

## 🚀 Cara Menjalankan

### 1. Persiapan
Pastikan Anda sudah menginstal Docker dan Docker Compose di server/PC Anda.

### 2. Clone Repositori
```bash
git clone https://github.com/xsetiadi/rdm-madrasah-docker-minihosting.git
cd rdm-madrasah-docker-minihosting
```

### 3. Konfigurasi Environment
Salin file contoh dan sesuaikan kredensial database serta zona waktu Anda:
```bash
cp .env.example .env
nano .env
```
*(Ubah password bawaan menjadi password yang aman).*

### 4. Jalankan Container
```bash
docker compose up -d
```

### 5. Instalasi RDM via Web
1. Buka browser dan akses `http://IP-SERVER-ANDA:1204`.
2. Halaman **Instalasi RDM v4** akan muncul.
3. Isi konfigurasi database sebagai berikut:
   - **Host database:** `db`
   - **User database:** (sesuai yang ada di file `.env`, misal: `rdm_user`)
   - **Password database:** (sesuai yang ada di file `.env`)
   - **Nama database:** (sesuai yang ada di file `.env`, misal: `rdm_db`)
4. Klik **Install RDM v4** dan tunggu proses unduh serta ekstraksi selesai.
5. Setelah selesai, Anda akan diarahkan ke halaman login RDM.

---

### 🛠️ Cara Build Sendiri (Untuk Kontributor)
Jika Anda ingin memodifikasi atau mem-build image ini dari awal:
```bash
docker build -t usernameanda/rdm-madrasah:latest .
```

Untuk build multi-arsitektur (AMD64 & ARM64) dan langsung push ke Docker Hub Anda sendiri (pastikan Anda sudah docker login):
```bash
docker buildx build --platform linux/amd64,linux/arm64 -t usernameanda/rdm-madrasah:latest --push .
```

---
## ⚖️ Lisensi

Kode infrastruktur dalam repositori ini (termasuk `Dockerfile`, `docker-compose.yml`, `entrypoint.sh`, dan dokumentasi) dilisensikan di bawah **MIT License**. 

**PENTING:** Lisensi MIT ini **tidak berlaku** untuk Aplikasi RDM, file `minihosting`, atau source code apa pun yang diunduh dari server Kemenag. Aplikasi RDM dan instalernya adalah hak cipta milik Kementerian Agama Republik Indonesia.

---
## ⚠️ Disclaimer

*Image* Docker ini dikelola secara **tidak resmi (unofficial)** oleh komunitas/developer independen. Tujuan dari proyek ini adalah untuk mempermudah proses *dockerization* dan deployment bagi para pengguna, khususnya di lingkungan madrasah.

**Hak cipta (copyright) sepenuhnya atas *source code* Aplikasi RDM adalah milik Kementerian Agama Republik Indonesia (Kemenag).** Repositori ini tidak berafiliasi dengan Kemenag dan tidak mengklaim kepemilikan atas aplikasi tersebut.

---
**Catatan Teknis:** Volume `rdm_data` digunakan untuk menyimpan file aplikasi yang diunduh dan file unggahan (uploads) pengguna. Jangan menghapus volume ini jika tidak ingin kehilangan data madrasah Anda.
