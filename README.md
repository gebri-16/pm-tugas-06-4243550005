# Tugas Rutin 6 - Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen)

**Nama:** Bicanro Gebriyan Panjaitan
**NIM:** 4243550005
**Mata kuliah:** Pemrograman Mobile
**Program studi:** Ilmu Komputer, FMIPA Universitas Negeri Medan
**GitHub:** https://github.com/gebri-16/pm-tugas-06-4243550005

## Cara menjalankan

```
flutter pub get
flutter run -d chrome
flutter test
```

## Tangkapan layar

| | Ponsel | Tablet |
|---|---|---|
| Daftar | ![Daftar ponsel](screenshots/Halaman-Daftar-Ponsel.png) | ![Daftar tablet](screenshots/Halaman-Daftar-Tablet.png) |
| Detail | ![Detail ponsel](screenshots/Halaman-Detail-Ponsel.png) | ![Detail tablet](screenshots/Halaman-Detail-Tablet.png) |

## Penjelasan

aplikasi ini adalah panduan wisata sumatera utara dengan tujuh destinasi, dari danau toba sampai istana maimun. tampilannya menyesuaikan lebar layar, dan tiap destinasi punya alamat sendiri, misalnya `/destinasi/3`.

saya memakai `MediaQuery.sizeOf` hanya di `KerangkaNavigasi`, karena yang diputuskan di sana adalah bentuk navigasi seluruh aplikasi: `NavigationBar` di bawah 840 dp dan `NavigationRail` mulai 840 dp. `HalamanDaftar` dan `HalamanDetail` memakai `LayoutBuilder`, karena keduanya perlu tahu lebar ruang yang benar-benar tersisa untuk dirinya. saat rail muncul, ruang halaman berkurang sekitar 80 dp, jadi lebar layar saja bisa menyesatkan. grid berpindah dari 2 ke 3 kolom di 600 dp dan ke 4 kolom di 900 dp, sedangkan detail berpindah dari susunan atas-bawah ke berdampingan di 700 dp. label kategori di atas gambar memakai `Stack`.

supaya tidak overflow, tinggi kartu saya tetapkan lewat `mainAxisExtent`, teks panjang dipotong dengan `ellipsis`, dan baris lokasi memakai `Expanded`. id yang salah di url ditangani halaman tidak ditemukan.

## Pernyataan penggunaan AI

claude (ai buatan anthropic) membantu saya merancang aplikasi wisata ini: menentukan batas lebar untuk grid dan navigasi, menyusun rute `go_router` dengan path parameter, dan menjelaskan kapan memakai `LayoutBuilder` dibanding `MediaQuery`. data destinasi dan harga tiketnya hanya contoh, bukan data resmi. setelah itu saya menjalankan aplikasinya di chrome, mengubah ukuran jendela dari ukuran ponsel sampai layar lebar, mencoba alamat `/destinasi/99` yang tidak ada, dan menjalankan `flutter test`. saya juga membaca ulang kodenya supaya paham kenapa tiap batas lebar dipilih.


