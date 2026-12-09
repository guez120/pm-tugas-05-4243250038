# Tugas Rutin 5 - Pemrograman Mobile

## Identitas Mahasiswa
Nama: Guez Rade Nainggolan
NIM: 4243250038
Kelas: PSIK 2024 D
Mata Kuliah: Pemrograman Mobile

## Deskripsi Program
Program Menu UMKM Kuliner dibuat menggunakan Flutter. Program ini menampilkan profil UMKM Warung Guez Medan, kartu kontak, daftar menu favorit, dan tombol favorit yang interaktif. Aplikasi mendukung mode terang dan mode gelap dengan tema yang diambil dari seed color.

## Diagram Widget Tree

- MenuUmkmApp (MaterialApp)
    - HalamanMenu (Scaffold)
        - AppBar
        - ListView
            - Image (Header)
            - Text (Nama UMKM)
            - Row Tombol (FilledButton, OutlinedButton, TextButton)
            - Card Kontak
                - ListTile Lokasi
                - ListTile Telepon
                - ListTile Jam Buka
            - KartuMenu x4 (Stateless)
                - ListTile
                    - CircleAvatar + Icon
                    - Text Nama + Harga + Chip Kategori
                    - TombolFavorit (Stateful)
                        - IconButton + SnackBar
        - FloatingActionButton

## Fitur Program
- Menampilkan header UMKM dengan gambar, nama, dan deskripsi.
- Menampilkan kartu kontak dengan 3 ListTile: lokasi, telepon, dan jam buka.
- Menampilkan 4 KartuMenu: Nasi Goreng Medan, Mie Aceh Guez, Soto Medan, Es Teh Manis.
- Setiap menu menampilkan nama, harga, kategori Chip, dan tombol favorit.
- Tombol favorit berubah ikon dan menampilkan SnackBar saat ditekan.
- Mendukung mode terang dan mode gelap dari seed color.
- Menggunakan 4 jenis tombol Material 3: FilledButton, OutlinedButton, TextButton, FloatingActionButton, dan IconButton.

## Screenshot Pengujian

### 1. Mode Terang
Aplikasi menampilkan header gambar, nama Warung Guez, tombol Pesan / Lihat Menu / Bagikan, kartu kontak, dan 4 menu dengan harga dan kategori. Warna diambil dari tema terang hasil `ColorScheme.fromSeed`.

![Mode Terang](screenshots/terang.png)

### 2. Mode Gelap
Aplikasi menampilkan layout yang sama dengan warna latar dan kartu yang menyesuaikan tema gelap. Ini membuktikan darkTheme bekerja tanpa menulis warna langsung di widget.

![Mode Gelap](screenshots/gelap.png)

## Penjelasan Konsep Flutter (Tiga Pohon, Stateless, Stateful)

Flutter bekerja dengan tiga pohon yang saling berkaitan. Pertama, Widget Tree adalah cetak biru yang kita tulis di kode, seperti MaterialApp, Scaffold, ListView, dan KartuMenu. Kedua, Element Tree adalah wujud nyata dari widget yang disimpan Flutter agar bisa dihubungkan dengan state dan posisinya di layar, sehingga saat widget dibangun ulang, Flutter tahu elemen mana yang sama. Ketiga, RenderObject Tree adalah bagian yang benar-benar menggambar ke layar, mengatur ukuran, posisi, dan tampilan piksel. Saat data berubah, Flutter membandingkan Widget Tree lama dan baru, lalu hanya memperbarui Element dan RenderObject yang perlu berubah, sehingga aplikasi tetap cepat.

StatelessWidget digunakan untuk tampilan yang tidak berubah, contohnya MenuUmkmApp, HalamanMenu, dan KartuMenu yang hanya menampilkan data nama, harga, dan kategori yang diterima lewat parameter. StatefulWidget digunakan saat ada data yang bisa berubah karena interaksi pengguna, contohnya TombolFavorit. Status favorit disimpan di State berupa boolean, dan saat tombol ditekan, setState dipanggil agar Flutter membangun ulang tombol tersebut dari ikon border menjadi ikon terisi, lalu menampilkan SnackBar sebagai umpan balik.

## Analisis Program
Program diperiksa menggunakan perintah `flutter analyze` dan `flutter test`. Hasil `flutter analyze` tidak menunjukkan error, hanya 4 info peringatan deprecation dari Flutter versi baru tentang `package:flutter/material.dart`. Hasil `flutter test` menunjukkan `All tests passed!` untuk test widget tombol favorit. Pengujian manual dilakukan dengan menjalankan aplikasi di Chrome pada mode terang dan mode gelap untuk memastikan tema dan layout tampil dengan benar.

## Struktur Folder
lib/main.dart: MaterialApp, tema terang/gelap, dan HalamanMenu.
lib/widgets/kartu_menu.dart: Widget Stateless KartuMenu.
lib/widgets/tombol_favorit.dart: Widget Stateful TombolFavorit.
test/widget_test.dart: Test widget tombol favorit.
screenshots/: Folder bukti hasil pengujian program.
README.md: Dokumentasi proyek.
pubspec.yaml: Konfigurasi proyek Flutter.

## Penggunaan AI
Kode ini dibuat dengan bantuan AI untuk penyusunan struktur awal, kemudian diperiksa, diuji, dan disesuaikan sendiri.