# Standar penulisan kode

Ikuti format file yang disentuh. Gunakan nama yang menjelaskan peran nilai, kelompokkan pengaturan yang berkaitan, dan gunakan komentar untuk menjelaskan alasan atau batasan yang belum terlihat dari kode.

## Dockerfile

- Tulis instruksi Docker dengan huruf kapital (`FROM`, `ARG`, `RUN`, `COPY`). Gunakan `UPPER_SNAKE_CASE` untuk `ARG` dan `ENV`, seperti `PHP_VERSION` dan `PM2_VERSION`.
- Pecah `RUN` yang panjang dengan `\` dan indentasi empat spasi. Rangkai langkah yang bergantung pada keberhasilan langkah sebelumnya dengan `&&`. Tulis satu paket atau ekstensi per baris jika daftarnya panjang.
- Satukan `apt-get update`, instalasi dengan `--no-install-recommends`, dan pembersihan `/var/lib/apt/lists/*` dalam satu `RUN`.
- Gunakan bentuk exec untuk proses default yang didefinisikan oleh Dockerfile, misalnya `CMD ["php-fpm"]`. Deklarasikan `ARG` versi base image sebelum `FROM` jika dipakai di `FROM`.

## Bash

- Gunakan `#!/usr/bin/env bash`, `set -euo pipefail` untuk skrip mandiri, dan empat spasi per tingkat indentasi. Simpan file `.sh` dengan akhir baris LF sesuai [.gitattributes](../.gitattributes).
- Gunakan `snake_case` untuk variabel lokal. Kutip ekspansi variabel yang dipakai sebagai argumen dan validasi input sebelum menggunakannya.
- Pada [resolver rilis](../scripts/resolve-release.sh), tulis keluaran mesin sebagai satu pasangan `key=value` per baris ke stdout. Tulis pesan kesalahan ke stderr dan keluar dengan status nonnol. Pertahankan nama output yang dirujuk workflow.

## YAML GitHub Actions

- Gunakan dua spasi per tingkat indentasi. Beri setiap langkah CI nama yang menjelaskan tindakannya dan gunakan `id` yang stabil jika output langkah dipakai langkah lain.
- Masukkan nilai dinamis yang akan dibaca shell melalui `env`, lalu kutip variabelnya di perintah. Ambil kredensial melalui GitHub Actions secrets dan batasi izin workflow sesuai kebutuhan.

## Konfigurasi PHP

- Gunakan satu direktif per baris dengan format `nama = nilai`. Kelompokkan direktif terkait dengan baris kosong dan gunakan awalan `;` untuk komentar INI.
- Letakkan nilai default yang berlaku untuk Apache dan FPM di [php/config/php.ini](../php/config/php.ini). Simpan pengaturan khusus varian di direktori varian terkait.
