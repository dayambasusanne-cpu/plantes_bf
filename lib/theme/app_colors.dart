
import 'package:flutter/material.dart';

class AppColors {
  // Constructeur privé pour empêcher l'instanciation
  AppColors._();

  // ██████ COULEURS PRINCIPALES █████████████████████████████████

  /// Vert profond - Fond principal de l'écran splash
  static const Color greenDeep = Color(0xFF1A3A1A); // Vert foncé

  /// Vert clair - Bouton principal
  static const Color greenLight = Color(0xFF4CAF50); // Vert vif

  /// Vert pâle - Pour le texte "rium" en italique
  static const Color greenPale = Color(0xFF8BC34A); // Vert tendre

  /// Vert moyen - Pour les ombres (optionnel)
  static const Color? greenMid = Color(0xFF2E7D32); // Vert moyen

  /// Or/Doré - Pour les statistiques et sous-titres
  static const Color gold = Color(0xFFFFD700); // Jaune doré

  /// Blanc doux - Pour le texte "Herba"
  static const Color whiteSoft = Color(0xFFF5F5F5); // Blanc cassé

  // ██████ COULEURS SECONDAIRES █████████████████████████████████

  /// Vert très foncé pour les backgrounds alternatifs
  static const Color greenVeryDeep = Color(0xFF0D2B0D);

  /// Vert olive pour les accents
  static const Color greenOlive = Color(0xFF556B2F);

  /// Vert menthe pour les icônes
  static const Color greenMint = Color(0xFF98FB98);

  /// Beige pour les fonds de cartes
  static const Color beigeLight = Color(0xFFF5F5DC);

  /// Marron pour les textes secondaires
  static const Color brownWarm = Color(0xFF8B4513);

  // ██████ COULEURS SYSTÈME █████████████████████████████████████

  /// Rouge pour les erreurs
  static const Color error = Color(0xFFD32F2F);

  /// Vert pour les succès
  static const Color success = Color(0xFF388E3C);

  /// Orange pour les avertissements
  static const Color warning = Color(0xFFFFA000);

  /// Bleu pour les informations
  static const Color info = Color(0xFF1976D2);

  // ██████ TRANSPARENCES ET OMBRES ██████████████████████████████

  /// Blanc avec 10% d'opacité
  static const Color white10 = Color(0x1AFFFFFF);

  /// Blanc avec 20% d'opacité
  static const Color white20 = Color(0x33FFFFFF);

  /// Blanc avec 40% d'opacité
  static const Color white40 = Color(0x66FFFFFF);

  /// Noir avec 10% d'opacité
  static const Color black10 = Color(0x1A000000);

  /// Noir avec 20% d'opacité
  static const Color black20 = Color(0x33000000);

  // ██████ DÉGRADÉS PRÉDÉFINIS █████████████████████████████████

  /// Dégradé vertical vert
  static const LinearGradient greenGradientVertical = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF4CAF50),
      Color(0xFF2E7D32),
    ],
  );

  /// Dégradé horizontal vert
  static const LinearGradient greenGradientHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF8BC34A),
      Color(0xFF4CAF50),
    ],
  );

  /// Dégradé pour les cartes
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF5F5F5),
      Color(0xFFE0E0E0),
    ],
  );

  static Color? get brown => null;

  // ██████ MÉTHODES UTILITAIRES █████████████████████████████████

  /// Obtenir une couleur avec opacité personnalisée
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  /// Mélanger deux couleurs
  static Color blend(Color color1, Color color2, double ratio) {
    ratio = ratio.clamp(0.0, 1.0);
    return Color.lerp(color1, color2, ratio)!;
  }

  /// Vérifier si la couleur est claire
  static bool isLight(Color color) {
    return color.computeLuminance() > 0.5;
  }

  /// Obtenir une couleur de texte contrastée (noir ou blanc)
  static Color getContrastText(Color backgroundColor) {
    return isLight(backgroundColor) ? Colors.black : Colors.white;
  }
}

// ═══════════════════════════════════════════════════════════════
// EXTENSION POUR FACILITER L'UTILISATION
// ═══════════════════════════════════════════════════════════════

extension AppColorExtension on BuildContext {
  /// Thème personnalisé avec les couleurs de l'app
  ThemeData get appTheme => Theme.of(this);
}