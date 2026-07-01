import 'package:flutter/material.dart';
import 'app_constants.dart';

// ─────────────────────────────────────────────────────────────
// 1. GRADIENT BACKGROUND WRAPPER
// ─────────────────────────────────────────────────────────────
class AppGradientBackground extends StatelessWidget {
  final Widget child;
  final VoidCallback? onLoginTap;
  final List<Color>? colors;

  const AppGradientBackground({
    super.key,
    required this.child,
    this.colors,
    this.onLoginTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors ?? [
            AppColors.bgGradientTop,
            AppColors.bgGradientMid,
            AppColors.bgGradientBottom,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: child,
    );
  }
}
// ─────────────────────────────────────────────────────────────
// 2. APP HEADER (Logo + AppName + Login Button)
// ─────────────────────────────────────────────────────────────
class AppHeader extends StatelessWidget {
  final VoidCallback? onLoginTap;

  const AppHeader({super.key, this.onLoginTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          // Logo
          Image.asset(
            AppImages.logo,
            width: 30,
            height: 30,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.currency_bitcoin,
                color: AppColors.textWhite,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // App name
          const Text(
            AppStrings.appName,
            style: TextStyle(
              color: AppColors.textWhite70,
              fontSize: AppFontSizes.md,
              fontFamily: AppFonts.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          // Login Button
          GestureDetector(
            onTap: onLoginTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.base,
                vertical: AppSpacing.xs + 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Text(
                AppStrings.btnLogin,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppFontSizes.sm,
                  fontFamily: AppFonts.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 3. TAB NAVIGATION BAR (Home | Academy | Profile | Package)
// ─────────────────────────────────────────────────────────────
class AppTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTabChanged;

  const AppTabBar({
    super.key,
    this.currentIndex = 0,
    this.onTabChanged,
  });

  static const List<String> _tabs = [
    AppStrings.navHome,
    AppStrings.navAcademy,
    AppStrings.navProfile,
    AppStrings.navPackage,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      padding: const EdgeInsets.all(AppSpacing.xs - 1),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.cardBorder, width: 1),
      ),
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final isActive = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged?.call(i),
              child: AnimatedContainer(
                duration: AppDurations.fast,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 2),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.tabActive : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                alignment: Alignment.center,
                child: Text(
                  _tabs[i],
                  style: TextStyle(
                    color: isActive
                        ? AppColors.textWhite
                        : AppColors.textWhite54,
                    fontSize: AppFontSizes.sm,
                    fontFamily: AppFonts.primary,
                    fontWeight:
                    isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 4. BOTTOM NAVIGATION BAR
// ─────────────────────────────────────────────────────────────
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const AppBottomNavBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: AppColors.bottomNavBg,
      selectedItemColor: AppColors.bottomNavActive,
      unselectedItemColor: AppColors.bottomNavInactive,
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: AppStrings.bottomBeranda,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chrome_reader_mode_outlined),
          activeIcon: Icon(Icons.chrome_reader_mode),
          label: AppStrings.bottomModul,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          activeIcon: Icon(Icons.chat_bubble),
          label: AppStrings.bottomRicoAI,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 5. MODUL EBOOK CARD (Grid Item)
// ─────────────────────────────────────────────────────────────
class ModulEbookCard extends StatelessWidget {
  final String title;
  final String? imagePath;
  final VoidCallback? onTap;

  const ModulEbookCard({
    super.key,
    this.title = AppStrings.sectionModulEbook,
    this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardModul,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.cardBorder, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppRadius.md),
                ),
                child: imagePath != null
                    ? Image.asset(
                  imagePath!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _placeholderThumbnail(),
                )
                    : _placeholderThumbnail(),
              ),
            ),
            // Label
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: const Center(
                      child: Text(
                        '1',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: AppFontSizes.xs,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: AppFontSizes.sm,
                      fontFamily: AppFonts.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholderThumbnail() {
    return Container(
      color: AppColors.cardBorder,
      child: const Center(
        child: Icon(Icons.menu_book,
            color: AppColors.textWhite54, size: 32),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 6. SIGNAL / INFO CARD (Merah)
// ─────────────────────────────────────────────────────────────
class SignalCard extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const SignalCard({
    super.key,
    this.text = AppStrings.signalText1,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.cardSignal,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ikon notifikasi / sinyal
            Container(
              width: 20,
              height: 20,
              margin: const EdgeInsets.only(
                  right: AppSpacing.sm, top: AppSpacing.xs / 2),
              decoration: const BoxDecoration(
                color: AppColors.textWhite,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  '!',
                  style: TextStyle(
                    color: AppColors.cardSignal,
                    fontSize: AppFontSizes.sm,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Teks sinyal
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppFontSizes.sm,
                  fontFamily: AppFonts.primary,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 7. PRIMARY CTA BUTTON (Oval / Pill)
// ─────────────────────────────────────────────────────────────
class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color? textColor;
  final double? width;

  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.backgroundColor,
    this.gradient,
    this.textColor,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl2,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: gradient == null ? (backgroundColor ?? AppColors.primary) : null,
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textColor ?? AppColors.textWhite,
            fontSize: AppFontSizes.md,
            fontFamily: AppFonts.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 8. SECTION TITLE WIDGET
// ─────────────────────────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String text;
  final TextAlign align;
  final double? fontSize;

  const SectionTitle({
    super.key,
    required this.text,
    this.align = TextAlign.left,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        color: AppColors.textWhite,
        fontSize: fontSize ?? AppFontSizes.lg,
        fontFamily: AppFonts.display,
        fontWeight: FontWeight.bold,
        height: 1.4,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 9. GREY PLACEHOLDER BOX (untuk area belum ada konten/gambar)
// ─────────────────────────────────────────────────────────────
class PlaceholderBox extends StatelessWidget {
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  const PlaceholderBox({
    super.key,
    this.height,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: borderRadius ??
            BorderRadius.circular(AppRadius.md),
      ),
    );
  }
}