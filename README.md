# Docker Runtime Images

Repository ini menyediakan image PHP (Apache dan FPM) serta Node.js untuk
`linux/amd64` dan `linux/arm64`.

## Struktur

- `php/apache/` dan `php/fpm/` berisi Dockerfile masing-masing varian.
- `php/config/` berisi konfigurasi PHP yang dipakai kedua varian.
- `node/runtime/` berisi Dockerfile Node.js dengan PM2 dan timezone Asia/Jakarta.
- `scripts/resolve-release.sh` memetakan Git tag ke versi, Dockerfile, dan image tujuan.

## Rilis

Push Git tag pada commit yang akan dirilis. Tag Git menjadi sumber versi.
GitHub Actions membangun kedua arsitektur dan menerbitkan image ke Docker Hub
dengan secret `DOCKERHUB_USERNAME` dan `DOCKERHUB_TOKEN`. Akun Docker Hub
harus punya akses push ke `kokbisajalan/php` dan `kokbisajalan/node`.

| Git tag | Image Docker Hub |
| --- | --- |
| `8.2.14-apache` | `kokbisajalan/php:8.2.14-apache` |
| `8.3.14-fpm` | `kokbisajalan/php:8.3.14-fpm` |
| `8.3.14-fpm-r1` | `kokbisajalan/php:8.3.14-fpm-r1` |
| `8.3-fpm` | `kokbisajalan/php:8.3-fpm` |
| `node-24.16.0` | `kokbisajalan/node:24.16.0` |
| `node-24.16.0-r1` | `kokbisajalan/node:24.16.0-r1` |

Pakai versi patch penuh untuk memilih base image persis. Tag PHP major.minor
seperti `8.3-fpm` tetap memilih patch yang ditunjuk tag upstream `8.3`.
Kedua runtime mendukung akhiran `-rN` untuk revisi image pada versi yang sama.
Versi harus tersedia pada base image resmi PHP atau Node.js varian Bookworm.

Contoh rilis PHP Apache:

```sh
git tag 8.2.14-apache
git push origin refs/tags/8.2.14-apache
```

## Build lokal

Jalankan dari root repository:

```sh
docker build -f php/apache/Dockerfile --build-arg PHP_VERSION=8.2.14 -t local/php:8.2.14-apache php
docker build -f php/fpm/Dockerfile --build-arg PHP_VERSION=8.3.14 -t local/php:8.3.14-fpm php
docker build -f node/runtime/Dockerfile --build-arg NODE_VERSION=24.16.0 -t local/node:24.16.0 node
```
