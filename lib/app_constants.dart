import 'dart:ui';
import 'models/academy_module.dart';

/// ============================================================
/// APP CONSTANTS — RicoCapital
/// Semua nilai konfigurasi aplikasi dipusatkan di sini.
/// Ubah nilai di sini untuk update tampilan di seluruh app.
/// ============================================================

// ─── NAMA & IDENTITAS APLIKASI ───────────────────────────────
class AppStrings {
  AppStrings._();

  static const String appName        = 'RicoCapital';
  static const String appTagline     = 'Edukasi Crypto Eksklusif\nuntuk Mereka yang Siap';
  static const String appTaglineAccent = 'Profit Konsisten';

  // Navigasi utama (Tab Bar)
  static const String navHome        = 'Home';
  static const String navAcademy     = 'Academy';
  static const String navProfile     = 'Profile';
  static const String navPackage     = 'Package';

  // Bottom Navigation
  static const String bottomBeranda  = 'Beranda';
  static const String bottomModul    = 'Modul';
  static const String bottomRicoAI  = 'RicoAI';

  // Tombol
  static const String btnLogin       = 'Login';
  static const String btnTakeAction  = 'Take Action';
  static const String btnJoinUs      = 'Join Us';
  static const String btnPerpanjang  = 'Perpanjang';

  // Section Titles
  static const String sectionModulEbook   = 'Modul Ebook';
  static const String sectionTestimoni    = 'KATA MEREKA YANG SUDAH BERGABUNG';
  static const String sectionBelajar      = 'BELAJAR TRADING FUTURE DAN\nCRYPTO BERSAMA RICOCAPITAL';
  static const String sectionFounder      = 'AKSES KE INFORMASI\nDARI PARA FOUNDER\nMENGENAI KONDISI\nMARKET SECARA\nREAL-TIME.';
  static const String sectionIkutiKami    = 'IKUTI KAMI';

  // CTA Section
  static const String ctaTitle       = 'Mulai dan Hasilkan 100 Juta Pertama\nDari Cryptocurrency';

  // Sinyal/Info teks (placeholder — ganti dari API)
  static const String signalText1 =
      'Rico jelek menghadirkan riset pasar dan sinyal trading untuk '
      'membantu kalian yang ingin langsung merasakan peluang profit di '
      'market crypto. Dengan historis winrate di atas 85% setiap bulannya, '
      'sinyal ini dirancang untuk membimbing kalian meraih profit yang '
      'konsisten dan terukur.';
  static const String signalText2 =
      'Ricocapital menghadirkan riset pasar dan sinyal trading untuk '
      'membantu kalian yang ingin langsung merasakan peluang profit di '
      'market crypto. Dengan historis winrate di atas 85% setiap bulannya, '
      'sinyal ini dirancang untuk membimbing kalian meraih profit yang '
      'konsisten dan terukur.';
  static const String signalText3 =
      'lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do '
      'eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad '
      'minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip '
      'ex ea commodo consequat. Duis aute irure dolor in reprehenderit in '
      'konsisten dan terukur.';

  // Profile page
  static const String profileName    = 'Rico';
  static const String paketPremium   = 'Paket Premium';
  static const String paketDaysLeft  = '30 Days Left';
  static const String menuPassword   = 'Password';
  static const String menuHelp       = 'Help Center';
  static const String menuTerms      = 'Terms of Use';
  static const String menuPrivacy    = 'Privacy Policy';
}

// ─── WARNA ───────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Background gradient (Default/Profile Purple Theme)
  static const Color profileGradientTop    = Color(0xFF5A006A); // Ungu tua atas
  static const Color profileGradientMid    = Color(0xFF1F002A); // Ungu gelap tengah
  static const Color profileGradientBottom = Color(0xFF0F0015); // Hampir hitam bawah

  // Background gradient (Web/Home Black Theme)
  static const Color webGradientTop        = Color(0xFF000000); // Hitam murni atas
  static const Color webGradientMid        = Color(0xFF090314); // Hitam dengan bayangan ungu tengah
  static const Color webGradientBottom     = Color(0xFF000000); // Hitam murni bawah

  // Legacy bg colors (transparent for compatibility if needed)
  static const Color bgGradientTop    = Color(0x00000000);
  static const Color bgGradientMid    = Color(0x00000000);
  static const Color bgGradientBottom = Color(0x00000000);

  // Primary Colors (Web / Home)
  static const Color primary          = Color(0xFFE53935); // Merah utama
  static const Color primaryDark      = Color(0xFFB71C1C); // Merah gelap
  static const Color primaryLight     = Color(0xFFFF5252); // Merah terang/aksen
  static const Color webRed           = Color(0xFFE53E3E); // Web Red Accent

  // Accent & Glow Colors
  static const Color accentPurple     = Color(0xFF9C27B0); // Ungu aksen
  static const Color accentGold       = Color(0xFFFFD700); // Emas (sosmed button)
  static const Color webOrangeStart   = Color(0xFFD97706); // Amber/Yellow 600
  static const Color webOrangeEnd     = Color(0xFFEA580C); // Orange 600

  // Teks
  static const Color textWhite        = Color(0xFFFFFFFF);
  static const Color textWhite70      = Color(0xB3FFFFFF); // 70% opacity
  static const Color textWhite54      = Color(0x8AFFFFFF); // 54% opacity
  static const Color textWhite30      = Color(0x4DFFFFFF); // 30% opacity
  static const Color textRed          = Color(0xFFE53935);

  // Card / Surface Colors
  static const Color cardDark         = Color(0xFF130922); // Card gelap dengan tint ungu
  static const Color cardBorder       = Color(0xFF2C164D); // Border kartu tipis
  static const Color cardSignal       = Color(0xFFB71C1C); // Background sinyal merah
  static const Color cardModul        = Color(0xFF1E1E1E); // Kartu modul gelap

  // Tab bar
  static const Color tabActive        = Color(0xFFE53935); // Tab aktif
  static const Color tabInactive      = Color(0xFF130922); // Tab tidak aktif

  // Divider
  static const Color divider          = Color(0x1FFFFFFF); // white12

  // Bottom nav
  static const Color bottomNavBg     = Color(0xFF0A0512);
  static const Color bottomNavActive = Color(0xFFFF5252);
  static const Color bottomNavInactive= Color(0x8AFFFFFF);
}

// ─── FONT SIZES ──────────────────────────────────────────────
class AppFontSizes {
  AppFontSizes._();

  static const double xs    = 10.0;
  static const double sm    = 12.0;
  static const double base  = 14.0;
  static const double md    = 16.0;
  static const double lg    = 18.0;
  static const double xl    = 20.0;
  static const double xl2   = 24.0;
  static const double xl3   = 28.0;
  static const double xl4   = 32.0;
}

// ─── FONT FAMILY ─────────────────────────────────────────────
class AppFonts {
  AppFonts._();

  /// Ganti nilai ini jika ingin mengganti font seluruh aplikasi.
  /// Pastikan font sudah didaftarkan di pubspec.yaml.
  static const String primary = 'Poppins';   // Font utama
  static const String display = 'Poppins';   // Font heading/display
}

// ─── SPACING / RADIUS ────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs    = 4.0;
  static const double sm    = 8.0;
  static const double md    = 12.0;
  static const double base  = 16.0;
  static const double lg    = 20.0;
  static const double xl    = 24.0;
  static const double xl2   = 32.0;
  static const double xl3   = 40.0;
}

class AppRadius {
  AppRadius._();

  static const double sm    = 8.0;
  static const double md    = 12.0;
  static const double lg    = 16.0;
  static const double xl    = 20.0;
  static const double pill  = 100.0; // Fully rounded button
}

// ─── ASSETS — GAMBAR ─────────────────────────────────────────
class AppImages {
  AppImages._();

  static const String _base = 'assets/images/';

  static const String logo            = '${_base}logo.png';
  static const String logoWhite       = '${_base}logo_white.png';

  // Hero / Banner
  static const String heroBanner      = '${_base}hero_banner.png';

  // Modul Ebook thumbnails (ganti path sesuai asset sebenarnya)
  static const String modulEbook1     = '${_base}modul_ebook_1.png';
  static const String modulEbook2     = '${_base}modul_ebook_2.png';
  static const String modulEbook3     = '${_base}modul_ebook_3.png';
  static const String modulEbook4     = '${_base}modul_ebook_4.png';

  // Testimonial
  static const String testimoniPlaceholder = '${_base}testimoni_placeholder.png';

  // Founder / Info
  static const String founderImage    = '${_base}founder.png';

  // Avatar placeholder
  static const String avatarDefault   = '${_base}avatar_default.png';

  // Sosial media
  static const String iconTelegram    = '${_base}ic_telegram.png';
  static const String iconInstagram   = '${_base}ic_instagram.png';
  static const String iconYoutube     = '${_base}ic_youtube.png';
  static const String iconTiktok      = '${_base}ic_tiktok.png';
}

// ─── ASSETS — VIDEO ──────────────────────────────────────────
class AppVideos {
  AppVideos._();

  static const String _base = 'assets/videos/';

  static const String introVideo      = '${_base}intro.mp4';
  static const String tradingDemo     = '${_base}trading_demo.mp4';
}

// ─── ASSETS — ICON (SVG/PNG custom) ─────────────────────────
class AppIcons {
  AppIcons._();

  static const String _base = 'assets/icons/';

  static const String iconHome        = '${_base}ic_home.svg';
  static const String iconModul       = '${_base}ic_modul.svg';
  static const String iconAI          = '${_base}ic_ai.svg';
  static const String iconNotif       = '${_base}ic_notif.svg';
  static const String iconSignal      = '${_base}ic_signal.svg';
}

// ─── URL / LINK EKSTERNAL ────────────────────────────────────
class AppLinks {
  AppLinks._();

  static const String telegramGroup   = 'https://t.me/ricocapital';
  static const String instagram       = 'https://instagram.com/ricocapital';
  static const String youtube         = 'https://www.youtube.com/@ricocapitaledu';
  static const String tiktok          = 'https://tiktok.com/@ricocapital';
  static const String website         = 'https://ricocapital.id';
}

// ─── DURASI ANIMASI ──────────────────────────────────────────
class AppDurations {
  AppDurations._();

  static const Duration fast    = Duration(milliseconds: 200);
  static const Duration normal  = Duration(milliseconds: 350);
  static const Duration slow    = Duration(milliseconds: 500);
}

// ─── YOUTUBE VIDEO CONFIG ────────────────────────────────────
/// Konfigurasi video YouTube untuk section testimonial.
/// Ganti videoId dengan ID video YouTube yang diinginkan.
class AppYouTube {
  AppYouTube._();

  /// ID Video YouTube (bagian setelah "v=" di URL).
  /// Contoh: URL https://www.youtube.com/watch?v=dQw4w9WgXcQ → ID: dQw4w9WgXcQ
  static const String testimonialVideoId = 'uCqy9_j5iFc&t=6s'; 
}

// ─── DATA TESTIMONIAL IMAGES ─────────────────────────────────
/// Daftar gambar testimonial untuk slider di section "KATA MEREKA".
/// Tambahkan URL gambar baru ke dalam list ini untuk menambah item slider.
/// Format: URL langsung ke file gambar (JPG/PNG).
class AppTestimonials {
  AppTestimonials._();

  static const List<String> imageUrls = [
    // ── Tambahkan gambar testimonial baru di sini ──
    'https://ricocapital.id/images/testimoni/testi6.jpg',
    'https://ricocapital.id/images/testimoni/testi2.jpg',
    'https://ricocapital.id/images/testimoni/testi1.jpg',
    'https://ricocapital.id/images/testimoni/testi5.jpg',
    // ── Contoh: 'https://ricocapital.id/images/testimoni/testi_baru.jpg', ──
  ];
}

// ─── DATA TICKER / INFINITE CAROUSEL ─────────────────────────
/// Daftar gambar untuk ticker otomatis (infinite carousel) di section
/// "BELAJAR TRADING" dan ticker lainnya.
/// Tambahkan URL gambar baru ke dalam list ini.
class AppTickerImages {
  AppTickerImages._();

  /// Gambar untuk section "BELAJAR TRADING FUTURE DAN CRYPTO"
  static const List<String> tradingTicker = [
    // ── Tambahkan URL gambar ticker trading di sini ──
    'https://ricocapital.id/images/testimoni/testi6.jpg',
    'https://ricocapital.id/images/testimoni/testi2.jpg',
    'https://ricocapital.id/images/testimoni/testi1.jpg',
    'https://ricocapital.id/images/testimoni/testi5.jpg',
    // ── Contoh: 'https://ricocapital.id/images/ticker/trading_1.png', ──
  ];

  /// Gambar/Logo untuk ticker "SUPPORTED BY" (Part 2 — Dynamic Slider)
  static const List<String> supportedByTicker = [
    // ── Tambahkan URL logo sponsor dinamis di sini ──
    'https://ricocapital.id/images/testimoni/testi6.jpg',
    'https://ricocapital.id/images/testimoni/testi2.jpg',
    'https://ricocapital.id/images/testimoni/testi1.jpg',
    'https://ricocapital.id/images/testimoni/testi5.jpg',
    // ── Contoh: 'https://ricocapital.id/images/sponsors/binance.png', ──
  ];
}

// ─── DATA SPONSOR GRID (STATIC) ──────────────────────────────
/// Daftar logo sponsor untuk grid statis "SUPPORTED BY" (Part 1).
/// Setiap entry berisi nama dan URL logo. Tambahkan entry baru untuk
/// menambah logo di grid.
class SponsorItem {
  final String name;
  final String? logoUrl; // null = tampilkan nama teks saja

  const SponsorItem({required this.name, this.logoUrl});
}

class AppSponsors {
  AppSponsors._();

  static const List<SponsorItem> gridSponsors = [
    // ── Row 1 (Top — 3 items) ──
    SponsorItem(name: 'Binance Labs'),   // ← Tambahkan logoUrl: 'https://...' nanti
    SponsorItem(name: 'Bloomberg'),
    SponsorItem(name: 'Bybit'),
    // ── Row 2 (Bottom — 2 items, centered) ──
    SponsorItem(name: 'CoinMarketCap'),
    SponsorItem(name: 'LunarCrush'),
  ];
}

// ─── DATA KURIKULUM ACADEMY ──────────────────────────────────
class AppCurriculum {
  AppCurriculum._();

  static const List<AcademyModule> modules = [
    AcademyModule(
      id: 1,
      title: "WHAT IS BLOCKCHAIN",
      description: "Blockchain adalah teknologi pencatatan informasi yang terdesentralisasi dan aman, di mana data transaksi disimpan dalam blok yang terhubung secara berurutan. Setiap blok mengandung informasi transaksi, timestamp, dan hash dari blok sebelumnya, membentuk rantai yang tidak dapat diubah. Dengan pendekatan desentralisasi, tidak ada pihak tunggal yang mengendalikan jaringan, sehingga meningkatkan keamanan dan mengurangi risiko penipuan.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur1.png",
      duration: "2 Weeks",
      level: "Beginner",
    ),
    AcademyModule(
      id: 2,
      title: "CRYPTOGRAPHY SYSTEM",
      description: "Sistem node dalam kriptografi, terutama dalam konteks blockchain, terdiri dari berbagai jenis node seperti full node, yang menyimpan salinan lengkap dari seluruh blockchain dan memverifikasi transaksi; light node, yang hanya menyimpan sebagian data dan bergantung pada full node untuk validasi; dan mining node, yang terlibat dalam proses penambangan untuk menambahkan blok baru ke rantai yang bersama sama berperan dalam memastikan keamanan, transparansi, dan keandalan transaksi.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur2.png",
      duration: "3 Weeks",
      level: "Intermediate",
    ),
    AcademyModule(
      id: 3,
      title: "WHAT IS BITCOIN CURRENCY",
      description: "Bitcoin adalah mata uang digital yang diciptakan pada 2009 oleh Satoshi Nakamoto Menggunakan teknologi blockchain, Bitcoin memungkinkan transaksi aman dan transparan tanpa otoritas pusat. Proses penambangan memvalidasi transaksi, dan total pasokan Bitcoin dibatasi hingga 21 juta koin, menjadikannya menarik sebagai investasi dan penyimpan nilai.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur3.png",
      duration: "4 Weeks",
      level: "Advanced",
    ),
    AcademyModule(
      id: 4,
      title: "ETHEREUM THE ALTCOIN",
      description: "Ethereum dikenal sebagai master altcoin karena menjadi altcoin terbesar dan paling berpengaruh di pasar kripto setelah Bitcoin. Ethereum menawarkan inovasi utama berupa smart contract, yaitu program otomatis yang berjalan di blockchain, memungkinkan pengembangan aplikasi terdesentralisasi (DApps). Platform ini mendukung berbagai ekosistem seperti keuangan terdesentralisasi (DeFi), token non-fungible (NFT), dan banyak proyek blockchain lainnya.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur4.png",
      duration: "3 Weeks",
      level: "Advanced",
    ),
    AcademyModule(
      id: 5,
      title: "WHAT IS P-O-S AND P-O-W",
      description: "Dalam Proof of Work, seperti yang digunakan oleh Bitcoin, penambang harus menyelesaikan masalah matematika yang rumit dengan menggunakan daya komputasi tinggi untuk memvalidasi transaksi. Proof of Stake lebih efisien dalam hal energi, karena menggantikan kebutuhan daya komputasi dengan sistem di mana validator dipilih berdasarkan jumlah cryptocurrency yang mereka \"stake\" atau pertaruhkan dalam jaringan.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur5.png",
      duration: "2 Weeks",
      level: "Intermediate",
    ),
    AcademyModule(
      id: 6,
      title: "WALLET AND EXCHANGE",
      description: "Wallet digunakan untuk menyimpan dan mengelola aset kripto secara aman melalui kunci privat, terdiri dari hot wallet yang terhubung internet dan lebih praktis, serta cold wallet yang offline dan lebih aman. Sementara itu, exchange adalah platform untuk membeli, menjual, dan memperdagangkan cryptocurrency, terbagi menjadi centralized exchange (CEX) yang dikelola oleh perusahaan dan decentralized exchange (DEX) yang berbasis peer-to-peer",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur6.png",
      duration: "4 Weeks",
      level: "Advanced",
    ),
    AcademyModule(
      id: 7,
      title: "COINS OTHER THAN BITCOIN",
      description: "Altcoin adalah istilah yang digunakan untuk menggambarkan semua cryptocurrency selain Bitcoin. Nama ini berasal dari gabungan \"alternative\" dan \"coin\". Altcoin mencakup berbagai jenis aset digital, seperti Ethereum yang mendukung smart contract, Ripple untuk transaksi lintas batas, dan stablecoin seperti USDT. Altcoin sering menawarkan inovasi seperti efisiensi transaksi, skalabilitas",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur7.png",
      duration: "5 Weeks",
      level: "Advanced",
    ),
    AcademyModule(
      id: 8,
      title: "NARATIVE COIN",
      description: "Narrative coin adalah jenis koin yang pergerakan harganya sangat dipengaruhi oleh narasi atau tren yang sedang populer di pasar, seperti AI, DeFi, GameFi, atau meme coin, di mana kekuatan utamanya bukan hanya pada teknologi atau fundamental, melainkan pada cerita yang dipercaya dan diikuti banyak orang sehingga mampu mendorong minat, adopsi, dan spekulasi; karena sifatnya yang sangat bergantung pada hype.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur8.png",
      duration: "2 Weeks",
      level: "Intermediate",
    ),
    AcademyModule(
      id: 9,
      title: "METODE SPOT MARKET",
      description: "Metode spot market adalah cara jual beli aset kripto secara langsung dengan harga pasar saat itu juga, artinya transaksi terjadi “on the spot” tanpa kontrak berjangka atau leverage. Dalam spot market, pembeli langsung memiliki aset kripto setelah membeli, dan penjual langsung menerima pembayaran sesuai harga yang disepakati di pasar. Jadi, metode ini sederhana karena hanya melibatkan pertukaran aset dan uang secara nyata.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur9.png",
      duration: "3 Weeks",
      level: "Expert",
    ),
    AcademyModule(
      id: 10,
      title: "METODE FUTURES MARKET",
      description: "Futures market dalam cryptocurrency adalah sistem perdagangan kontrak yang merepresentasikan harga aset kripto di masa depan, di mana trader tidak benar-benar memiliki aset tersebut, melainkan berspekulasi apakah harga akan naik melalui posisi *long* atau turun melalui posisi *short*. Cara ini memungkinkan keuntungan bahkan saat pasar turun, lebih fleksibel dibanding spot market, namun berisiko tinggi karena penggunaan leverage yang dapat melipatgandakan keuntungan sekaligus kerugian.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur10.png",
      duration: "2 Weeks",
      level: "Intermediate",
    ),
    AcademyModule(
      id: 11,
      title: "METODE FUTURES MARKET",
      description: "Futures market dalam cryptocurrency adalah sistem perdagangan kontrak yang merepresentasikan harga aset kripto di masa depan, di mana trader tidak benar-benar memiliki aset tersebut, melainkan berspekulasi apakah harga akan naik melalui posisi *long* or turun melalui posisi *short*. Cara ini memungkinkan keuntungan bahkan saat pasar turun, lebih fleksibel dibanding spot market, namun berisiko tinggi karena penggunaan leverage yang dapat melipatgandakan keuntungan sekaligus kerugian.",
      imageUrl: "https://www.ricocapital.id/images/curriculum/cur11.png",
      duration: "4 Weeks",
      level: "Expert",
      isLocked: true,
    ),
  ];
}