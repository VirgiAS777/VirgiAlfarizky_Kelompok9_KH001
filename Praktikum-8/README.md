# Praktikum 8 - Pengembangan Model & Service REST API (User & Admin)

**Identitas Mahasiswa:**
* **Nama:** Virgi Alfarizky
* **Kelompok / Kelas:** Kelompok 9 - KH001
* **Nilai Variabel NIM ($N$):** 063 *(ID User: `1063`, ID Admin: `2063`)*

---

## 1. Struktur File Model dan Service
Untuk menjaga pemisahan tanggung jawab (*separation of concerns*), file model dan layanan API dipisahkan ke dalam direktori masing-masing di dalam folder `lib/`:
* `lib/models/user.dart`: Kelas model untuk entitas **User** (`id`, `name`, `email`, `city`).
* `lib/models/admin.dart`: Kelas model untuk entitas **Admin** (`id`, `name`, `email`, `department`).
* `lib/services/api_service.dart`: Layanan HTTP yang menangani operasi CRUD penuh (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`) untuk data User.
* `lib/services/admin_service.dart`: Layanan HTTP khusus untuk mengelola data Admin (`getAdmins()`, `getAdmin(id)`, dan `deleteAdmin(id)`).

## 2. Implementasi Model User dan Model Admin
* **Model User:** Menggunakan *factory constructor* `User.fromJson()` untuk memetakan respons JSON dari server ke properti `id`, `name`, `email`, dan `city`, serta `toJson()` untuk mengirim data saat proses `POST` dan `PUT`.
* **Model Admin:** Dibuat terpisah dengan properti `id`, `name`, `email`, dan `department`. Method `Admin.fromJson()` mengonversi data JSON menjadi objek `Admin` siap pakai, dengan ID berbasis NIM menggunakan rumus $2000 + N$.

## 3. Proses Pengambilan Data Menggunakan GET
* Pengambilan seluruh daftar dilakukan melalui `getUsers()` pada `ApiService` dan `getAdmins()` pada `AdminService` dengan mengirimkan HTTP `GET` ke endpoint API, lalu mengonversi array JSON menjadi `List<User>` dan `List<Admin>`.
* Pengambilan detail per item berdasarkan ID dilakukan melalui `getUserById(id)` dan `getAdmin(id)` saat pengguna menekan item pada daftar atau memilih menu detail.

## 4. Proses Penambahan, Perubahan, dan Penghapusan Data User
* **POST (`createUser`):** Mengirimkan objek `User` baru dengan ID berdasarkan rumus $1000 + N$ ke server menggunakan header `application/json` dan menampilkan data baru ke daftar.
* **PUT (`updateUserPut`):** Mengganti seluruh atribut `name` dan `email` pada data User yang dipilih sesuai input pembaruan.
* **PATCH (`patchUserName`):** Memodifikasi sebagian atribut (`name`) dengan menambahkan akhiran teks `- Flutter Developer` tanpa mengubah properti lain.
* **DELETE (`deleteUser`):** Mengirimkan permintaan HTTP `DELETE` berdasarkan ID User dan menghapusnya dari tampilan daftar apabila server merespons dengan status `200 OK`.

## 5. Proses Penghapusan Data Admin
Penghapusan data Admin ditangani oleh method `deleteAdmin(id)` di dalam `AdminService`. Ketika ikon hapus ditekan pada salah satu kartu Admin (termasuk Admin dengan ID $2000 + N$), aplikasi mengirimkan request `HTTP DELETE` ke endpoint `/users/{id}`. Setelah menerima konfirmasi berhasil dari server, item Admin dihapus secara dinamis dari `ListView` dan menampilkan notifikasi status.

## 6. Tampilan Akhir Aplikasi dan Hasil Pengujian
Aplikasi menampilkan antarmuka berbasis **TabBar** dengan dua halaman utama (**Daftar User** dan **Daftar Admin**) serta bilah status di bagian atas untuk memantau respons setiap operasi API secara *real-time*:
* **Pengujian GET Daftar & Detail:** Berhasil memuat daftar User dan Admin serta menampilkan dialog rincian atribut ketika item diklik.
* **Pengujian POST, PUT, PATCH, DELETE User:** Berhasil menambahkan User ber-ID $1000 + N$, memperbarui nama/email via `PUT`, menambahkan suffix `- Flutter Developer` via `PATCH`, dan menghapus data via `DELETE`.
* **Pengujian DELETE Admin:** Berhasil menghapus data Admin ber-ID $2000 + N$ maupun data Admin lainnya dari daftar dengan notifikasi status yang sesuai.
