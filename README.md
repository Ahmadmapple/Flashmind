# Flash Mind

Aplikasi pembelajaran berbasis flashcard yang dapat digunakan sebagai media bantu untuk melatih daya ingat pengguna secara aktif.

Aplikasi ini dibuat oleh
- Achmad Caesar Ramadhan (241401011) - Ahmadmapple
- Muhammad Aryadefa (241401050) - aryadefa1166
- Jonaldy Bensharon Simamora (241401074) - JonaldyBensharon

---

## Daftar Isi

1. [Tujuan](#tujuan)
2. [Fitur Utama](#fitur-utama)
3. [Teknologi](#teknologi)
4. [Struktur Database & Firestore Rules](#struktur-database--firestore-rules)
5. [Setup Aplikasi](#setup-aplikasi)
6. [Perintah Menjalankan Aplikasi](#perintah-menjalankan-aplikasi)
7. [Data Dummy & Penyimpanan](#data-dummy--penyimpanan)
8. [Skenario Simulasi](#skenario-simulasi)

---

## Tujuan
Tujuan utama dari aplikasi ini, yaitu
- Membantu pengguna dalam memahami suatu topik pembelajaran dengan mensimulasikan kegiatan tanya-jawab melalui flashcard, tanpa harus bergantung pada keberadaan pihak lain sehingga pengguna dapat melakukan pembelajaran secara mandiri.
- Meningkatkan kemampuan pengguna dalam mengorganisasikan informasi melalui pembentuk set-set flashcard dengan topik yang berhubungan.
- Membantu pengguna menilai pemahamannya terhadap suatu topik pembelajaran dengan adanya data hasil sesi belajar.
- Memberikan rekomendasi belajar yang andal bagi pengguna berdasarkan performa pengguna selama melakukan pembelajaran.
- Mendorong terbentuknya kebiasaan belajar yang konsisten bagi pengguna.
- Mempercepat pembuatan kartu belajar secara otomatis dari dokumen materi (`.pdf` dan `.docx`) menggunakan bantuan AI (Firebase AI Logic).

---

## Fitur Utama

Fitur utama dari aplikasi ini, yaitu
- **Autentikasi & Keamanan Pengguna**

  Pengguna dapat mendaftar akun baru dengan verifikasi email, masuk ke akun, mengubah profil, mengatur ulang kata sandi, serta dilindungi oleh Firebase App Check.

- **Pengelolaan Set dan Kartu Flashcard**

  Pengguna dapat membuat suatu set flashcard yang terdiri atas beberapa flashcard secara manual. Selain itu, pengguna dapat mengedit atau menghapus flashcard dari satu set atau keseluruhan flashcard dalam satu set. Seluruh data tersimpan secara permanen di Cloud Firestore.

- **Pembuatan Kartu dengan Bantuan AI**

  Pengguna dapat mengunggah file `.pdf` atau `.docx` untuk menghasilkan kartu belajar secara otomatis, meninjau hasilnya, dan menyimpannya langsung ke dalam set.

- **Kegiatan Belajar**

  Pengguna dapat memulai suatu sesi belajar dengan memilih satu set yang hendak dipelajari. Kegiatan pembelajaran dilakukan dengan menampilkan pertanyaan di sisi depan kartu terlebih dahulu, kemudian membalik kartu untuk melihat jawaban di sisi belakang. Terdapat pilihan penilaian tingkat kesulitan, yaitu benar atau salah.

- **Statistik dan Riwayat Pembelajaran**

  Aplikasi menyediakan data statistik yang disusun berdasarkan riwayat pembelajaran pengguna yang meliputi set terakhir yang dipelajari, jumlah flashcard yang dipelajari, jumlah set yang dipelajari, jumlah benar dan salah, serta durasi pembelajaran.

- **Rekomendasi Belajar**

  Dengan menggunakan data statistik serta riwayat pembelajaran, aplikasi dapat menyusun rekomendasi set yang perlu dipelajari (termasuk penanganan sesi belajar yang terhenti agar tidak menumpuk).

---

## Teknologi

1. Flutter dengan Dart SDK `^3.13.2`
2. Dependensi utama:
   - `provider` (`^6.1.5+1`)
   - `firebase_core` (`^5.1.0`)
   - `firebase_auth` (`^7.0.1`)
   - `cloud_firestore` (`^7.1.0`)
   - `firebase_ai` (`^5.2.0`)
   - `firebase_app_check` (`^0.5.2`)
   - `file_picker` (`^13.4.1`)
   - `archive` (`^4.7.1`)
   - `shared_preferences` (`^2.5.5`)
   - `cupertino_icons` (`^1.0.8`)
   - `flutter_launcher_icons` (`^0.14.4`)
   - `flutter_lints` (`^6.0.0`)

---

## Struktur Database & Firestore Rules

Data aplikasi tersimpan secara permanen di Cloud Firestore dengan struktur hierarki per pengguna:
- `users/{userId}` — Profil pengguna
- `users/{userId}/sets/{setId}` — Data set flashcard
- `users/{userId}/sets/{setId}/cards/{cardId}` — Sub-koleksi kartu dalam set
- `users/{userId}/study_sessions/{sessionId}` — Riwayat dan progres sesi belajar (`inProgress` & `completed`)

Aturan keamanan (`firestore.rules`) membatasi akses baca dan tulis hanya kepada pemilik akun yang sedang masuk (`request.auth != null && request.auth.uid == userId`).

---

## Setup Aplikasi

### Prasyarat

1. [Flutter SDK](https://docs.flutter.dev/get-started/install) dengan Dart minimal `3.13.2`.
2. Target untuk melakukan pengujian, seperti
   - Emulator Android atau perangkat fisik dengan USB debugging aktif
   - Simulator iOS, khusus macOS dengan Xcode
3. Code Editor, seperti VS Code atau Android Studio dengan plugin Flutter dan Dart.

Periksa instalasi:

```bash
flutter --version
dart --version
flutter doctor
```

### Instalasi

```bash
# 1. Clone repositori
git clone [https://github.com/Ahmadmapple/Flashmind.git](https://github.com/Ahmadmapple/Flashmind.git)

# 2. Masuk ke direktori proyek
cd Flashmind

# 3. Unduh dependensi
flutter pub get
```

### Konfigurasi App Check untuk Pengembangan Lokal
Saat menjalankan aplikasi di emulator atau perangkat baru, daftarkan *debug token* Firebase App Check yang muncul pada konsol *run* ke **Firebase Console > Security > App Check > Apps > Manage debug tokens**.

---

## Perintah Menjalankan Aplikasi

```bash
# Lihat perangkat/emulator yang tersedia
flutter devices

# Menjalankan di perangkat yang terhubung
flutter run

# Menjalankan di perangkat tertentu dengan id perangkat
flutter run -d <device_id>

# Menjalankan analisis kode
flutter analyze

# Menjalankan unit test
flutter test
```

> Saat aplikasi berjalan, tombol `r` dapat ditekan di terminal untuk hot reload dan `R` untuk hot restart.

---

## Skenario Simulasi

Skenario pengujian berikut dapat dijalankan dalam menggunakan aplikasi.

### 1. Registrasi dan Login
1. Jalankan aplikasi. Splash screen tampil sekitar 2 detik.
2. Halaman **Login** akan ditampilkan jika belum pernah menggunakan aplikasi. Bila tidak memiliki akun, buka halaman **Daftar**.
3. Lakukan pemeriksaan input yang tidak valid, seperti nama 1 karakter, email tanpa `@`, dan kata sandi kurang dari 6 karakter.

   **Hasil:** pesan validasi, yaitu "Nama minimal 2 karakter", "Masukkan alamat email yang valid", "Kata sandi minimal 6 karakter".
5. Isi data valid, lalu selesaikan pendaftaran.

   **Hasil:** pendaftaran berhasil dan kembali ke halaman Login.
6. Masuk dengan email dan kata sandi yang benar.

   **Hasil:** masuk ke halaman utama (Beranda). Jika email atau sandi salah, muncul peringatan "Email atau kata sandi salah".


### 2. Lupa Kata Sandi
1. Di halaman Login, pilih lupa kata sandi.
2. Masukkan email yang belum terdaftar.

   **Hasil:** pesan peringatan, yaitu "Email tidak ditemukan".
4. Masukkan email terdaftar, lalu isi kata sandi baru dan konfirmasinya.

   **Hasil:** Jika konfirmasi tidak sama, muncul "Kata sandi tidak cocok". Jika kata sandi kurang dari 6 karakter, tampil pesan peringatan bahwa kata sandi minimal 6 karakter. Jika sama, muncul "Kata sandi berhasil diubah!".

### 3. Menjelajahi Beranda dan Rekomendasi
1. Perhatikan sapaan sesuai jam (pagi/siang/sore/malam) dan nama depan pengguna.
2. Kartu **Ulasan Terakhir** menampilkan set yang paling baru dipelajari.
3. Perhatikan grafik aktivitas 7 hari terakhir dan ketuk salah satu batang untuk melihat detail hari itu.

### 4. Mencari dan Memfilter Set
1. Buka laman **Berkas**.
2. Ketik judul set di kolom pencarian.
   **Hasil:** set yang sesuai akan tampil. Ketika kata yang tidak cocok dimasukkan, tampil pesan "Tidak ada set yang cocok".
3. Pilih filter **Sesi Terhenti**.

### 5. Membuat Set dan Kartu
1. Di tab Berkas, pilih **Tambah Set**.
2. Isi judul dan deskripsi valid, lalu simpan.
   **Hasil:** pengguna dibawa masuk ke detail set dengan pesan "Set berhasil dibuat."
3. Tambahkan kartu dengan memasukkan pertanyaan dan jawaban.

### 6. Mengubah dan Menghapus Set atau Kartu
1. Di laman Berkas, pilih satu set. Dari layar **Detail Set**, pilih **Edit Set**.
2. Pilih satu kartu untuk masuk ke layar **Detail Kartu** lalu edit.
3. Pilih **Hapus Set**. Setelah dikonfirmasi, set terhapus.

### 7. Simulasi Membuat Kartu dari File PDF / DOCX (Fitur AI)
1. Buka suatu set untuk masuk ke layar Detail Set.
2. Pilih **Tambah Kartu > Gunakan Bantuan AI**, lalu pilih file PDF atau DOCX.
3. Sistem memproses dokumen dan membawa pengguna ke layar **Tinjau Kartu AI**.
4. Pilih kartu yang ingin disimpan, lalu simpan agar masuk ke dalam set.

### 8. Sesi Belajar Hingga Selesai
1. Buka satu set, lalu pilih **Mulai Belajar**.
2. Baca pertanyaan pada sisi depan, lalu ketuk kartu untuk membalik dan melihat jawaban.
3. Pilih **Benar** atau **Salah** untuk setiap kartu sampai sesi selesai dan ringkasan muncul.

### 9. Menghentikan dan Melanjutkan Sesi
1. Mulai sesi pada suatu set, lalu keluar sebelum selesai dengan menekan tombol kembali.
2. Sesi berstatus terhenti. Buka laman **Berkas** > filter **Sesi Terhenti** atau gunakan tombol **Lanjut Belajar** di Beranda.

### 10. Memeriksa Statistik
1. Buka laman **Statistik** untuk melihat ringkasan performa, grafik, dan riwayat belajar per set.

### 11. Edit Profil dan Keluar
1. Dari Beranda, ketuk avatar pengguna untuk membuka halaman profil, ubah nama, atau pilih **Keluar**.
