# 🐄 Tabungan Qurban

## 1. Product Overview

Tabungan Qurban adalah aplikasi mobile berbasis Flutter yang membantu masyarakat dalam mengelola tabungan qurban secara digital.

Aplikasi mendukung sistem wilayah berdasarkan RT sehingga setiap warga dapat menabung sesuai RT masing-masing, sedangkan admin dapat mengelola data warga, transaksi tabungan, dan laporan.

Backend menggunakan Supabase sebagai Authentication, Database PostgreSQL, Storage, dan Realtime.

---

# 2. Goals

- Mempermudah pencatatan tabungan qurban.
- Mengurangi pencatatan manual.
- Menampilkan saldo tabungan secara realtime.
- Memudahkan admin dalam membuat laporan.
- Mendukung banyak RT dalam satu aplikasi.

---

# 3. Target User

### Admin

- Login
- Mengelola data RT
- Mengelola data warga
- Mengelola transaksi
- Mengelola pengumuman
- Melihat laporan
- Export laporan

### User (Warga)

- Registrasi
- Login
- Memilih RT
- Melihat saldo
- Melihat riwayat transaksi
- Melihat target tabungan
- Melihat pengumuman
- Edit profil

---

# 4. Technology Stack

## Frontend

- Flutter 3.x
- Material 3
- Riverpod
- Go Router

## Backend

Supabase

- Authentication
- PostgreSQL
- Storage
- Realtime
- Row Level Security

## Local Storage

- Shared Preferences
- Flutter Secure Storage

---

# 5. Authentication

Login menggunakan:

- Email
- Password

Role:

- admin
- user

Session dikelola menggunakan Supabase Auth.

---

# 6. User Flow

Splash

↓

Login

↓

Cek Role

↓

Admin Dashboard
atau

User Dashboard

---

# 7. RT Selection

Saat registrasi user wajib memilih RT.

Contoh:

RT 001

RT 002

RT 003

RT 004

dst.

Semua data transaksi difilter berdasarkan RT masing-masing.

Admin dapat mengelola lebih dari satu RT.

---

# 8. Features

# Admin

## Dashboard

Menampilkan:

- Total Warga
- Total Tabungan
- Total Transaksi
- Total RT
- Target Qurban

---

## Manajemen RT

CRUD RT

Field

- Nama RT
- Ketua RT
- Nomor HP
- Status

---

## Manajemen User

CRUD User

Field

- Nama
- Email
- Nomor HP
- RT
- Alamat
- Status

---

## Manajemen Tabungan

CRUD transaksi

Jenis transaksi

- Setoran
- Penarikan
- Penyesuaian

Field

- User
- Nominal
- Tanggal
- Keterangan

---

## Pengumuman

CRUD

Field

- Judul
- Isi
- Tanggal

---

## Laporan

Filter

- RT
- Bulan
- Tahun

Export

- PDF
- Excel

---

# User

## Dashboard

Menampilkan

- Nama
- RT
- Saldo
- Target Qurban
- Progress

---

## Riwayat

Daftar transaksi

- Setoran
- Penarikan

---

## Detail Transaksi

Menampilkan

- Nominal
- Tanggal
- Admin
- Keterangan

---

## Target

Menampilkan progress

Misalnya

Target

Rp4.500.000

Saldo

Rp2.350.000

Progress

52%

---

## Profil

Edit

- Nama
- No HP
- Password

---

## Pengumuman

Daftar informasi dari admin.

---

# 9. Dashboard Admin

Card

Total RT

Total User

Total Saldo

Total Setoran

Grafik

Setoran per Bulan

Transaksi Terbaru

---

# 10. Dashboard User

Card

Saldo

Target

Progress

Riwayat Terakhir

---

# 11. Database Design

## rt

| Field | Type |
|--------|------|
| id | uuid |
| nama_rt | text |
| ketua_rt | text |
| phone | text |
| created_at | timestamp |

---

## profiles

| Field | Type |
|--------|------|
| id | uuid |
| full_name | text |
| email | text |
| phone | text |
| address | text |
| rt_id | uuid |
| role | text |
| created_at | timestamp |

---

## transactions

| Field | Type |
|--------|------|
| id | uuid |
| user_id | uuid |
| amount | numeric |
| type | text |
| description | text |
| created_by | uuid |
| created_at | timestamp |

---

## announcements

| Field | Type |
|--------|------|
| id | uuid |
| title | text |
| content | text |
| created_at | timestamp |

---

# 12. Folder Structure

lib/

core/

config/

theme/

services/

models/

features/

auth/

dashboard/

rt/

users/

transactions/

announcement/

reports/

widgets/

routes/

main.dart

---

# 13. UI Theme

Primary

#2E7D32

Secondary

#66BB6A

Accent

#FFD54F

Background

#F5F5F5

Error

#D32F2F

Menggunakan Material Design 3.

---

# 14. Packages

supabase_flutter

flutter_riverpod

go_router

intl

flutter_secure_storage

shared_preferences

fl_chart

pdf

printing

excel

image_picker

cached_network_image

flutter_dotenv

uuid

equatable

freezed

json_annotation

json_serializable

---

# 15. Security

- Supabase Authentication
- Row Level Security
- JWT Authentication
- Secure Storage
- Input Validation

---

# 16. Non Functional Requirements

Startup < 3 detik

Offline cache

Responsive

Dark Mode

Realtime Update

---

# 17. Future Development

- QRIS Payment
- Midtrans Integration
- WhatsApp Notification
- Push Notification
- Rekap Otomatis
- Multi Kelurahan
- Multi Desa
- Multi Masjid

---

# 18. Supabase Configuration

Gunakan konfigurasi melalui file `.env` agar kredensial tidak tersimpan langsung di source code.

Contoh:

SUPABASE_URL= https://dcjecxrmjmvshzdzmdjt.supabase.co

SUPABASE_ANON_KEY= eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRjamVjeHJtam12c2h6ZHptZGp0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODMyNDk4OTksImV4cCI6MjA5ODgyNTg5OX0.TCa-9kcu8xCULh1jP3VXwJSiu8kXn3QXA6IILgARgeY

Inisialisasi dilakukan saat aplikasi dijalankan menggunakan `flutter_dotenv` dan `supabase_flutter`.

---

# 19. Success Metrics

- 100% transaksi tercatat.
- Admin dapat membuat laporan dalam < 5 detik.
- User dapat melihat saldo realtime.
- Mendukung lebih dari 5.000 transaksi.
- Mendukung lebih dari 1.000 pengguna.

---

# 20. MVP

✅ Login

✅ Register

✅ Role Admin

✅ Role User

✅ CRUD RT

✅ CRUD User

✅ CRUD Tabungan

✅ Riwayat

✅ Dashboard

✅ Pengumuman

✅ Laporan PDF

✅ Export Excel

✅ Realtime Saldo

✅ Responsive UI
