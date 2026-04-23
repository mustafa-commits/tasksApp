import 'package:flutter/material.dart';

@immutable
class Category {
  final String id;
  final String name;
  final Color color;
  final IconData icon;
  final int taskCount;

  const Category({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    this.taskCount = 0,
  });

  Category copyWith({
    String? id,
    String? name,
    Color? color,
    IconData? icon,
    int? taskCount,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      taskCount: taskCount ?? this.taskCount,
    );
  }
}

class DefaultCategories {
  static const work = Category(
    id: 'work',
    name: 'Work',
    color: Color(0xFF2196F3),
    icon: Icons.work_outline,
  );

  static const personal = Category(
    id: 'personal',
    name: 'Personal',
    color: Color(0xFF4CAF50),
    icon: Icons.person_outline,
  );

  static const health = Category(
    id: 'health',
    name: 'Health',
    color: Color(0xFFF44336),
    icon: Icons.favorite_outline,
  );

  static const shopping = Category(
    id: 'shopping',
    name: 'Shopping',
    color: Color(0xFFFF9800),
    icon: Icons.shopping_cart_outlined,
  );

  static const study = Category(
    id: 'study',
    name: 'Study',
    color: Color(0xFF9C27B0),
    icon: Icons.school_outlined,
  );

  static const finance = Category(
    id: 'finance',
    name: 'Finance',
    color: Color(0xFF00BCD4),
    icon: Icons.attach_money,
  );

  static List<Category> get defaults => [
        work,
        personal,
        health,
        shopping,
        study,
        finance,
      ];
}
