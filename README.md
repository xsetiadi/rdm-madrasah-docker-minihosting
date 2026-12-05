# RDM Madrasah Docker (Minihosting Auto-Installer)

[![Docker Pulls](https://img.shields.io/docker/pulls/xsetiadi/rdm-madrasah.svg)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)
[![Docker Image Size](https://img.shields.io/docker/image-size/xsetiadi/rdm-madrasah/latest)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)
[![Platform](https://img.shields.io/badge/platform-amd64%20%7C%20arm64-blue)](https://hub.docker.com/r/xsetiadi/rdm-madrasah)

Solusi *deploy* mandiri untuk **Rapor Digital Madrasah (RDM)**. 

Berbeda dengan image Docker resmi Kemenag yang terkadang belum diperbarui, repositori ini menggunakan pendekatan **Minihosting Installer**. Saat pertama kali dijalankan, Anda akan diarahkan ke halaman instalasi berbasis web yang akan **otomatis mengunduh source code RDM versi terbaru** langsung dari server Kemenag.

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

## 🛠️ Cara Build Sendiri (Untuk Kontributor)
Jika Anda ingin memodifikasi atau mem-build image ini dari awal:
```bash
docker build -t xsetiadi/rdm-madrasah:latest .
```

Untuk build multi-arsitektur (AMD64 & ARM64) dan langsung push ke Docker Hub:
```bash
docker buildx build --platform linux/amd64,linux/arm64 -t xsetiadi/rdm-madrasah:latest --push .
```

---

## ⚠️ Disclaimer

*Image* Docker ini dikelola secara **tidak resmi (unofficial)** oleh komunitas/developer independen. Tujuan dari proyek ini adalah untuk mempermudah proses *dockerization* dan deployment bagi para pengguna, khususnya di lingkungan madrasah.

**Hak cipta (copyright) sepenuhnya atas *source code* Aplikasi RDM adalah milik Kementerian Agama Republik Indonesia (Kemenag).** Repositori ini tidak berafiliasi dengan Kemenag dan tidak mengklaim kepemilikan atas aplikasi tersebut.

---
**Catatan Teknis:** Volume `rdm_data` digunakan untuk menyimpan file aplikasi yang diunduh dan file unggahan (uploads) pengguna. Jangan menghapus volume ini jika tidak ingin kehilangan data madrasah Anda.
