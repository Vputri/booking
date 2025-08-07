
# 🗂️ Product Requirements Document (PRD)

## 📘 Nama Produk
**Mini Booking System – Ruang Meeting Kantor**

## 🧾 Versi
1.0

## 🧑‍💼 Disusun Oleh
[Vika / Tim Anda]

## 🗓️ Tanggal
7 Agustus 2025

---

## 1. 🧭 Pendahuluan

### 1.1. Latar Belakang
Dalam lingkungan kerja modern, ruang meeting yang terbatas dan kebutuhan koordinasi yang efisien menjadikan sistem pemesanan ruang meeting menjadi sangat penting. Aplikasi ini dirancang untuk membantu pengguna internal kantor memesan ruang meeting secara cepat dan akurat.

### 1.2. Tujuan
Membuat aplikasi web berbasis **Vue 3 + Nuxt + Composition API + Pinia + Vite** yang memungkinkan pengguna untuk melihat, memesan, dan membatalkan pemesanan ruang meeting.

---

## 2. 🎯 Ruang Lingkup Fitur

### 2.1. View Room List
- Menampilkan daftar semua ruang meeting
- Setiap ruang menampilkan:
  - **Nama ruang**
  - **Kapasitas**
  - **Lokasi**

### 2.2. View Availability
- Pilih tanggal menggunakan datepicker
- Tampilkan seluruh ruang meeting beserta status:
  - ✅ *Available* jika tidak ada pemesanan
  - ❌ *Booked* jika sudah dipesan sebagian/penuh
- Tampilkan slot waktu yang sudah dibooking

### 2.3. Booking Ruang
- Tombol **“Book”** di ruang yang available
- Form pemesanan:
  - Nama pengguna (input)
  - Waktu mulai (time picker)
  - Waktu selesai (time picker)
- Validasi:
  - Waktu tidak boleh tumpang tindih dengan pemesanan lain
  - Waktu mulai < waktu selesai
  - Tidak boleh kosong

### 2.4. Cancel Booking
- Tampilkan daftar pemesanan milik pengguna saat ini (disimpan di localStorage)
- Tombol **“Cancel”** pada setiap item booking
- Setelah diklik, data akan dihapus dari localStorage dan ditandai available kembali

---

## 3. 🧪 Spesifikasi Teknis

### 3.1. Stack Teknologi
| Komponen        | Teknologi             |
|----------------|------------------------|
| Framework UI    | Vue 3                  |
| SSR Framework   | Nuxt (v3)              |
| State Management| Pinia                  |
| Build Tool      | Vite                   |
| Storage         | LocalStorage           |
| Styling         | Tailwind CSS (opsional)|

### 3.2. Komponen Utama
- `RoomList.vue` – Menampilkan semua ruang meeting
- `Availability.vue` – Kalender & status ketersediaan
- `BookingForm.vue` – Form untuk membuat pemesanan
- `MyBookings.vue` – Menampilkan & membatalkan pemesanan
- `useBookingStore.ts` – Pinia store untuk manajemen booking
- `useRoomStore.ts` – Pinia store untuk data ruang meeting

---

## 4. 🧱 Struktur Data

### 4.1. Room Schema
```ts
interface Room {
  id: string
  name: string
  capacity: number
  location: string
}
```

### 4.2. Booking Schema
```ts
interface Booking {
  id: string
  roomId: string
  userName: string
  date: string // YYYY-MM-DD
  startTime: string // HH:mm
  endTime: string // HH:mm
}
```

### 4.3. Simpanan LocalStorage
```json
{
  "rooms": [/* Room[] */],
  "bookings": [/* Booking[] */]
}
```

---

## 5. 🧠 Validasi Logika Booking

- Saat membuat booking, cek apakah:
  - Ruangan belum dipakai di waktu yang sama
  - Format waktu valid dan tidak saling tumpang tindih
- Fungsi utilitas pengecekan bentrok waktu:
```ts
function isTimeOverlap(existing: Booking[], newStart: string, newEnd: string): boolean
```

---

## 6. 🧑‍🎨 UI / UX

### Tampilan Halaman:
- **Beranda**: Menampilkan daftar ruang meeting dan status per tanggal
- **Form Booking**: Modal atau halaman terpisah
- **Daftar Booking Saya**: Halaman untuk melihat dan membatalkan pesanan

### UX Highlights:
- Tanggal default ke hari ini
- Booking hanya bisa dibuat untuk waktu mendatang
- Komponen reusable dan ringan

---

## 7. ✅ Kriteria Penilaian

| Kriteria                       | Penjelasan                                                                 |
|-------------------------------|----------------------------------------------------------------------------|
| ✅ Struktur Proyek             | Folder modular, file tersusun rapi, reusable component                    |
| ✅ Composition API & Pinia     | Penggunaan store, `ref`, `computed`, dan modular store                    |
| ✅ Validasi Logika Booking     | Tidak boleh bentrok & edge-case ditangani                                |
| ✅ UI & UX                     | Sederhana, intuitif, responsif                                            |
| ✅ JSON Schema & LocalStorage  | Skema data jelas dan tersimpan dengan benar di localStorage              |

---

## 8. 📌 Catatan Tambahan
- Tidak ada backend (serverless), semua data disimpan di browser
- Tidak perlu autentikasi; `userName` input manual pada saat booking
- UUID digunakan sebagai ID unik (`crypto.randomUUID()`)
