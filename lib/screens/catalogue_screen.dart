
import 'package:flutter/material.dart';
import '../data/plant_data.dart';
import '../widgets/plant_card.dart';
import 'detail_screen.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plants = PlantData.getPlants();

    return Scaffold(
      backgroundColor: const Color(0xFFf5f0e8),
      body: CustomScrollView(
        slivers: [

          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFF1a2e1a),
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PHARMACOPÉE DU BURKINA FASO',
                    style: TextStyle(
                      color: Color(0xFFa8d5a2),
                      fontSize: 10,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Herba',
                          style: TextStyle(
                            color: Color(0xFFfdfcf8),
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        TextSpan(
                          text: 'rium',
                          style: TextStyle(
                            color: Color(0xFFc8a84b),
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Le savoir des tradipraticiens burkinabè,\ntransmis de génération en génération.',
                    style: TextStyle(
                      color: Color(0xFF8ab08a),
                      fontSize: 12,
                      height: 1.6,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                'TOUTES LES PLANTES',
                style: TextStyle(
                  color: Color(0xFF6b4226),
                  fontSize: 11,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final plant = plants[index];
                  return PlantCard(
                    plant: plant,
                    onTap: () => Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => DetailScreen(plant: plant),
                        transitionsBuilder: (_, anim, __, child) =>
                            SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(1, 0),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                  parent: anim, curve: Curves.easeInOut)),
                              child: child,
                            ),
                        transitionDuration: const Duration(milliseconds: 350),
                      ),
                    ),
                  );
                },
                childCount: plants.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}