class Vertu {
  final String icon;
  final String title;
  final String description;

  const Vertu({
    required this.icon,
    required this.title,
    required this.description,
  });
}

// Représente une plante médicinale
class Plant {
  final int id;
  final String name;        // Ex: "Baobab"
  final String latinName;   // Ex: "Adansonia digitata"
  final String mooreeName;  // Ex: "Tuega"
  final String emoji;
  final String category;
  final String colorHex;    // Couleur de fond carte
  final String description;
  final List<String> tags;
  final List<Vertu> vertus;
  final String usageText;
  final String warning;

  const Plant({
    required this.id,
    required this.name,
    required this.latinName,
    required this.mooreeName,
    required this.emoji,
    required this.category,
    required this.colorHex,
    required this.description,
    required this.tags,
    required this.vertus,
    required this.usageText,
    required this.warning,
  });
}