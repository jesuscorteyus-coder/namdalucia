import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../characters/data/characters.dart';
import '../../characters/widgets/character_card.dart';

class PlazaScreen extends StatelessWidget {
  const PlazaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.sky, AppColors.cream],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Text(
                  'Ñamdalucía',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    color: AppColors.cinnamon,
                  ),
                ),
                const Text(
                  '¡Bienvenido a Villa Salero!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, color: AppColors.cinnamon),
                ),
                const SizedBox(height: 48),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 24,
                  runSpacing: 24,
                  children: characters.map((character) {
                    return CharacterCard(character: character);
                  }).toList(),
                ),
                const SizedBox(height: 32),
                const Text(
                  '¡Toca a tus nuevos amigos!',
                  style: TextStyle(fontSize: 22, color: AppColors.cinnamon),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
