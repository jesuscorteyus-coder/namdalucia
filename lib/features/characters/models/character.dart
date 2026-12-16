import 'package:flutter/material.dart';

class Character {
  final String id;
  final String name;
  final String description;
  final String emoji;
  final Color color;
  final List<String> phrases;

  const Character({
    required this.id,
    required this.name,
    required this.description,
    required this.emoji,
    required this.color,
    required this.phrases,
  });
}
