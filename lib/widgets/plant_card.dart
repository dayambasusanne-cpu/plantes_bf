// ═══════════════════════════════════════════════════════════════
// lib/widgets/plant_card.dart
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../theme/app_colors.dart';


class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onTap;

  const PlantCard({super.key, required this.plant, required this.onTap});

  Color _hexToColor(String hex) {
    final h = hex.replaceAll('#', '');
    return Color(int.parse('FF$h', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 120,
              color: _hexToColor(plant.colorHex),
              child: Stack(
                children: [
                  Center(child: Text(plant.emoji, style: const TextStyle(fontSize: 54))),
                  Positioned(
                    top: 10, right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(20)),
                      child: Text(plant.category, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plant.name, style: const TextStyle(color: AppColors.greenDeep, fontSize: 15, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(plant.latinName, style: const TextStyle(color: Colors.grey, fontSize: 10, fontStyle: FontStyle.italic)),
                  const SizedBox(height: 4),
                  Text('Mooré : ${plant.mooreeName}', style: const TextStyle(color: AppColors.gold, fontSize: 10, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text('✦ ${plant.vertus.first.title}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}