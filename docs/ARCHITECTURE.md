# Arsitektur dan alur sistem

Repositori ini membangun tiga image runtime independen. Proyek pengguna mengambil image yang sesuai dari Docker Hub dan menyediakan kode aplikasi serta konfigurasi deployment. Lihat [gambaran proyek](PROJECT_CONTEXT.md) untuk stack tiap varian.

## Komponen dan dependensi

| Komponen | Tanggung jawab |
| --- | --- |
| [Dockerfile PHP Apache](../php/apache/Dockerfile) | Membangun image yang melayani HTTP melalui Apache dan menjalankan PHP di dalam container yang sama. |
| [Dockerfile PHP-FPM](../php/fpm/Dockerfile) | Membangun image yang menjalankan `php-fpm` pada port `9000`. Dalam deployment web, server HTTP meneruskan permintaan PHP melalui FastCGI. |
| [Konfigurasi PHP bersama](../php/config/php.ini) | Disalin oleh kedua Dockerfile PHP ke `/usr/local/etc/php/conf.d/90-defaults.ini`. Perubahan konfigurasi ini berlaku untuk kedua varian saat image dibangun ulang. |
| [Dockerfile Node.js](../node/runtime/Dockerfile) | Menyediakan Node.js dan `pm2-runtime`. Proyek pengguna menentukan perintah startup aplikasi. |
| [Resolver tag](../scripts/resolve-release.sh) | Memvalidasi tag dan menghasilkan empat nilai build yang dibaca workflow. |
| [Workflow publikasi](../.github/workflows/docker-publish.yml) | Mengatur build multiplatform dan mengirim image ke Docker Hub. |

## Alur build dan publikasi

```mermaid
flowchart LR
    Tag["Push Git tag"] --> CI["GitHub Actions"]
    CI --> Resolver["Resolver tag"]
    Resolver -->|Tag valid| Build["Docker Buildx dan QEMU"]
    Resolver -->|Tag invalid| Fail["Job gagal"]
    Build --> Hub["Docker Hub<br/>linux/amd64 dan linux/arm64"]
    Hub --> App["Deployment aplikasi"]
```

1. Push tag yang cocok dengan filter workflow memulai job publikasi. Workflow melakukan checkout commit yang ditunjuk tag dan meneruskan nama tag ke resolver.
2. Resolver menulis `context`, `dockerfile`, `build_arg`, dan `image` ke `GITHUB_OUTPUT`. Tag PHP memilih varian Apache atau FPM dan konteks `php`. Tag Node.js memilih konteks `node` dan prefiks `node-` dilepas dari tag image. Akhiran revisi `-rN` tetap ada pada tag image dan dikeluarkan dari versi base image.
3. Workflow menyiapkan QEMU dan Buildx, lalu login ke Docker Hub memakai GitHub Actions secrets. Buildx memakai hasil resolver untuk membangun `linux/amd64` dan `linux/arm64`, menambahkan label `org.opencontainers.image.revision` berisi SHA commit, lalu menerbitkan image dengan tag yang ditentukan.

Untuk build lokal, pilih Dockerfile, konteks, dan argumen versi secara langsung. Kedua Dockerfile PHP memakai konteks `php` agar `COPY config/php.ini` dapat mengakses konfigurasi bersama. Dockerfile Node.js memakai konteks `node`. Contoh perintah tersedia di [README](../README.md#build-lokal).
