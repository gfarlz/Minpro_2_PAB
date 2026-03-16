# Inventaris Barang Asrama (Mini Project 2)

##  Deskripsi Aplikasi

Inventaris Barang Asrama adalah aplikasi mobile sederhana yang dibuat menggunakan Flutter untuk mencatat dan mengelola data barang yang ada di asrama.

Pada Mini Project 2 ini, aplikasi dikembangkan dengan mengintegrasikan database **Supabase** sehingga data barang dapat disimpan secara permanen di database dan tidak hilang ketika aplikasi ditutup.

Aplikasi ini memungkinkan pengguna untuk menambahkan data barang, melihat daftar barang yang tersimpan, mengedit data barang, serta menghapus data barang dari database.

Data yang dikelola dalam aplikasi ini meliputi:

* Nama Barang
* Tanggal Masuk
* Jumlah Barang



# Fitur Aplikasi

### 1. Menampilkan Data Barang (Read)

Aplikasi menampilkan seluruh data barang yang tersimpan di database Supabase dalam bentuk daftar (ListView).

### 2. Menambahkan Data Barang (Create)

Pengguna dapat menambahkan data barang melalui halaman form dan data tersebut akan langsung disimpan ke database Supabase.

### 3. Mengedit Data Barang (Update)

Pengguna dapat memperbarui data barang yang sudah ada melalui halaman form edit.

### 4. Menghapus Data Barang (Delete)

Pengguna dapat menghapus data barang dari database Supabase melalui tombol delete pada setiap item.

### 5. Navigasi Antar Halaman

Aplikasi menggunakan navigasi antar halaman untuk berpindah antara:

* Halaman daftar barang
* Halaman form tambah / edit barang

---

#  Database

Aplikasi menggunakan **Supabase** sebagai backend database.

### Tabel yang digunakan

Nama tabel:

```
barang
```

Struktur tabel:

| Field         | Tipe Data          |
| ------------- | ------------------ |
| id            | int8 (Primary Key) |
| nama          | text               |
| tanggal_masuk | text               |
| jumlah        | int8               |

---

# Widget yang Digunakan

Beberapa widget utama yang digunakan dalam aplikasi ini antara lain:

* `GetMaterialApp`
* `Scaffold`
* `AppBar`
* `FutureBuilder`
* `ListView.builder`
* `Card`
* `ListTile`
* `Text`
* `TextField`
* `ElevatedButton`
* `FloatingActionButton.extended`
* `IconButton`
* `Column`
* `Padding`
* `SizedBox`

State management menggunakan:

* `StatefulWidget`
* `setState()`

Navigasi antar halaman menggunakan:

* `Get.to()`
* `Get.back()`

---

# Teknologi yang Digunakan

* **Flutter**
* **Dart**
* **Supabase (Database)**
* **GetX (Navigasi)**

---

# Halaman Aplikasi

Aplikasi terdiri dari dua halaman utama:

### 1. Halaman List Barang

<img width="683" height="998" alt="Screenshot 2026-03-16 213200" src="https://github.com/user-attachments/assets/3b58f8a6-a944-4929-a2b7-9292c6af9688" />

Menampilkan seluruh data barang yang diambil dari database Supabase.

### 2. Halaman Form Barang

<img width="684" height="1002" alt="Screenshot 2026-03-16 210124" src="https://github.com/user-attachments/assets/ec620011-36e3-4c20-b5f6-b7f7b17cdb75" />

Digunakan untuk menambahkan dan mengedit data barang.

---

# Tujuan Pembuatan Aplikasi

Aplikasi ini dibuat sebagai bagian dari tugas **Mini Project 2** untuk mempraktikkan:

* Integrasi Flutter dengan database Supabase
* Implementasi operasi CRUD
* Penggunaan navigasi antar halaman
* Pengelolaan data menggunakan API database


