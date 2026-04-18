---

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

## 👤 Informasi Mahasiswa
| Identitas | Keterangan |
|---|---|
| **Nama** | Nur Alifia Rustan |
| **NIM** | 1202230008 |
| **Mata Kuliah** | Aplikasi Perangkat Bergerak (APB) |

## 📙 Gambaran Tugas
Pada tugas ini, sebuah integrasi **local notification** dibangun di dalam kerangka aplikasi Flutter dengan memanfaatkan direktori package `flutter_local_notifications`. Aplikasi ini menyediakan `FloatingActionButton` (+) yang, saat diklik, akan memicu kemunculan push notification pada layar perangkat. Notifikasi ini dirancang secara dinamis untuk menampilkan jam, menit, dan detik yang tepat (dalam format **HH:MM:SS**) sesuai waktu penekanan tombol. Sebagai tambahan fitur visual, aplikasi ini juga menampilkan sebuah banner notifikasi sementara (*in-app*) beserta daftar riwayat seluruh notifikasi yang berhasil dipanggil di layar utama.

## 🛠️ Konsep Implementasi Utama
**Package `flutter_local_notifications`**
Perangkat lunak ini mengintegrasikan notifikasi lokal yang bekerja secara mandiri tanpa membutuhkan server eksternal. Tahapan dasarnya meliputi persiapan awal `FlutterLocalNotificationsPlugin` di metode `main()`. Setelah icon untuk Android diset via `AndroidInitializationSettings`, aplikasi dapat mengeksekusi metode `show()` kapan saja untuk meneruskan notifikasi secara global ke antarmuka sistem operasi mobile (status bar).

**Pengaturan Channel ID (Android)**
Pada versi Android 8.0 ke atas, sistem OS mewajibkan setiap bentuk notifikasi terhubung dengan apa yang disebut sebagai *channel*. Menggunakan objek `AndroidNotificationDetails`, parameter penting seperti nama channel, prioritas (`Priority.high`), dan signifikansi (`Importance.max`) dikonfigurasi. Kombinasi maksimal ini menjamin notifikasi selalu muncul pop-up secara instan (Heads-up).

**Manipulasi Waktu & String**
Nilai waktu absolut ditarik menggunakan kelas `DateTime.now()`. Agar tampilan waktu tetap standar dan rapi di semua situasi, metode `padLeft(2, '0')` diinjeksikan dalam format waktu, memastikan setiap digit angka di bawah 10 akan otomatis ditambahkan nol di depannya (contoh: 1 menjadi 01), sehingga struktur finalnya mutlak `HH:MM:SS`.

**Banner In-App (AnimatedCrossFade)**
Transisi kemunculan notifikasi pop-up di dalam aplikasi *(in-app banner)* dihidupkan melalui widget `AnimatedCrossFade`. Komponen interaktif ini memudahkan proses transisi yang mulus antara elemen kosong kosong dan kontainer banner. Widget bereaksi spontan terhadap state aplikasi, dan ditarik kembali *(hide)* secara otomatis dengan fungsi bawaan `Future.delayed` setelah durasi 4 detik.

## 🔄 Pemetaan Alur Notifikasi
```mermaid
flowchart TD
    Start([🟢 Klik Tombol FAB]) --> GetTime[ Tentukan waktu instan dengan DateTime.now]
    GetTime --> Formatting[ Lakukan format string ke model HH:MM:SS]
    Formatting --> Config[ Persiapkan detail prioritas via AndroidNotificationDetails]
    Config --> PushAction[ Trigger `pluginNotifikasi.show()` pada plugin UI]
    PushAction --> SystemTray[ Notifikasi muncul berdering di Status Bar OS]
    PushAction --> UpdateUI[ SetState menyimpan data & menyalakan In-App Banner]
    UpdateUI --> FadeUI[ Banner notifikasi di-render oleh AnimatedCrossFade]
    FadeUI --> TimerOff[ Fitur Future.delayed memudarkan banner 4 detik kedepan]

    style Start fill:#4839EB,color:#fff,stroke:#3b2fc4
    style SystemTray fill:#1E88E5,color:#fff,stroke:#1565C0
    style FadeUI fill:#00ACC1,color:#fff,stroke:#00838F
