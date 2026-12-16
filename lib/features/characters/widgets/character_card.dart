import 'dart:math';

import 'package:flutter/material.dart';

import '../models/character.dart';

class CharacterCard extends StatefulWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  @override
  State<CharacterCard> createState() => _CharacterCardState();
}

class _CharacterCardState extends State<CharacterCard> {
  final Random _random = Random();

  bool _isAnimating = false;
  String? _currentPhrase;

  Future<void> _onTap() async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
      _currentPhrase = widget
          .character
          .phrases[_random.nextInt(widget.character.phrases.length)];
    });

    await Future.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    setState(() {
      _isAnimating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final character = widget.character;

    return Semantics(
      button: true,
      label: 'Jugar con ${character.name}',
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedScale(
          scale: _isAnimating ? 1.12 : 1,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: character.color,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(character.emoji, style: const TextStyle(fontSize: 100)),
                const SizedBox(height: 16),
                Text(
                  character.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _currentPhrase ?? '¡Tócame!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
