// ═══════════════════════════════════════════════════════════════
// lib/screens/splash_screen.dart
// Écran de bienvenue avec bouton "Accéder au catalogue"
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:plantes/theme/app_colors.dart';
import 'catalogue_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    // Animation d'entrée : fade + slide vers le haut
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToCatalogue() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const CatalogueScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greenDeep,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Text('🌱', style: TextStyle(fontSize: 90)),
                    const SizedBox(height: 24),

                    Text(
                      'PHARMACOPÉE TRADITIONNELLE',
                      style: TextStyle(
                        color: AppColors.gold,
                        fontSize: 11,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),

                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 52, fontWeight: FontWeight.w700),
                        children: [
                          TextSpan(
                            text: 'Herba',
                            style: TextStyle(color: AppColors.whiteSoft),
                          ),
                          TextSpan(
                            text: 'rium',
                            style: TextStyle(
                              color: AppColors.greenPale,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    const Text(
                      'Les plantes médicinales du Burkina Faso\nsagesse des tradipraticiens burkinabè',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF7DAA77),
                        fontSize: 13,
                        height: 1.6,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 40),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildStat('6', 'PLANTES'),
                        const SizedBox(width: 32),
                        _buildStat('80%', 'POPULATION'),
                        const SizedBox(width: 32),
                        _buildStat('100%', 'LOCAL'),
                      ],
                    ),
                    const SizedBox(height: 48),

                    // ── BOUTON PRINCIPAL ─────────────────────────
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: _goToCatalogue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.greenLight,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          elevation: 8,
                          shadowColor: AppColors.greenMid?.withOpacity(0.5),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Accéder au catalogue',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward_rounded, size: 20),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget statistique (nombre + label)
  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: AppColors.gold,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(0x66FFFFFF),
            fontSize: 10,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

class HomeScreen {
  const HomeScreen();
}