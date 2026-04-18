---

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

## 👤 Identitas Mahasiswa

| Informasi | Keterangan |
|---|---|
| **Nama Lengkap** | Nur Alifia Rustan |
| **NIM** | 1202230008 |
| **Mata Kuliah** | Aplikasi Perangkat Bergerak (APB) |

---

## 📙 Deskripsi Tugas

Tugas ini berfokus pada perancangan fitur **local notification** di dalam ekosistem Flutter dengan memanfaatkan *package* `flutter_local_notifications`. Program ini menampilkan sebuah tombol melayang (`FloatingActionButton`). Ketika tombol tersebut ditekan, sistem secara otomatis akan mendorong sebuah notifikasi perangkat (status bar) yang menginformasikan waktu spesifik penekanan tombol dengan format jam, menit, dan detik (**HH:MM:SS**). Selain notifikasi bawaan sistem OS, implementasi tugas ini juga divisualisasikan secara langsung di dalam layar utama melalui spanduk notifikasi sementara (In-App Banner) serta daftar rekam jejak (riwayat) seluruh notifikasi yang berhasil dikirim.

---

## 🧠 Konsep Dasar yang Dipelajari

**Implementasi flutter_local_notifications**
Berfungsi sebagai jembatan utama untuk men-trigger notifikasi native di iOS dan Android secara lokal tanpa campur tangan *backend* atau koneksi internet. Alur dasar pemakaiannya meliputi tahap inisialisasi awal melalui fungsi `initialize()`, pengaturan izin (permission) serta ikon, hingga eksekusi pemunculan pesan melalui metode `show()`.

**Channel ID dan AndroidNotificationDetails**
Untuk sistem operasi Android terbaru, OS memerlukan identitas jalur (channel) khusus bagi setiap kategori notifikasi. Melalui class `AndroidNotificationDetails`, kita mendaftarkan Channel ID unik beserta bobot prioritasnya (`Priority.high` dan `Importance.max`). Setelan bobot maksimum memungkinkan notifikasi segera muncul dari atas layar (Heads-up pop-up) dan bukan hanya sembunyi di laci notifikasi.

**Perekaman dan Manipulasi Waktu**
Pengambilan data waktu saat tombol ditekan dikelola menggunakan perintah `DateTime.now()`. Agar format waktunya presisi, rapi, dan konsisten menjadi dua digit (seperti `09:05:01` bukan `9:5:1`), logika `padLeft(2, '0')` diterapkan secara terstruktur untuk menambal angka nol di depan nominal angka satuan.

**Animasi Banner dengan AnimatedCrossFade**
Berbeda dari sekadar mengganti nilai True/False, widget `AnimatedCrossFade` menawarkan ilusi kemunculan yang cantik pada saat transisi kemunculan *banner*. Komponen ini menyesuaikan kondisi yang aktif (apakah banner harus sembunyi atau muncul). Widget ini juga ditopang oleh `Future.delayed` yang bertindak sebagai pewaktu mundur *(timer)* agar banner tersebut lipat/hilang secara sendirinya usai 4 detik tanpa perlu di-klik pengguna.

---

## 🔄 Alur Kerja Notifikasi

```mermaid
flowchart TD
    Mulai([🟢 Tombol FAB Ditekan]) --> AmbilWaktu[ Sistem Merekam DateTime.now]
    AmbilWaktu --> StylingWaktu[ Konversi String ke Format HH:MM:SS]
    StylingWaktu --> Spesifikasi[ Definisi Channel dan Bobot Prioritas OS]
    Spesifikasi --> TembakNotif[ Menjalankan fungsi plugin show]
    TembakNotif --> SistemOS[ Notifikasi OS Bunyi di Status Bar]
    TembakNotif --> RenderUI[ SetState Memperbarui List Riwayat]
    RenderUI --> PopUpBanner[ Banner In-App Muncul via CrossFade]
    PopUpBanner --> Selesai[ Future.delayed Menyembunyikan Banner]

    style Mulai fill:#4839EB,color:#fff,stroke:#3b2fc4
    style SistemOS fill:#1E88E5,color:#fff,stroke:#1565C0
    style PopUpBanner fill:#00ACC1,color:#fff,stroke:#00838F

## 🔄 Tampilan
<img width="421" height="816" alt="Screenshot 2026-04-18 151104" src="https://github.com/user-attachments/assets/4cf028e8-a30e-42d9-8c10-0051ea7c64d4" />

