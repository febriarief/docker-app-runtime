# Aturan kerja AI

Berlaku untuk semua agen AI di repositori ini. Baca aturan ini di awal setiap tugas. Ikuti instruksi pengguna dan aturan direktori yang berlaku.

## Alur kerja

1. Mulai chat baru untuk setiap fitur independen. Pertahankan chat yang sama untuk tindak lanjut fitur tersebut. Jika perlu memindahkan pekerjaan ke chat baru, bawa tujuan, keputusan, file terkait, dan status verifikasi.
2. Baca bagian relevan dari [README.md](README.md). Gunakan dokumentasi untuk orientasi dan periksa kode atau workflow yang mengatur perilaku terkait.
3. Periksa status Git. Cari file atau simbol dengan `rg --files` atau `rg`, lalu baca bagian yang relevan. Telusuri titik masuk, dependensi, dan kontrak yang terdampak sebelum mengedit. Perluas pencarian jika bukti awal belum cukup.
4. Gunakan ulang mekanisme yang sudah ada dan perbaiki masalah di tempat yang mengatur perilakunya. Pertahankan kompatibilitas dan perubahan lokal pengguna. Batasi perubahan pada kebutuhan tugas.
5. Jalankan verifikasi terkecil yang membuktikan perubahan. Jika pemeriksaan terhalang, sebutkan pemeriksaan dan penyebabnya. Tinjau diff sebelum selesai.
6. Perbarui README jika cara build, konfigurasi, format tag, atau proses rilis berubah. Simpan informasi yang perlu dipakai di chat berikutnya dalam dokumentasi proyek.

## Caveman dan efisiensi konteks

- Gunakan Caveman tingkat `full` untuk chat secara default. Jika skill tersedia, ikuti instruksinya. Jika tidak, tetap jawab singkat dalam bahasa pengguna. Pertahankan istilah, nama file, perintah, angka, dan pesan error secara tepat. Utamakan kalimat lengkap untuk keamanan, tindakan yang sulit dibatalkan, dan urutan langkah yang rawan salah tafsir. Tulis kode, komentar, dokumentasi, dan pesan commit dengan gaya normal.
- Batasi output alat ke temuan, bagian diff, dan baris error yang diperlukan. Hindari memuat seluruh repositori, log panjang, atau file yang sudah dibaca jika isinya masih tersedia.
- Laporkan perubahan, verifikasi yang benar-benar dijalankan, dan hambatan yang masih ada. Hindari mengulang temuan yang sama.

## Pemakaian RTK

- Jika tersedia, awali setiap perintah CLI dengan `rtk`. Contoh: `rtk git status --short`, `rtk git diff`, `rtk read README.md`, dan `rtk docker build ...`. Terapkan prefiks pada tiap perintah CLI dalam pipeline atau rangkaian perintah.
- Gunakan `rtk proxy <perintah> [argumen]` jika output terfilter tidak cukup untuk diagnosis atau jika format output asli diperlukan. Contoh: `rtk proxy git status --porcelain=v1`.
- Cek ketersediaan dengan `rtk --version` jika diperlukan. Jika RTK tidak tersedia, lanjutkan dengan perintah langsung dan batasi output. Gunakan `rtk gain` atau `rtk gain --history` saat perlu mengecek penghematan token.

## Kontrak proyek dan verifikasi

- PHP Apache dan FPM memakai konteks build `php` dan berbagi `php/config/`. Node.js memakai konteks `node`. Untuk perubahan konfigurasi bersama, periksa kedua varian PHP.
- Git tag menentukan versi rilis. Untuk perubahan format tag atau rilis, periksa [resolver](scripts/resolve-release.sh) dan [workflow publikasi](.github/workflows/docker-publish.yml) bersama. Pertahankan dukungan `linux/amd64` dan `linux/arm64` kecuali tugas meminta perubahan.
- Untuk perubahan image, gunakan perintah build lokal di README untuk varian terdampak dan uji perilaku yang berubah di container. Untuk perubahan resolver, uji tag valid dan invalid serta cocokkan output yang dipakai workflow.
- Push tag rilis memicu publikasi ke Docker Hub. Lakukan publikasi hanya jika pengguna mengotorisasinya.
