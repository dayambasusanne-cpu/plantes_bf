
import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../theme/app_colors.dart';

class DetailScreen extends StatelessWidget {
  final Plant plant;

  const DetailScreen({super.key, required this.plant});

  Color _hexToColor(String hex) {
    final h = hex.replaceAll('#', '');
    return Color(int.parse('FF$h', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteSoft,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Container(
              width: double.infinity,
              height: 260,
              color: _hexToColor(plant.colorHex),
              child: Stack(
                children: [

                  Positioned(
                    top: MediaQuery.of(context).padding.top + 12,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                        ),
                        child: Icon(Icons.arrow_back_rounded, color: AppColors.greenDeep, size: 22),
                      ),
                    ),
                  ),

                  Center(
                    child: Text(plant.emoji, style: const TextStyle(fontSize: 90)),
                  ),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Catégorie
                  Text(
                    plant.category.toUpperCase(),
                    style: TextStyle(color: AppColors.greenLight, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 2),
                  ),
                  const SizedBox(height: 4),

                  // Nom principal
                  Text(
                    plant.name,
                    style: TextStyle(color: AppColors.greenDeep, fontSize: 34, fontWeight: FontWeight.w800),
                  ),

                  // Nom latin
                  Text(
                    plant.latinName,
                    style: const TextStyle(color: Colors.grey, fontSize: 15, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 4),

                  // Nom en mooré
                  Text(
                    '🗣 Mooré : « ${plant.mooreeName} »',
                    style: TextStyle(color: AppColors.gold, fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),

                  // Tags
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: plant.tags.map((tag) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF7EC),
                        border: Border.all(color: AppColors.greenPale, width: 1.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(tag, style: TextStyle(color: AppColors.greenMid, fontSize: 11, fontWeight: FontWeight.w700)),
                    )).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Séparateur
                  _divider(),

                  // Description
                  Text('Description', style: TextStyle(color: AppColors.greenDeep, fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Text(plant.description, style: const TextStyle(color: Color(0xFF555555), fontSize: 14, height: 1.8)),
                  const SizedBox(height: 24),

                  // Séparateur
                  _divider(),

                  // Vertus
                  Text('✨ Vertus médicinales', style: TextStyle(color: AppColors.greenDeep, fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  ...plant.vertus.map((v) => _vertuCard(v)),
                  const SizedBox(height: 8),

                  // Séparateur
                  _divider(),

                  // Utilisation
                  Text('💊 Utilisation', style: TextStyle(color: AppColors.greenDeep, fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.greenDeep,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(plant.usageText, style: const TextStyle(color: Color(0xFFBFFFBF), fontSize: 13, height: 1.7)),
                  ),
                  const SizedBox(height: 16),


                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8EE),
                      border: Border(left: BorderSide(color: AppColors.gold, width: 3)),
                      borderRadius: BorderRadius.circular(0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('⚠ PRÉCAUTIONS', style: TextStyle(color: AppColors.brown, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
                        const SizedBox(height: 6),
                        Text(plant.warning, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.6)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Container(
    height: 1,
    margin: const EdgeInsets.only(bottom: 20),
    decoration: BoxDecoration(
      gradient: LinearGradient(colors: [AppColors.greenPale, Colors.transparent]),
    ),
  );

  Widget _vertuCard(Vertu vertu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(vertu.icon, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(vertu.title, style: TextStyle(color: AppColors.greenDeep, fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(vertu.description, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
