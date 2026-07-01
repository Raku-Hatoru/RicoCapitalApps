import 'package:flutter/material.dart';
import '../app_constants.dart';

/// ============================================================
/// PROFILE PAGE — Halaman profil user RicoCapital
/// Dipindahkan dari main.dart agar terstruktur
/// ============================================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- PROFIL USER (Avatar & Nama) ---
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.lg,
            top: AppSpacing.xl3,
            bottom: AppSpacing.xl,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Image.asset(
                    AppImages.logo,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md + 3),
              const Text(
                AppStrings.profileName,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppFontSizes.xl4,
                  fontFamily: AppFonts.display,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // --- KARTU PAKET PREMIUM ---
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.paketPremium,
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppFontSizes.xl,
                    fontFamily: AppFonts.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                const Text(
                  AppStrings.paketDaysLeft,
                  style: TextStyle(
                    color: AppColors.textWhite70,
                    fontSize: AppFontSizes.base,
                    fontFamily: AppFonts.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () {},
                    child: const Text(
                      AppStrings.btnPerpanjang,
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppFontSizes.md,
                        fontFamily: AppFonts.primary,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl2 + 3),

        // --- DAFTAR MENU OPSI ---
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            children: [
              _buildMenuItem(AppStrings.menuPassword),
              _buildMenuItem(AppStrings.menuHelp),
              _buildMenuItem(AppStrings.menuTerms),
              _buildMenuItem(AppStrings.menuPrivacy),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.base - 2),
      child: GestureDetector(
        onTap: () {},
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: AppFontSizes.md,
            fontFamily: AppFonts.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
