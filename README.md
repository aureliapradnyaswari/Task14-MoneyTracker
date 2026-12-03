# Money Tracker

**Money Tracker** adalah aplikasi pencatatan keuangan pribadi berbasis **Flutter dan Dart** untuk perangkat **Android**. Aplikasi ini dibuat sebagai proyek pembelajaran mata kuliah **Pemrograman Mobile**, dengan tujuan membantu pengguna mencatat pemasukan dan pengeluaran serta mengetahui kondisi keuangan melalui ringkasan saldo dan riwayat transaksi.

## Rancangan Halaman

| Halaman | Isi dan fungsi sesuai panduan |
| --- | --- |
| **Beranda (Dashboard)** | Header Money Tracker, saldo saat ini, kartu pemasukan, kartu pengeluaran, transaksi terbaru, dan tombol tambah transaksi. |
| **Tambah Transaksi** | Form jenis transaksi (pemasukan/pengeluaran), nama, kategori, nominal, tanggal, catatan opsional, dan tombol simpan. |
| **Daftar Transaksi** | Riwayat seluruh transaksi, nominal, jenis, kategori, tanggal, serta aksi edit dan hapus. |
| **Analitik / Ringkasan** | Ringkasan pemasukan, pengeluaran, saldo akhir, dan pengeluaran menurut kategori. |
| **Profil / Pengaturan** | Halaman yang ditampilkan dalam referensi UI/UX; fitur akun dan pengaturan lanjut tidak dijabarkan sebagai kebutuhan inti MVP dalam PRD. |

## Kebutuhan Fungsional (PRD)

| Kode | Fitur | Kriteria utama |
| --- | --- | --- |
| **FR-01** | Dashboard | Ringkasan saldo, pemasukan, pengeluaran, dan transaksi terbaru diperbarui setelah perubahan transaksi. |
| **FR-02** | Tambah transaksi | Nama wajib; nominal angka positif; jenis transaksi dipilih; input tidak valid menampilkan pesan. |
| **FR-03** | Daftar transaksi | Semua transaksi ditampilkan, dengan pembeda visual pemasukan dan pengeluaran. |
| **FR-04** | Edit transaksi | Form berisi nilai sebelumnya, lalu perubahan disimpan dan ringkasan diperbarui. |
| **FR-05** | Hapus transaksi | Ada konfirmasi, pengguna dapat membatalkan, dan saldo diperbarui setelah penghapusan. |
| **FR-06** | Ringkasan keuangan | **Saldo = total pemasukan − total pengeluaran.** |

### Penyimpanan Data
Sesuai PRD, penyimpanan menggunakan **SQLite** dengan database `money_tracker.db` dan tabel `transactions`. Model transaksi memuat:
- `id` — identitas transaksi
- `title` — nama transaksi
- `type` — pemasukan atau pengeluaran
- `category` — kategori transaksi
- `amount` — nominal
- `date` — tanggal transaksi
- `note` — catatan opsional

## Struktur Project
```text
lib/
├── main.dart
├── models/          # Model transaksi
├── pages/           # Halaman aplikasi
├── widgets/         # Komponen UI yang dapat digunakan ulang
├── database/        # Pengelolaan database SQLite
└── repositories/    # Penghubung UI dan database
```
## Referensi
- *Struktur Widget* — materi praktikum Flutter, termasuk Modul 1 (Project Setup) dan Modul 2 (Dashboard UI).
- *PRD Money Tracker*, versi 1.0 — kebutuhan aplikasi dan skenario pengujian.
- Roadmap latihan Money Tracker — 8 modul praktikum.

