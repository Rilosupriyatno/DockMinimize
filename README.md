<div align="center">

# DockMinimize

**Klik ikon app di Dock untuk meminimize semua jendelanya, seperti di Windows.**

<a href="https://github.com/Rilosupriyatno/DockMinimize/releases/latest"><img alt="Rilis terbaru" src="https://img.shields.io/github/v/release/Rilosupriyatno/DockMinimize?style=for-the-badge"></a>
<a href="LICENSE"><img alt="Lisensi MIT" src="https://img.shields.io/badge/lisensi-MIT-blue?style=for-the-badge"></a>
<img alt="macOS 11 atau lebih baru" src="https://img.shields.io/badge/macOS-11%2B-lightgrey?style=for-the-badge">
<img alt="Universal: Apple Silicon dan Intel" src="https://img.shields.io/badge/arsitektur-universal-success?style=for-the-badge">

**[Fitur](#fitur)** · **[Cara kerja](#cara-kerja)** · **[Unduh](#unduh)** · **[Build dari sumber](#build-dari-sumber)** · **[Izin Accessibility](#izin-accessibility)** · **[Kontribusi](#kontribusi)**

</div>

DockMinimize adalah utilitas kecil untuk macOS. Saat Anda mengklik ikon app yang sedang aktif di Dock, semua jendela standarnya yang terlihat akan di-minimize. Klik berikutnya mengembalikan Dock ke perilaku bawaan.

<p align="center">
  <img src="docs/cara-kerja.svg" alt="Diagram cara kerja: klik ikon app aktif di Dock, semua jendelanya di-minimize, lalu Dock tidak me-restore" width="800">
</p>

## Fitur

- Minimize semua jendela standar app aktif dengan satu klik pada ikonnya di Dock.
- App yang tidak sedang aktif tetap berperilaku seperti biasa: klik untuk membukanya.
- Klik dengan tombol modifier (Command, Option, Control, Shift) diteruskan ke sistem tanpa diubah.
- Berjalan di latar belakang tanpa ikon di Dock.
- Meminta izin Accessibility saat pertama dijalankan.
- Tanpa dependensi eksternal, ditulis dalam Swift dengan AppKit dan Accessibility API.

## Cara kerja

1. DockMinimize memasang *event tap* pada tombol kiri mouse (`CGEventTap`).
2. Saat tombol ditekan, aplikasi memeriksa lewat Accessibility API apakah klik terjadi pada ikon app di Dock.
3. Jika ikon itu milik app yang sedang berada di depan, semua jendela standar yang belum di-minimize diset ke minimized.
4. Klik tersebut ditelan, sehingga Dock tidak me-restore jendela yang baru saja di-minimize.

Tidak ada data yang dikumpulkan atau dikirim ke luar perangkat.

## Unduh

Unduh versi terbaru dari halaman **[Releases](https://github.com/Rilosupriyatno/DockMinimize/releases/latest)**:

1. Unduh `DockMinimize-<versi>-universal.zip`.
2. Ekstrak, lalu pindahkan `DockMinimize.app` ke folder **Applications**.
3. Buka aplikasi. Karena belum dinotarisasi oleh Apple, macOS mungkin meminta konfirmasi: klik kanan `DockMinimize.app` → **Buka** → **Buka**.
4. Beri izin Accessibility seperti dijelaskan di [Izin Accessibility](#izin-accessibility).

Build universal berjalan di Mac Apple Silicon maupun Intel dengan macOS 11 atau lebih baru.

## Build dari sumber

Dibutuhkan Xcode Command Line Tools (`xcode-select --install`).

```sh
git clone https://github.com/Rilosupriyatno/DockMinimize.git
cd DockMinimize
./build.sh                 # menghasilkan ~/Applications/DockMinimize.app
```

Untuk menentukan lokasi output:

```sh
./build.sh dist/DockMinimize.app
```

`build.sh` mengompilasi `main.swift` untuk arm64 dan x86_64, menggabungkannya dengan `lipo`, lalu menandatangani bundle secara ad-hoc.

## Izin Accessibility

DockMinimize membutuhkan izin **Accessibility** untuk membaca ikon Dock dan mengubah jendela app lain.

1. Buka **Pengaturan Sistem → Privasi & Keamanan → Accessibility**.
2. Aktifkan **DockMinimize**.
3. Jika aplikasi sudah berjalan sebelum izin diberikan, ia akan membuka ulang dirinya sendiri.

Catatan untuk build dari sumber: karena penandatanganan ad-hoc, macOS dapat mencabut izin setiap kali aplikasi dibangun ulang. Jika itu terjadi, hapus entri lama di daftar Accessibility, lalu berikan izin lagi.

## Batasan

- Hanya jendela standar yang di-minimize. Panel, popup, dan dialog mengambang tidak disentuh.
- Aplikasi tidak mengembalikan jendela yang sudah di-minimize. Klik ikon app seperti biasa untuk memunculkannya kembali.
- Build belum dinotarisasi, sehingga perlu konfirmasi saat pertama dibuka.

## Struktur proyek

| Berkas | Fungsi |
| --- | --- |
| `main.swift` | Event tap, deteksi ikon Dock, dan minimize jendela. |
| `icon.swift` | Generator ikon aplikasi (PNG 1024×1024). |
| `AppIcon.icns` | Ikon aplikasi yang disalin ke bundle saat build. |
| `build.sh` | Membuat bundle `.app` universal, menyalin ikon, menulis `Info.plist`, dan menandatangani. |
| `docs/cara-kerja.svg` | Ilustrasi cara kerja untuk README. |

## Kontribusi

Kontribusi diterima. Langkahnya:

1. Fork repositori ini.
2. Buat branch fitur: `git checkout -b fitur-baru`.
3. Commit perubahan: `git commit -m "Tambah fitur baru"`.
4. Push branch: `git push origin fitur-baru`.
5. Buka pull request.

## Lisensi

Proyek ini dilisensikan di bawah [MIT License](LICENSE). Anda bebas menggunakan, menyalin, mengubah, dan mendistribusikan kode ini, termasuk untuk keperluan komersial, selama teks lisensi dan pemberitahuan hak cipta disertakan.

© 2026 Rilosupriyatno.

<div align="center">

<a href="https://star-history.com/#Rilosupriyatno/DockMinimize&Date"><img alt="Riwayat bintang" src="https://api.star-history.com/svg?repos=Rilosupriyatno/DockMinimize&type=Date" width="600"></a>

**Kontributor**

<a href="https://github.com/Rilosupriyatno/DockMinimize/graphs/contributors"><img alt="Kontributor" src="https://contrib.rocks/image?repo=Rilosupriyatno/DockMinimize"></a>

</div>
