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
7. [Skenario Simulasi](#skenario-simulasi)
8. [Tampilan Layar](#tampilan-layar)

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

---

## Tampilan Layar

1. Splash Screen

   <img width="672" height="1356" alt="Splash Screen" src="https://github.com/user-attachments/assets/f223d740-c51d-4b62-8c36-d426c3f38d60" />


2. Layar Login

   <img width="672" height="1356" alt="Login" src="https://github.com/user-attachments/assets/f9bd7f9f-8b9b-4dbd-b06e-a76dc778a6a7" />


3. Layar Pendaftaran Akun

   <img width="720" height="1640" alt="Pendaftaran Akun" src="https://github.com/user-attachments/assets/4996f8fe-5dd6-4772-b947-cbaba2ec9045" />


4. Layar Beranda

   <img width="720" height="1640" alt="Beranda" src="https://github.com/user-attachments/assets/095bdb01-fb45-4560-980c-fdef91a7c092" />


5. Layar Beranda Bagian Ulas Kembali

   <img width="672" height="1127" alt="Beranda Bagian Ulas Kembali" src="https://github.com/user-attachments/assets/a7026601-1a3d-4dda-8fee-a384a2b71f18" />


6. Layar Statistik

   <img width="672" height="1432" alt="Statistik" src="https://github.com/user-attachments/assets/d46a5fbf-680e-47b1-baf9-a357aa5b2b84" />


7. Layar Statistik Bagian Wawasan Belajar

   <img width="672" height="1440" alt="Statistik Bagian Wawasan Belajar" src="https://github.com/user-attachments/assets/65ece299-f411-4503-a113-97fd4047a6c6" />


8. Layar Statistik Bagian Riwayat Belajar

    <img width="672" height="1154" alt="Statistik Bagian Riwayat Belajar" src="https://github.com/user-attachments/assets/6d497b46-2361-406f-90db-82670a01058b" />


9. Layar Berkas

    <img width="720" height="1640" alt="Berkas" src="https://github.com/user-attachments/assets/9707423f-5536-4c3b-8af1-56236c08441f" />


10. Layar Tambah Set

    <img width="720" height="1640" alt="Tambah Set" src="https://github.com/user-attachments/assets/be235924-4a38-4302-b1fa-28205f7dc6b1" />


11. Layar Detail Set

    <img width="720" height="1640" alt="Detail Set" src="https://github.com/user-attachments/assets/167ba1c2-d913-4a01-bead-87f386e3de0d" />


12. Layar Edit Set

    <img width="720" height="1640" alt="Edit Set" src="https://github.com/user-attachments/assets/1833d7de-4291-4f13-9066-b484351c75d2" />


13. Layar Detail Kartu

    <img width="720" height="1640" alt="Detail Kartu" src="https://github.com/user-attachments/assets/6f41f897-77f4-4fb1-b2ba-63b74ceac6fa" />


14. Layar Edit Kartu

    <img width="672" height="1438" alt="Edit Kartu" src="https://github.com/user-attachments/assets/3844c77a-4940-465b-ae81-e0873342637d" />


15. Layar Mulai Sesi Belajar

    <img width="672" height="1436" alt="Mulai Sesi Belajar" src="https://github.com/user-attachments/assets/64d48aca-865e-4d81-a27d-1eee9f128c14" />


16. Layar Pelaksanaan Sesi Belajar - Penampilan Sisi Depan

    <img width="672" height="1438" alt="Penampilan Sisi Depan Kartu" src="https://github.com/user-attachments/assets/b8ae41f9-6fc7-4d63-9bb1-8280b78ca335" />


17. Layar Pelaksanaan Sesi Belajar - Penampilan Sisi Belakang

    <img width="672" height="1438" alt="Penampilan Sisi Belakang Kartu" src="https://github.com/user-attachments/assets/4b32e62a-5157-497d-a956-370f8b1c2dbc" />


18. Layar Lanjutkan Sesi Belajar

    <img width="672" height="1440" alt="Lanjutkan Sesi Belajar" src="https://github.com/user-attachments/assets/ca22c960-d146-467b-bb17-a1097d34cf95" />

19. Layar Hasil Sesi Belajar

    <img width="672" height="1434" alt="Hasil Sesi Belajar" src="https://github.com/user-attachments/assets/5bec5de2-7f16-480c-a30e-05c1c29d4d16" />

    <img width="672" height="1434" alt="Hasil Sesi Belajar" src="https://github.com/user-attachments/assets/db88918c-9597-4ab0-b639-9436c3f6cecc" />

    
