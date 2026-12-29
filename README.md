<div align="center">

# DockMinimize

**Klik ikon app di Dock untuk meminimize semua jendelanya, seperti di Windows.**

<a href="https://github.com/Rilosupriyatno/DockMinimize/commits"><img alt="Commit terakhir" src="https://img.shields.io/github/last-commit/Rilosupriyatno/DockMinimize?style=for-the-badge"></a>
<a href="LICENSE"><img alt="Lisensi MIT" src="https://img.shields.io/badge/lisensi-MIT-blue?style=for-the-badge"></a>

**[Fitur](#fitur)** · **[Cara Kerja](#cara-kerja)** · **[Instalasi](#instalasi)** · **[Penggunaan](#penggunaan)** · **[Kontribusi](#kontribusi)**

</div>

---

## Ringkasan

DockMinimize adalah utilitas kecil untuk macOS yang mengubah perilaku klik pada ikon Dock. Jika Anda mengklik ikon app yang sedang aktif di depan, semua jendela standarnya yang terlihat akan di-minimize. Klik berikutnya mengembalikan Dock ke perilaku bawaan.

Aplikasi berjalan sebagai agen latar belakang tanpa ikon di Dock (`LSUIElement`).

<p align="center">
  <img src="docs/cara-kerja.svg" alt="Diagram cara kerja: klik ikon app aktif di Dock, semua jendelanya di-minimize, lalu Dock tidak me-restore" width="800">
</p>

## Fitur

- Minimize semua jendela app aktif dengan satu klik pada ikon Dock.
- Tidak mengubah perilaku Dock untuk app yang tidak sedang aktif.
- Klik dengan tombol modifier (Command, Option, Control, Shift) tetap diteruskan ke sistem seperti biasa.
- Berjalan tanpa jendela dan tanpa ikon di Dock.
- Meminta izin Accessibility secara otomatis saat pertama dijalankan.

## Cara Kerja

1. DockMinimize memasang *event tap* pada tombol kiri mouse (`CGEventTap`).
2. Saat tombol ditekan, aplikasi memeriksa menggunakan Accessibility API apakah klik terjadi di ikon app pada Dock.
3. Jika ikon tersebut adalah app yang sedang berada di depan, semua jendela standar yang belum di-minimize diset ke minimized melalui `AXUIElement`.
4. Event tekan dan lepas pada klik itu ditelan, sehingga Dock tidak me-restore jendela yang baru saja di-minimize.

## Persyaratan

- macOS
- Xcode Command Line Tools (menyediakan `swiftc`). Pasang dengan:

  ```sh
  xcode-select --install
  ```

- Izin **Accessibility** untuk DockMinimize (diminta saat pertama dijalankan).

## Instalasi

### Unduh

Unduh versi terbaru dari halaman **[Releases](https://github.com/Rilosupriyatno/DockMinimize/releases/latest)**:

1. Unduh `DockMinimize-<versi>-arm64.zip`.
2. Ekstrak, lalu pindahkan `DockMinimize.app` ke folder **Applications**.
3. Buka aplikasinya. Karena belum dinotarisasi Apple, klik kanan → **Buka** → **Buka** pada dialog pertama.
4. Beri izin Accessibility seperti dijelaskan di [Penggunaan](#penggunaan).

> Rilis saat ini hanya untuk Mac Apple Silicon (arm64).

### Bangun dari sumber

Repositori ini berisi kode sumber. Bangun aplikasi dengan `build.sh`:

```sh
git clone https://github.com/Rilosupriyatno/DockMinimize.git
cd DockMinimize
./build.sh
```

Script akan menghasilkan `~/Applications/DockMinimize.app` dengan ikon, `Info.plist`, dan tanda tangan ad-hoc.

Setelah build, jalankan aplikasi:

```sh
open ~/Applications/DockMinimize.app
```

## Penggunaan

1. Jalankan `DockMinimize.app`.
2. Jika diminta, buka **Pengaturan Sistem → Privasi & Keamanan → Accessibility** dan aktifkan DockMinimize.
3. Buka beberapa jendela dari satu app, lalu klik ikon app tersebut di Dock saat app itu sedang aktif. Semua jendelanya akan di-minimize.

> Jika izin baru diberikan, aplikasi akan membuka ulang dirinya sendiri secara otomatis.

### Menghentikan dan menghapus

- Hentikan: keluar dari proses `DockMinimize` melalui Activity Monitor.
- Hapus: hentikan aplikasi, lalu jalankan:

  ```sh
  rm -rf ~/Applications/DockMinimize.app
  ```

  Hapus juga entri DockMinimize di Pengaturan Sistem → Privasi & Keamanan → Accessibility.

## Struktur Proyek

| Berkas | Fungsi |
| --- | --- |
| `main.swift` | Logika utama: event tap, deteksi ikon Dock, dan minimize jendela. |
| `icon.swift` | Generator ikon (PNG 1024×1024) untuk aplikasi. |
| `AppIcon.icns` | Ikon aplikasi yang disalin ke bundle saat build. |
| `build.sh` | Menyusun bundle `.app`, menyalin ikon, menulis `Info.plist`, dan melakukan codesign. |

## Kontribusi

Kontribusi sangat diterima:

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
