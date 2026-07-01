import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_constants.dart';
import 'app_theme.dart';
import 'app_widgets.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/academy_page.dart';

void main() {
  runApp(const MyApp());
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.dark,
      scrollBehavior: MyCustomScrollBehavior(),
      home: const AppShell(),
    );
  }
}

/// ============================================================
/// APP SHELL — Mengatur navigasi tab atas & bottom nav
/// Menampilkan header, tab bar, dan konten halaman sesuai tab aktif
/// ============================================================
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tabIndex = 0;       // Index tab atas: Home=0, Academy=1, Profile=2, Package=3
  int _bottomNavIndex = 0; // Index bottom nav: Beranda=0, Modul=1, RicoAI=2
  bool _scrollToPricingOnHome = false;

  void _navigateToHomeAndScroll() {
    setState(() {
      _tabIndex = 0;
      _scrollToPricingOnHome = true;
    });
  }


  List<Color> _getGradientColors() {
    if (_tabIndex == 2) {
      // Profile Tab uses the Purple Theme
      return const [
        AppColors.profileGradientTop,
        AppColors.profileGradientMid,
        AppColors.profileGradientBottom,
      ];
    } else {
      // Home, Academy, and Package Tabs use the Black Web Theme
      return const [
        AppColors.webGradientTop,
        AppColors.webGradientMid,
        AppColors.webGradientBottom,
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        colors: _getGradientColors(),
        child: SafeArea(
          child: Column(
            children: [
              // ─── HEADER (Logo + Login) ───────────────────
              AppHeader(
                onLoginTap: () {
                  // TODO: Navigasi ke halaman login
                },
              ),
              const Divider(color: AppColors.divider, height: 1),

              // ─── TAB BAR (Home | Academy | Profile | Package) ───
              AppTabBar(
                currentIndex: _tabIndex,
                onTabChanged: (index) {
                  setState(() {
                    _tabIndex = index;
                  });
                },
              ),

              // ─── KONTEN HALAMAN BERDASARKAN TAB ─────────
              Expanded(
                child: _buildTabContent(),
              ),
            ],
          ),
        ),
      ),

      // ─── BOTTOM NAVIGATION BAR ──────────────────────
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_tabIndex) {
      case 0:
        return HomePage(
          scrollToPricing: _scrollToPricingOnHome,
          onScrollCompleted: () {
            setState(() {
              _scrollToPricingOnHome = false;
            });
          },
        );
      case 1:
        return AcademyPage(
          onNavigateToPricing: _navigateToHomeAndScroll,
        );
      case 2:
        return const ProfilePage();
      case 3:
        // Package — placeholder untuk saat ini
        return const Center(
          child: Text(
            'Package',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppFontSizes.xl,
              fontFamily: AppFonts.primary,
            ),
          ),
        );
      default:
        return HomePage(
          scrollToPricing: _scrollToPricingOnHome,
          onScrollCompleted: () {
            setState(() {
              _scrollToPricingOnHome = false;
            });
          },
        );
    }
  }
}
