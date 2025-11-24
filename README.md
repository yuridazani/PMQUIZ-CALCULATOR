# Royal Calculator 🧮

**Nama:** Yurida Zani  
**NIM:** 221080200001

---

### Tampilan Aplikasi
*(Simpan screenshot kalkulator kamu di folder proyek, lalu ganti teks di bawah ini dengan nama filenya)*

![Tampilan Kalkulator](assets/screenshot_kalkulator.png)

---

### Penjelasan Singkat Kode

Aplikasi ini menggabungkan dua cara pengelolaan state:

**1. Provider (Untuk Logika Hitung)**
Saya pakai `Provider` untuk mengurus semua logika matematika (angka input, operator, dan hasil).
* **Tujuannya:** Biar logika hitung-hitungannya pisah dari urusan tampilan. Jadi kalau mau nambah rumus, tinggal edit di `calculator_provider.dart` tanpa mengacak-acak halaman UI-nya.

**2. SetState (Untuk Tampilan Lokal)**
Saya pakai `setState` khusus untuk tombol "Scientific Mode".
* **Tujuannya:** Karena fitur ini cuma mengubah tampilan tombol (UI lokal) dan tidak mempengaruhi hasil hitungan matematika, jadi pakai `setState` sudah cukup dan lebih ringkas.