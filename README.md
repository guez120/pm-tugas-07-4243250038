# Tugas Rutin 7 - Pemrograman Mobile

## Identitas Mahasiswa
Nama: Guez Rade Nainggolan
NIM: 4243250038
Kelas: PSIK 2024 D
Mata Kuliah: Pemrograman Mobile

## Deskripsi Program
Program Planner Tugas Kuliah mencatat tugas kuliah dengan tiga halaman yang berbagi state: daftar tugas, form tambah tugas, dan statistik. Aplikasi menggunakan Provider untuk state bersama, setState untuk state lokal, dan go_router untuk navigasi.

## Fitur Program
- Menampilkan daftar tugas dengan judul, mata kuliah, dan tenggat.
- FilterChip Semua / Aktif / Selesai untuk menyaring daftar.
- Checkbox untuk menandai tugas selesai atau aktif kembali.
- Tombol hapus untuk menghapus tugas.
- Form tambah tugas dengan judul, mata kuliah, dan pilih tanggal tenggat.
- Halaman statistik menampilkan total, selesai, aktif, dan persentase selesai.
- Badge jumlah tugas aktif di navigasi Daftar.
- Navigasi go_router: / daftar, /tambah form, /statistik statistik.

## Screenshot Pengujian

### 1. Halaman Daftar
Daftar tugas dengan FilterChip dan Checkbox. Tugas yang selesai tampil tercoret.

![Daftar](screenshots/daftar.png)

### 2. Halaman Form
Form tambah tugas dengan TextField judul dan mata kuliah serta pilih tanggal tenggat.

![Form](screenshots/form.png)

### 3. Halaman Statistik
Statistik total, selesai, aktif, dan persentase yang otomatis berubah saat tugas ditambah atau ditandai selesai.

![Statistik](screenshots/statistik.png)

## Diagram Letak State
PlannerApp
└── ChangeNotifierProvider (TugasModel) - STATE BERSAMA
    ├── HalamanDaftar
    │   ├── _filter (FilterTugas) - STATE LOKAL, setState
    │   └── watch TugasModel (daftar, total)
    ├── HalamanForm
    │   ├── _judulController - STATE LOKAL, initState/dispose
    │   ├── _matkulController - STATE LOKAL, initState/dispose
    │   ├── _tenggat (DateTime) - STATE LOKAL, setState
    │   └── read TugasModel (tambah)
    ├── HalamanStatistik
    │   └── watch TugasModel (total, selesai, persen)
    └── KerangkaUtama
        └── select TugasModel.jumlahAktif - BADGE, rebuild hanya jika berubah
        
Alasan penempatan:
- Filter hanya dipakai di HalamanDaftar, jadi state lokal dengan setState sudah cukup dan tidak perlu diketahui halaman lain.
- Controller dan tenggat hanya dipakai di HalamanForm, jadi state lokal agar tidak mencemari state bersama.
- Daftar tugas dipakai oleh daftar, form, statistik, dan badge navigasi, jadi harus state bersama di atas pohon widget dengan Provider agar semua halaman selalu sinkron.

## Penjelasan Lifecycle dan Pilihan Provider

StatefulWidget memiliki lifecycle yang penting untuk mengelola sumber daya. Saat widget pertama kali dibuat, createState dipanggil untuk membuat objek State. Setelah itu initState dipanggil sekali untuk inisialisasi awal. Pada aplikasi ini, initState dipakai untuk membuat TextEditingController untuk judul dan mata kuliah. Controller harus dibuat di initState, bukan di build, agar tidak dibuat ulang setiap kali widget dibangun ulang dan isi ketikan tidak hilang. Saat pengguna mengetik, controller menyimpan teks dan widget tidak perlu dibangun ulang terus menerus.

Saat halaman ditutup permanen, dispose dipanggil sekali untuk membersihkan sumber daya. Pada aplikasi ini, dispose dipakai untuk membuang kedua TextEditingController. Jika dispose tidak dipanggil, controller tetap hidup di memori dan menyebabkan kebocoran memori. Prinsip yang sama berlaku untuk timer dan langganan Stream. Method setState dipakai untuk mengubah state lokal seperti filter dan tenggat, lalu Flutter menjadwalkan build ulang.

Saya memilih Provider dengan ChangeNotifier karena paling sederhana dan sesuai dokumentasi Flutter untuk pemula. Logika bisnis berada di TugasModel, UI hanya memanggil tambah, tandai selesai, dan hapus, lalu mendengarkan perubahan lewat watch dan select. Model tidak mengimpor UI sehingga mudah diuji dengan unit test biasa. Dibanding Cubit, Provider membutuhkan lebih sedikit berkas dan konsep, tetapi tetap cukup untuk aplikasi sekala ini. Untuk proyek akhir yang lebih besar dengan alur kompleks, Cubit atau BLoC bisa dipertimbangkan karena state immutable dan alur event lebih jelas.

## Analisis Program
Program diperiksa menggunakan perintah `flutter analyze` dan `flutter test`. Hasil `flutter analyze` tidak menunjukkan error, hanya info peringatan deprecation dari Flutter versi baru. Hasil `flutter test` menunjukkan `All tests passed!` untuk 3 unit test logika state: tambah tugas, tandai selesai, dan hapus tugas. Pengujian manual dilakukan di Chrome dengan menambah tugas, menandai selesai, menghapus, dan berpindah halaman untuk memastikan statistik dan badge ikut berubah.

## Struktur Folder
lib/main.dart: Provider, go_router, tema, dan kerangka navigasi dengan badge.
lib/models/tugas.dart: Model TugasKuliah dan TugasModel (ChangeNotifier).
lib/pages/halaman_daftar.dart: Daftar tugas dengan FilterChip dan setState.
lib/pages/halaman_form.dart: Form tambah tugas dengan controller initState/dispose.
lib/pages/halaman_statistik.dart: Statistik total, selesai, dan persentase.
test/widget_test.dart: 3 unit test logika state tanpa UI.
screenshots/: Folder bukti hasil pengujian program.
README.md: Dokumentasi proyek.
pubspec.yaml: Konfigurasi proyek Flutter.

## Penggunaan AI
Kode ini dibuat dengan bantuan AI untuk penyusunan struktur awal, kemudian diperiksa, diuji, dan disesuaikan sendiri.