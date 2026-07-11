# Task Manager App

Aplikasi manajemen tugas berbasis Flutter untuk UAS mata kuliah Pemrograman Mobile 2.

## Deskripsi

Task Manager adalah aplikasi Android yang memungkinkan pengguna untuk membuat akun, login, dan mengelola daftar tugas pribadi dengan pengingat deadline otomatis. Aplikasi ini dibangun menggunakan Flutter dengan integrasi Firebase Authentication, database lokal SQLite, dan push notification.

## Fitur

- ✅ **Autentikasi pengguna** — Register dan Login menggunakan Firebase Authentication (Email/Password)
- ✅ **CRUD Tugas** — Tambah, lihat, edit, hapus, dan tandai selesai tugas, disimpan secara lokal menggunakan SQLite
- ✅ **State Management** — Menggunakan package `provider` untuk mengelola state data tugas secara reaktif
- ✅ **Push Notification** — Pengingat otomatis mendekati deadline tugas menggunakan `flutter_local_notifications`
- ✅ **Desain Responsif** — Tampilan otomatis menyesuaikan antara mode list (HP) dan grid (tablet/layar lebar)
- ✅ **Animasi Transisi** — Perpindahan halaman menggunakan animasi fade dan slide

## Teknologi yang Digunakan

| Komponen | Teknologi |
|---|---|
| Framework | Flutter |
| Autentikasi | Firebase Authentication |
| Database Lokal | SQLite (sqflite) |
| State Management | Provider |
| Notifikasi | flutter_local_notifications |

## Struktur Folder

```
lib/
├── main.dart                     # Entry point aplikasi
├── models/
│   └── task.dart                 # Model data Task
├── services/
│   ├── auth_service.dart         # Logic Firebase Authentication
│   ├── db_helper.dart            # Logic database SQLite (CRUD)
│   └── notification_service.dart # Logic push notification
├── providers/
│   └── task_provider.dart        # State management daftar tugas
└── screens/
    ├── login_screen.dart
    ├── register_screen.dart
    ├── home_screen.dart
    └── add_edit_task_screen.dart
```

## Cara Menjalankan Aplikasi

1. Clone repository ini
   ```
   git clone https://github.com/Amara24cloud/task-manager-uas-Amara.git
   ```
2. Masuk ke folder project
   ```
   cd task-manager-uas-Amara
   ```
3. Install dependencies
   ```
   flutter pub get
   ```
4. Pastikan file `google-services.json` (Android) sudah ada di folder `android/app/`, dan `lib/firebase_options.dart` sudah tersedia (sudah disertakan dalam repository ini)
5. Jalankan aplikasi ke device Android (fisik atau emulator)
   ```
   flutter run
   ```

## Screenshot Aplikasi

### Halaman Login
![Login Screen](screenshots/login.jpg)

### Halaman Daftar Akun
![Register Screen](screenshots/register.jpg)

### Halaman Tugas Saya
![Home Screen](screenshots/home.jpg)

## Identitas

- **Nama**: Amara Tanjia
- **NIM**: 2303020024
- **Mata Kuliah**: Pemrograman Mobile 2
- **Universitas**: Universitas Darunnajah Jakarta
