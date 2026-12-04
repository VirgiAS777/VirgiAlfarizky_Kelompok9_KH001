<div align="center">

# 📱 Praktikum Pemrograman Mobile

**Kumpulan proyek, eksplorasi antarmuka, dan integrasi backend berbasis Flutter**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![REST API](https://img.shields.io/badge/REST_API-009688?style=for-the-badge&logo=fastapi&logoColor=white)

</div>

---

### 👨‍💻 Identitas Mahasiswa

| Keterangan | Detail |
| :--- | :--- |
| **Nama Lengkap** | **Virgi Al Farizky Saputra** |
| **NIM** | `20240801063` |
| **Program Studi** | Teknik Informatika — Universitas Esa Unggul |
| **Akun GitHub** | [@VirgiAS777](https://github.com/VirgiAS777) |

---

### 📂 Daftar & Rangkuman Praktikum

Klik nama folder di bawah untuk melihat kode sumber dan dokumentasi detail masing-masing pertemuan:

| No | Direktori | Materi & Fokus Pengembangan | Teknologi Utama |
| :---: | :--- | :--- | :--- |
| **01** | 📁 **[Praktikum-1](./Praktikum-1)** | **Inisialisasi & Struktur Dasar Flutter**<br>Pengenalan arsitektur proyek lintas platform (`lib/`, `android/`, `web/`) dan pembangunan tampilan awal aplikasi. | `Flutter SDK` `Dart` |
| **02** | 📁 **[Praktikum-2](./Praktikum-2)** | **Desain Antarmuka Pengguna (UI)**<br>Perancangan halaman registrasi, dashboard utama, dan kartu profil menggunakan widget layout dasar. | `Material UI` `Widget` |
| **03** | 📁 **[Praktikum-3](./Praktikum-3)** | **Kustomisasi Tema & Komponen Reusable**<br>Penerapan `ThemeData` global, pembuatan tombol kustom, navigasi antarhalaman, dan integrasi profil GitHub. | `ThemeData` `Navigation` |
| **04** | 📁 **[Praktikum-4](./Praktikum-4)** | **Integrasi Firebase Cloud Firestore**<br>Konfigurasi proyek Firebase dan implementasi penyimpanan data input pengguna secara *real-time*. | `Cloud Firestore` |
| **05** | 📁 **[Praktikum-5](./Praktikum-5)** | **Validasi Form & Manajemen Data Firestore**<br>Penambahan validasi form (`Form` & `GlobalKey`), penanganan error input, serta penyempurnaan operasi data. | `Form Validation` `Firestore` |
| **08** | 📁 **[Praktikum-8](./Praktikum-8)** | **Implementasi Model & Service REST API**<br>Pembuatan lapisan model data (`JSON serialization`) dan *service* HTTP dengan pemisahan peran **User** & **Admin**. | `REST API` `HTTP` `JSON` |

---

### 🚀 Cara Menjalankan Proyek Lokal

Setiap folder praktikum merupakan proyek Flutter mandiri. Untuk menjalankannya di komputer lokal:

```bash
# 1. Masuk ke salah satu folder praktikum
cd Praktikum-1

# 2. Unduh seluruh dependensi paket
flutter pub get

# 3. Jalankan aplikasi (Emulator / Perangkat / Chrome)
flutter run