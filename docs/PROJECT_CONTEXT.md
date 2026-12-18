# Gambaran umum proyek

Repositori ini menyediakan image Docker yang dapat dipakai ulang untuk menjalankan aplikasi PHP dan Node.js. Ketiga varian memakai base image resmi berbasis Debian Bookworm. Rilis mendukung `linux/amd64` dan `linux/arm64`.

## Runtime dan teknologi

| Varian | Teknologi | Definisi |
| --- | --- | --- |
| PHP Apache | PHP dengan Apache. Modul `rewrite` dan `headers` diaktifkan. | [Dockerfile Apache](../php/apache/Dockerfile) |
| PHP FPM | PHP-FPM untuk menerima permintaan FastCGI pada port `9000`. | [Dockerfile FPM](../php/fpm/Dockerfile) |
| Node.js | Node.js dan npm, dengan PM2 untuk manajemen proses dan zona waktu `Asia/Jakarta`. | [Dockerfile Node.js](../node/runtime/Dockerfile) |

Kedua varian PHP menyertakan Composer 2 dan ekstensi untuk MySQL, PostgreSQL, Redis, pemrosesan gambar (GD), serta OPcache. Keduanya memakai [konfigurasi PHP bersama](../php/config/php.ini) untuk batas memori, unggahan, dan pengaturan OPcache. Konteks build keduanya adalah `php`. Image Node.js memakai konteks build `node`.

## Build dan distribusi

Git tag menentukan versi rilis. [Resolver Bash](../scripts/resolve-release.sh) membaca tag untuk memilih konteks build, Dockerfile, argumen versi (`PHP_VERSION` atau `NODE_VERSION`), dan tag image tujuan. [Workflow GitHub Actions](../.github/workflows/docker-publish.yml) menggunakan Docker Buildx dan QEMU untuk membangun kedua arsitektur, lalu menerbitkan image ke `kokbisajalan/php` atau `kokbisajalan/node` di Docker Hub.

Lihat [README](../README.md) untuk perintah build lokal dan contoh tag rilis.
