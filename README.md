# 📱 Kalkulator BMI Pro

Kalkulator BMI Pro adalah aplikasi mobile berbasis **Flutter** yang dirancang untuk membantu pengguna melacak dan menganalisis kesehatan tubuh secara komprehensif. Berbeda dengan kalkulator BMI standar, aplikasi ini dilengkapi dengan analisis komposisi tubuh tambahan seperti estimasi kadar lemak tubuh (*Body Fat*), kebutuhan kalori harian (*BMR* & *TDEE*), target air minum harian, hingga kalkulasi pembagian makronutrien harian.

---

## 🌟 Fitur Utama

- **Kalkulator Kesehatan All-in-One**:
  - **BMI (Body Mass Index)**: Menghitung indeks massa tubuh beserta status berat badan (Kurus, Normal, Overweight, Obesitas).
  - **Body Fat %**: Estimasi persentase lemak tubuh berdasarkan rumus klinis yang disesuaikan usia dan jenis kelamin.
  - **BMR (Basal Metabolic Rate)**: Kebutuhan energi dasar dalam keadaan istirahat.
  - **TDEE (Total Daily Energy Expenditure)**: Kebutuhan kalori harian disesuaikan dengan tingkat aktivitas fisik.
  - **Kebutuhan Air Harian**: Rekomendasi asupan hidrasi harian dalam liter.
  - **Target Berat Badan**: Perkiraan berat badan ideal dan selisih berat badan saat ini.
- **Rekomendasi Makronutrien**: Visualisasi diagram lingkaran (*Pie Chart*) interaktif untuk kebutuhan harian Protein, Karbohidrat, dan Lemak sesuai target kebugaran Anda.
- **Pilihan Aktivitas Harian**: Pilihan tingkat aktivitas mulai dari sangat santai hingga sangat aktif dengan penjelasan pendukung.
- **Tema Adaptif**: Dukungan penuh untuk *Light Mode* dan *Dark Mode* demi kenyamanan mata pengguna.
- **Desain UI Premium**: Antarmuka modern yang bersih, menggunakan Google Fonts Nunito Sans, kartu interaktif neumorfik, dan efek transisi animasi yang halus.

---

## 🛠️ Teknologi & Library

- **Core Framework**: Flutter (Dart)
- **Desain UI**: Material 3
- **Grafik & Chart**: `fl_chart` untuk visualisasi diagram makronutrien
- **Tipografi**: `google_fonts` (Nunito Sans)

---

## 📁 Struktur Kode Proyek

Struktur direktori kode utama dirapikan sebagai berikut:

```text
lib/
├── main.dart                 # Titik masuk utama aplikasi & konfigurasi tema global
├── pages/
│   ├── input_page.dart       # Form input data diri, metrik tubuh, dan aktivitas
│   └── result_page.dart      # Dashboard hasil analisis kesehatan & visualisasi grafik
└── utils/
    ├── health_calculator.dart # Logika perhitungan medis (BMI, Body Fat, BMR, TDEE, Macros)
    └── theme.dart            # Konfigurasi skema warna aplikasi
```

---

## ⚙️ Cara Menjalankan Proyek Secara Lokal

### Prasyarat
- Pastikan Anda sudah menginstal **Flutter SDK** (versi terbaru direkomendasikan).
- Emulator Android/iOS atau perangkat fisik yang terhubung untuk pengujian.

### Langkah-langkah
1. **Clone Repositori**:
   ```bash
   git clone https://github.com/USERNAME/kalkulator-kesehatan.git
   cd kalkulator-kesehatan
   ```

2. **Dapatkan Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Jalankan Aplikasi**:
   ```bash
   flutter run
   ```

---

## 📄 Lisensi
Proyek ini dilisensikan di bawah Lisensi MIT. Anda bebas menggunakan, memodifikasi, dan mendistribusikan kode ini untuk tujuan pembelajaran maupun komersial.
