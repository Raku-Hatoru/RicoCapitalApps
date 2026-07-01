# Dokumentasi Arsitektur Kode: RicoCapital Apps

Berkas ini dibuat untuk memberikan penjelasan komprehensif mengenai struktur kode di folder `lib/` serta konfigurasi dependensi dan aset di berkas `pubspec.yaml`.

---

## 1. Struktur Folder `lib/`

Folder `lib` dirancang secara modular dan terstruktur agar memisahkan antara data global, komponen UI reusable, model data, dan halaman-halaman aplikasi.

```
lib/
├── main.dart                  # Entry point & Navigasi Utama (AppShell)
├── app_constants.dart         # Konstanta Aplikasi (Warna, Spacing, Teks, & Kurikulum)
├── app_theme.dart             # Konfigurasi Tema (Dark Theme)
├── app_widgets.dart           # Komponen UI Reusable (Header, Cards, Buttons, dll.)
├── models/
│   └── academy_module.dart    # Model Data untuk Materi Kurikulum
└── pages/
    ├── home_page.dart         # Halaman Utama (Hero, Fitur, Paket Langganan, dll.)
    ├── academy_page.dart      # Halaman Academy (Timeline Kurikulum)
    └── profile_page.dart      # Halaman Profil User
```

### Penjelasan Detil Berkas `lib/`:

*   **`main.dart`**
    *   **Peran**: Titik masuk utama aplikasi (`main()`) dan menjalankan `MyApp`.
    *   **AppShell**: Kelas `AppShell` bertindak sebagai pembungkus utama (*Shell*) navigasi yang mengatur tab atas (`Home`, `Academy`, `Profile`, `Package`) serta navigasi bawah (`Beranda`, `Modul`, `RicoAI`).
    *   **Sinkronisasi Navigasi**: Mengelola state `_scrollToPricingOnHome` untuk menjembatani perpindahan tab dari `AcademyPage` kembali ke halaman `HomePage` dan langsung menggulir ke bagian harga/langganan secara halus.

*   **`app_constants.dart`**
    *   **Peran**: Menyimpan seluruh konfigurasi global secara terpusat agar mudah diubah.
    *   **`AppStrings`**: Teks aplikasi, label tombol, teks statis, dan deskripsi sinyal.
    *   **`AppColors`**: Skema warna aplikasi (Web Black/Red Theme dan Profile Purple Theme).
    *   **`AppFontSizes` & `AppSpacing` & `AppRadius`**: Token desain untuk ukuran font, margin/padding, dan radius sudut border.
    *   **`AppCurriculum`**: Menampung 11 data materi kurikulum statis (Modul 1 hingga 11) lengkap dengan level, durasi, gambar, dan status terkunci.

*   **`app_theme.dart`**
    *   **Peran**: Menyediakan konfigurasi `ThemeData.dark()` kustom dengan font keluarga `Poppins` sebagai standar tipografi global aplikasi.

*   **`app_widgets.dart`**
    *   **Peran**: Wadah komponen visual terstandardisasi untuk menjaga konsistensi UI.
    *   **Komponen**:
        *   `AppGradientBackground`: Wrapper latar belakang dengan gradient halus.
        *   `AppHeader`: Header atas berisi logo RicoCapital dan tombol Login.
        *   `AppTabBar` & `AppBottomNavBar`: Navigasi tab atas dan navigasi bar bawah.
        *   `AppPrimaryButton`: Tombol utama dengan opsi warna solid atau gradient.
        *   `SectionTitle` & `PlaceholderBox`: Utilitas judul section dan placeholder kotak.

*   **`models/academy_module.dart`**
    *   **Peran**: Kelas cetak biru data `AcademyModule` yang menampung atribut materi seperti `id`, `title`, `description`, `imageUrl`, `duration`, `level`, dan `isLocked`. Menyediakan metode factory `fromJson` dan `toJson` untuk kemudahan migrasi integrasi API di masa mendatang.

*   **`lib/widgets/auto_scroll_ticker.dart`** *(Baru)*
    *   **Peran**: Widget carousel horizontal yang berputar secara otomatis tanpa batas secara seamless (*seamless infinite loop*).
    *   **Mekanisme**: Menggunakan trik triplikasi item (`children * 3`) untuk menciptakan ilusi tanpa batas. Animasi dikontrol oleh `AnimationController` sebagai driver frame rate (60 FPS) kustom yang mengubah offset `ScrollController` secara bertahap.
    *   **Interaksi**:
        *   **Hold-to-Pause**: Menahan scroll otomatis saat pengguna menekan pointer (`onPointerDown`) dan melanjutkannya kembali saat dilepas.
        *   **Manual Scroll**: Mendukung swipe manual, dan menyinkronkan posisi offset baru dengan mulus setelah aksi swipe berakhir (`ScrollEndNotification`).

*   **`pages/home_page.dart`**
    *   **Peran**: Halaman utama landing page yang dinamis. Memuat Hero Section, daftar kartu keunggulan (`WebFeatureCard`), testimoni video, tangkapan layar discord eksklusif, serta daftar paket berlangganan (Ethereum & Bitcoin).
    *   **Peningkatan Baru**:
        *   **Inline YouTube Testimonial**: Mengintegrasikan paket `youtube_player_iframe` untuk memutar video testimonial secara native dalam rasio 16:9 tanpa membuka aplikasi eksternal atau tab browser baru.
        *   **Center-Snapping Magnify Slider**: Komponen `_TestimonialImageSlider` menggunakan formula jarak ternormalisasi terhadap tengah viewport untuk memperbesar gambar yang berada di posisi tengah secara dinamis (*magnify effect*), lengkap dengan snapping otomatis ke gambar terdekat.
        *   **Auto-Scroll Tickers**: Mengintegrasikan `AutoScrollTicker` di bagian "BELAJAR TRADING" dan bagian bawah "SUPPORTED BY".
        *   **Staggered Sponsor Grid**: Mengatur grid sponsor static "SUPPORTED BY" secara brick-wall yang responsif (pola 3+2 untuk desktop/tablet, dan pola 2-2-1 untuk layar mobile).
    *   **Scroll Controller**: Mendeteksi parameter `scrollToPricing` dan memicu animasi gulir ke target widget menggunakan `GlobalKey` setelah frame selesai digambar.

*   **`pages/academy_page.dart`** *(Baru)*
    *   **Peran**: Menampilkan daftar materi kurikulum dalam bentuk lini masa (Timeline) vertikal.
    *   **Timeline Layout**: Menggunakan layout baris (`Row`) dengan garis gradient vertikal dan badge bernomor sirkular di sebelah kiri, disandingkan dengan kartu materi di sebelah kanan.
    *   **Modul Premium (Locked)**: Modul ke-11 dibatasi secara visual menggunakan filter blur (`BackdropFilter`) dan grayscale semi-transparan, menampilkan ikon gembok emas dan tombol "Unlock Now" untuk mengajak pengguna berlangganan.

*   **`pages/profile_page.dart`**
    *   **Peran**: Halaman profil pengguna yang bersih, menampilkan informasi kartu paket aktif dan daftar navigasi menu akun.

---

## 2. Analisis `pubspec.yaml`

Berkas `pubspec.yaml` digunakan untuk mendefinisikan identitas proyek, sdk pendukung, dependensi pihak ketiga, serta manajemen aset (gambar & font).

### Bagian Penting di `pubspec.yaml`:

```yaml
name: RicoCapital
description: "A new Flutter project."
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ^3.12.2
```
*   **`name` & `publish_to`**: Mengidentifikasi proyek bernama `RicoCapital` dan mencegah penerbitan tidak sengaja ke pub.dev karena ini adalah proyek privat.
*   **`sdk`**: Mendukung kompilasi dengan versi Dart SDK minimal `3.12.2`.

### Dependensi (`dependencies` & `dev_dependencies`):
*   **`youtube_player_iframe`**: Library pemutar video YouTube inline menggunakan elemen iframe HTML5. Sangat hemat memori dan sepenuhnya terisolasi secara web.
*   **`cupertino_icons`**: Ikon gaya iOS bawaan dari Flutter.
*   **`flutter_launcher_icons`**: Utilitas untuk menghasilkan ikon launcher aplikasi Android dan iOS secara otomatis menggunakan gambar sumber yang terletak di `assets/images/logo.png`.
*   **`rename_app`**: Digunakan untuk mengganti nama aplikasi Flutter dengan mudah secara lintas-platform.
*   **`flutter_lints`**: Menerapkan aturan analisis statis untuk menjamin kerapian kode sesuai pedoman komunitas Flutter.

### Pengaturan Aset & Font:
*   **Aset**: Menambahkan jalur berkas `assets/images/logo.png` agar dapat diakses dari dalam kode Dart.
*   **Fonts**:
    *   **Poppins**: Didaftarkan sebagai font keluarga utama dengan empat variasi ketebalan berkas (`Regular`, `Medium` (500), `SemiBold` (600), `Bold` (700)) untuk mendukung visual teks yang tajam dan modern.
    *   **JetBrainsMono**: Didaftarkan untuk mendukung teks monospaced.

---

## 3. Alur Kerja Navigasi Lintas Tab (Academy ke Pricing)

Untuk memberikan user experience yang mulus, alur navigasi dari tombol kurikulum ke pembelian paket berlangganan dirancang sebagai berikut:

```mermaid
sequenceDiagram
    participant AP as AcademyPage (Tab 1)
    participant AS as AppShell (State)
    participant HP as HomePage (Tab 0)

    AP->>AP: Pengguna menekan "Learn More" / "Unlock Now"
    AP->>AS: Trigger callback onNavigateToPricing()
    Note over AS: Set state _tabIndex = 0 (Home)<br/>dan _scrollToPricingOnHome = true
    AS->>HP: Rebuild HomePage dengan parameter scrollToPricing = true
    Note over HP: didUpdateWidget() mendeteksi perubahan parameter
    HP->>HP: Memicu Scrollable.ensureVisible(_pricingKey) di frame berikutnya
    HP->>AS: Panggil onScrollCompleted() untuk reset state _scrollToPricingOnHome menjadi false
```

Desain ini memastikan pengguna tidak terus menerus ter-scroll otomatis ke bawah ketika mereka berpindah tab kembali ke halaman Home secara manual nantinya.
