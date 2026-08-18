import 'package:flutter/material.dart';

class CategorySummaryModel {
  final String id;
  final String name;
  final int cardCount;
  final int masteredCount;
  final Color color;
  final IconData icon;

  const CategorySummaryModel({
    required this.id,
    required this.name,
    required this.cardCount,
    required this.masteredCount,
    required this.color,
    required this.icon,
  });

  double get progress => cardCount > 0 ? (masteredCount / cardCount).clamp(0.0, 1.0) : 0.0;
  int get progressPercent => (progress * 100).round();
}
