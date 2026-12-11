import 'package:flutter/material.dart';

enum Priority {
  low('Baixa', Colors.green),
  medium('Média', Colors.orange),
  high('Alta', Colors.red);

  final String label;
  final Color color;
  const Priority(this.label, this.color);

  static Priority fromName(String value) => Priority.values.firstWhere(
        (p) => p.name == value,
        orElse: () => Priority.medium,
      );
}

class Task {
  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.category = 'Geral',
    this.priority = Priority.medium,
    required this.dueDate,
    this.isCompleted = false,
    this.isFavorite = false,
  });

  String id;
  String title;
  String description;
  String category;
  Priority priority;
  DateTime dueDate;
  bool isCompleted;
  bool isFavorite;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'priority': priority.name,
        'dueDate': dueDate.toIso8601String(),
        'isCompleted': isCompleted,
        'isFavorite': isFavorite,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'] as String,
        title: json['title'] as String,
        description: (json['description'] as String?) ?? '',
        category: (json['category'] as String?) ?? 'Geral',
        priority: Priority.fromName((json['priority'] as String?) ?? 'medium'),
        dueDate: DateTime.tryParse(json['dueDate'] as String? ?? '') ?? DateTime.now(),
        isCompleted: (json['isCompleted'] as bool?) ?? false,
        isFavorite: (json['isFavorite'] as bool?) ?? false,
      );
}
