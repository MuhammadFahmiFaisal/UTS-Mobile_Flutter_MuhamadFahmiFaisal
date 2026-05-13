# 📱 Aplikasi Portal Mahasiswa 

Aplikasi Portal Mahasiswa berbasis Flutter yang dibuat untuk memenuhi penilaian **Ujian Tengah Semester (UTS) Pemrograman Mobile**. Aplikasi ini mengimplementasikan konsep Autentikasi Form, Routing & Navigasi Antar Halaman, Manajemen State Reaktif dengan Provider, Validasi Input, serta Simulasi Operasi CRUD (Create, Read, Update, Delete) Lokal.

---

## 👤 Identitas Mahasiswa

* **Nama Lengkap:** Muhammad Fahmi Faisal
* **NIM:** 2306061
* **Kelas:** Teknik Informatika - B
* **Instansi Kampus:** Institut Teknologi Garut (ITG)
* **Dosen Pengampu:** Sigit Hudawiguna, S.Kom., M.Kom.

---

## 🌟 Kepatuhan Kriteria Penilaian UTS

Aplikasi ini dirancang untuk memenuhi seluruh kriteria penilaian UTS :

1. **Halaman Login (Autentikasi & Validasi Form)**
    * Form input Alamat Email dan Kata Sandi.
    * Validasi email menggunakan pola Regex standar (`emailFormat` valid).
    * Validasi kata sandi minimal 6 karakter.
    * Pesan peringatan dinamis (*Validator*) jika kolom kosong atau format tidak sesuai.
2. **Routing & Navigator (Minimal 3 Halaman)**
    * `Login Page` (Rute: `/login`)
    * `Home Page` (Rute: `/home`)
    * `Profile Page` (Rute: `/profile`)
    * Menggunakan konfigurasi Named Routes terpusat di `main.dart` dengan pembersihan stack halaman saat keluar sesi (*logout*).
3. **ListView Halaman Home (Penyajian Data Kolektif)**
    * Menampilkan data perkuliahan dan aktivitas akademik nyata menggunakan `ListView.builder`.
    * Setiap elemen list dikemas di dalam widget `ExpansionTile` yang elegan untuk menampilkan detail deskripsi, kategori, dan waktu perkuliahan.
4. **Halaman Profile & CRUD Sederhana (Manajemen Data)**
    * **Create (BUAT):** Mensimulasikan inisialisasi awal instansi objek data `UserModel` baru saat provider diaktifkan pertama kali di memori RAM, serta penciptaan objek baru secara dinamis menggunakan konstruktor `UserModel` dan metode `copyWith()`.
    * **Read (BACA):** Membaca dan menampilkan data profil mahasiswa (Nama, NIM, Email, No HP, Konsentrasi) secara *real-time* dari status *state management*.
    * **Update (EDIT):** Mengubah data profil secara interaktif melalui form isian khusus yang dilengkapi validator input.
    * **Delete/Reset (HAPUS):** Menyediakan fitur *Reset Profil* untuk menghapus modifikasi data aktif dan mengembalikan nilai profil ke pengaturan kosong bawaan default.
    * **Benchmark Kinerja (PERFORMA):** Terintegrasi dengan fitur pengujian performa sinkronisasi data lokal berulang sebanyak 10 iterasi untuk mengukur waktu respons rata-rata (*mean response time*) secara *real-time* (rerata latensi 0.10 ms).
5. **State Management & Simulasi Penyimpanan (State/Local Variable)**
    * Mengimplementasikan pustaka **`provider`** untuk mengelola status otorisasi (`AuthProvider`) dan data informasi pengguna (`ProfileProvider`) secara reaktif tanpa database eksternal.
6. **Desain UI/UX Modern**
    * Palet warna harmonis bertema **Deep Purple & Indigo** yang memberikan impresi profesional dan bersih.
    * Penerapan tombol navigasi kembali (*Back Button*) defensif di halaman profil guna mencegah bug layar kosong/blank jika terjadi *hot-restart*.

---

## 📸 Tangkapan Layar Aplikasi (Screenshots)

### 1. Halaman Login (Autentikasi & Validasi Form)

<img width="200" alt="image" src="https://github.com/user-attachments/assets/dd1b1f27-8e9d-4bc7-95d4-f5b0e8a52b24" />      <img width="200" alt="image" src="https://github.com/user-attachments/assets/2a3a2111-2f82-4426-ad2b-6b89c21ab472" />      <img width="200" alt="image" src="https://github.com/user-attachments/assets/6f2e2844-267d-4cc2-b3fc-f459f37e7307" />



### 2. Halaman Home (Data Dummy Aktivitas)

<img width="200" alt="image" src="https://github.com/user-attachments/assets/c1b05ce0-243b-41b9-9705-d40c50a13462" />
<img width="200" alt="image" src="https://github.com/user-attachments/assets/0622c0ae-fb21-4d6f-824a-4d18c51c0a86" />      <img width="200" alt="image" src="https://github.com/user-attachments/assets/c71e1ea4-3c24-487b-ac6b-3271834ee305" />



### 3. Halaman Profil (View Mode & Edit Profil)

<img width="200" alt="image" src="https://github.com/user-attachments/assets/697595e0-a177-4396-b743-0f4174e00554" />      
<img width="200" alt="image" src="https://github.com/user-attachments/assets/22a61d77-8619-41c5-ae58-c0401b49a261" />
<img width="200" alt="image" src="https://github.com/user-attachments/assets/2127b1f7-6c0c-4aa0-a78c-b4ee9695e6b9" />



### 4. Halaman Profil (Reset Data & Logout)

<img width="200" alt="image" src="https://github.com/user-attachments/assets/72b979f2-211d-4175-b68d-796aadf57bad" /> 
<img width="200" alt="image" src="https://github.com/user-attachments/assets/9796ee04-3bea-48dc-a14f-0dff42bfe952" />
<img width="200" alt="image" src="https://github.com/user-attachments/assets/f0eb2e7b-0a99-4ce3-88f2-e33fdfda4f7d" />



---

## 🛠️ Struktur Folder Proyek (RPL Clean Architecture)

Proyek ini mengadopsi pola pemisahan logika dan tampilan yang sangat rapi:

```text
uts_mobile_flutter_muhammadfahmifaisal/
├── lib/
│   ├── models/
│   │   └── user_model.dart       # Model struktur data profil mahasiswa
│   ├── providers/
│   │   ├── auth_provider.dart    # Simulasi state login/logout
│   │   └── profile_provider.dart # Simulasi CRUD & state data mahasiswa
│   ├── screens/
│   │   ├── home_screen.dart      # Halaman utama dengan ListView aktivitas
│   │   ├── login_screen.dart     # Halaman login dengan validasi form
│   │   └── profile_screen.dart   # Halaman detail & edit biodata (CRUD)
│   └── main.dart                 # Konfigurasi rute, provider, dan entry-point aplikasi
```

---

## 🚀 Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK telah terinstal dengan baik di sistem Anda.
2. Buka folder proyek ini menggunakan terminal atau IDE pilihan Anda (VS Code / Android Studio).
3. Jalankan perintah berikut di terminal untuk memasang seluruh dependensi:

    ```bash
    flutter pub get
    ```

4. Hubungkan perangkat emulator (Android/iOS) atau browser Chrome.
5. Mulai jalankan aplikasi menggunakan perintah:

    ```bash
    flutter run
    ```

---

## Link Laporan Jurnal
https://drive.google.com/drive/folders/1Tep3IKvYoeqmv0w1bSveGk4Gtmrx3JBG?usp=sharing


*Proyek ini diajukan untuk memenuhi tugas Ujian Tengah Semester (UTS) PraktikumPemrograman Mobile di Institut Teknologi Garut.*
