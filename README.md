# To-Do Mini App

## Deskripsi
Aplikasi ini adalah aplikasi to-do list sederhana dengan 2 halaman:
- HomeScreen: untuk menambah, menandai selesai, dan menghapus tugas.
- HistoryScreen: untuk melihat daftar tugas yang sudah selesai.

Aplikasi dibuat dengan Flutter dan menggunakan state management Provider supaya data tugas bisa diakses di lebih dari satu halaman.

## Widget Tree (Singkat)
MaterialApp
ChangeNotifierProvider (TodoProvider)
 HomeScreen
AppBar
TextField + IconButton (input tugas)
ListView (daftar tugas / teks "Belum ada tugas")
HistoryScreen
AppBar
ListView (daftar tugas selesai / teks "Belum ada tugas selesai")

## Pendekatan State
- State disimpan di TodoProvider (class dengan ChangeNotifier).
- Provider dipilih karena:
  - Mudah dipakai untuk pemula.
  - Bisa berbagi data antar halaman (HomeScreen ↔ HistoryScreen).
  - Lebih rapi dibanding setState di banyak tempat.

## Alasan Sederhana
Saya pilih Provider karena gampang dipakai.
Dengan Provider, data tugas bisa dipakai di dua halaman (Home dan History) tanpa harus kirim-kirim manual.  
Kalau cuma pakai setState, biasanya cuma jalan di 1 halaman saja. Jadi lebih enak pakai Provider biar data tetap sama di semua halaman.

