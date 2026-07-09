# 🐄 Tabungan Qurban App

<p align="center">
 <img width="623" height="298" alt="image" src="https://github.com/user-attachments/assets/dd0ec59d-188c-4af5-b710-247f2667d9ae" />

</p>

<p align="center">
  <b>Aplikasi Tabungan Qurban berbasis Flutter</b><br>
  Membantu masyarakat menabung qurban secara mudah, aman, dan transparan.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter">
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart">
  <img src="https://img.shields.io/badge/Supabase-Backend-3ECF8E?logo=supabase">
  <img src="https://img.shields.io/badge/License-MIT-green">
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-success">
</p>

---

# 📖 Tentang Aplikasi

**Tabungan Qurban** merupakan aplikasi mobile yang dirancang untuk membantu masyarakat dalam mengelola tabungan qurban secara digital.

Melalui aplikasi ini, pengguna dapat melakukan pencatatan tabungan, memantau saldo, melihat riwayat transaksi, serta memperoleh informasi target tabungan hingga waktu pelaksanaan qurban.

Aplikasi juga menyediakan halaman administrator untuk mengelola data pengguna, transaksi, dan laporan tabungan.

---

# ✨ Fitur Utama

## 👤 User

- 🔐 Login & Register
- 🏠 Dashboard
- 💰 Melihat Saldo Tabungan
- ➕ Menabung
- 📄 Riwayat Transaksi
- 🎯 Target Tabungan
- 🐄 Informasi Harga Hewan Qurban
- 📊 Progress Tabungan
- 👤 Edit Profil
- 🔔 Notifikasi

---

## 👨‍💼 Admin

- 📋 Dashboard Admin
- 👥 Manajemen User
- 🏘️ Manajemen RT
- 💳 Verifikasi Transaksi
- ➕ Tambah Transaksi
- ✏️ Edit Transaksi
- ❌ Hapus Transaksi
- 📈 Laporan Tabungan
- 📊 Statistik
- ⚙️ Pengaturan Aplikasi

---

# 📱 Tampilan Aplikasi

## Splash Screen

<p align="center">
<img src="screenshots/splash.png" width="220">
</p>

## Login

<p align="center">
<img src="screenshots/login.png" width="220">
</p>

## Dashboard

<p align="center">
<img src="screenshots/dashboard.png" width="220">
</p>

## Riwayat

<p align="center">
<img src="screenshots/history.png" width="220">
</p>

## Profile

<p align="center">
<img src="screenshots/profile.png" width="220">
</p>

> **Catatan:** Ganti gambar di atas dengan screenshot aplikasi Anda.

---

# 🛠️ Teknologi

| Teknologi | Keterangan |
|------------|-----------|
| Flutter | Framework Mobile |
| Dart | Bahasa Pemrograman |
| Supabase | Backend & Database |
| PostgreSQL | Database |
| Provider / Riverpod | State Management |
| Go Router | Navigation |
| Flutter Secure Storage | Penyimpanan Token |
| Shared Preferences | Penyimpanan Lokal |

---

# 🗄️ Struktur Folder

```
lib/
│
├── config/
├── models/
├── services/
├── repositories/
├── providers/
├── screens/
│   ├── auth/
│   ├── admin/
│   ├── user/
│   └── profile/
│
├── widgets/
├── utils/
└── main.dart
```

---

# 🏗️ Arsitektur

```
Presentation
      │
      ▼
Provider / Riverpod
      │
      ▼
Repository
      │
      ▼
Supabase Service
      │
      ▼
Supabase Database
```

---

# 🗃️ Database

## Tabel

- users
- rt
- tabungan
- transaksi
- target_qurban
- notifications

---

# 🚀 Cara Menjalankan

## Clone Repository

```bash
git clone https://github.com/username/tabungan-qurban.git
```

Masuk ke Folder

```bash
cd tabungan-qurban
```

Install Dependency

```bash
flutter pub get
```

Jalankan

```bash
flutter run
```

---

# 🔑 Konfigurasi Supabase

Buat file

```
.env
```

Isi dengan

```env
SUPABASE_URL=YOUR_SUPABASE_URL
SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```

---

# 📊 Flow Aplikasi

```
Login
   │
   ▼
Dashboard
   │
   ├──── Tabungan
   │
   ├──── Riwayat
   │
   ├──── Target
   │
   └──── Profil
```

---

# 📌 Roadmap

- [x] Login
- [x] Register
- [x] Dashboard
- [x] Riwayat Tabungan
- [x] Admin Panel
- [x] Statistik
- [ ] Upload Bukti Transfer
- [ ] Push Notification
- [ ] Dark Mode
- [ ] Export PDF
- [ ] QRIS Payment

---

# 🤝 Kontribusi

Kontribusi sangat terbuka.

1. Fork Repository
2. Buat Branch Baru

```bash
git checkout -b fitur-baru
```

3. Commit

```bash
git commit -m "Menambahkan fitur baru"
```

4. Push

```bash
git push origin fitur-baru
```

5. Buat Pull Request

---

# 📄 License

Project ini menggunakan lisensi **MIT License**.

---

# 👨‍💻 Developer

**Amelia Hadi Nurfitriyana**

🎓 SMK YPWKS

💙 Flutter Developer

---

# ⭐ Dukungan

Jika project ini bermanfaat, jangan lupa berikan ⭐ pada repository ini.

Terima kasih ❤️

```

## 🌟 Tips agar README lebih menarik
Tambahkan banner di bagian paling atas, misalnya:

```markdown
<p align="center">
<img src="screenshots/banner.png" width="100%">
</p>
```

Lalu tampilkan screenshot dalam bentuk tabel:

```markdown
## 📸 Screenshots

| Splash | Login | Dashboard |
|---------|-------|-----------|
| <img width="623" height="298" alt="image" src="https://github.com/user-attachments/assets/0c254810-2d27-417f-868e-c997ecea49da" />
 | <img width="750" height="855" alt="image" src="https://github.com/user-attachments/assets/2a765c0b-7abb-40d8-be43-9c1b13470970" />
 | <img width="634" height="1350" alt="image" src="https://github.com/user-attachments/assets/e39780be-9a36-49aa-bc14-b92c8afc2da6" />
> |

| Riwayat | Profil | User |
|----------|--------|-------|
| <img width="975" height="1112" alt="image" src="https://github.com/user-attachments/assets/084c2dcb-a12d-4477-9dd9-20ff90397fc7" />
 | <img width="975" height="1112" alt="image" src="https://github.com/user-attachments/assets/0ae29bbf-3e37-418c-afb5-8110013fc874" />
 | <img width="639" height="1350" alt="image" src="https://github.com/user-attachments/assets/3a16ed2b-9846-4cc8-ae37-077403e1152b" />
 |
```

README seperti ini memberikan tampilan yang modern, profesional, dan menarik ketika dilihat di GitHub.
