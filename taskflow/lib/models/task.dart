import 'package:flutter/material.dart';

enum TaskPriority { low, medium, high, urgent }

enum TaskStatus { pending, inProgress, completed }

enum ReminderType { timeBased, locationBased, contextAware }

@immutable
class Task {
  final String id;
  final String title;
  final String description;
  final DateTime? dueDate;
  final TimeOfDay? dueTime;
  final TaskPriority priority;
  final TaskStatus status;
  final String categoryId;
  final bool isRecurring;
  final RecurrencePattern? recurrencePattern;
  final List<Reminder> reminders;
  final DateTime createdAt;
  final DateTime? completedAt;

  const Task({
    required this.id,
    required this.title,
    this.description = '',
    this.dueDate,
    this.dueTime,
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.pending,
    required this.categoryId,
    this.isRecurring = false,
    this.recurrencePattern,
    this.reminders = const [],
    required this.createdAt,
    this.completedAt,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dueDate,
    TimeOfDay? dueTime,
    TaskPriority? priority,
    TaskStatus? status,
    String? categoryId,
    bool? isRecurring,
    RecurrencePattern? recurrencePattern,
    List<Reminder>? reminders,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      dueTime: dueTime ?? this.dueTime,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      categoryId: categoryId ?? this.categoryId,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      reminders: reminders ?? this.reminders,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  bool get isOverdue {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!) && status != TaskStatus.completed;
  }

  bool get isToday {
    if (dueDate == null) return false;
    final now = DateTime.now();
    return dueDate!.year == now.year &&
        dueDate!.month == now.month &&
        dueDate!.day == now.day;
  }
}

enum RecurrenceFrequency { daily, weekly, monthly, yearly }

class RecurrencePattern {
  final RecurrenceFrequency frequency;
  final int interval;
  final DateTime? endDate;
  final List<int>? weeklyDays; // For weekly recurrence (1=Monday, 7=Sunday)

  const RecurrencePattern({
    required this.frequency,
    this.interval = 1,
    this.endDate,
    this.weeklyDays,
  });
}

@immutable
class Reminder {
  final String id;
  final ReminderType type;
  final DateTime? scheduledTime;
  final String? locationName;
  final double? latitude;
  final double? longitude;
  final double? radius; // in meters
  final String? contextTrigger;
  final bool isEnabled;

  const Reminder({
    required this.id,
    required this.type,
    this.scheduledTime,
    this.locationName,
    this.latitude,
    this.longitude,
    this.radius,
    this.contextTrigger,
    this.isEnabled = true,
  });

  Reminder copyWith({
    String? id,
    ReminderType? type,
    DateTime? scheduledTime,
    String? locationName,
    double? latitude,
    double? longitude,
    double? radius,
    String? contextTrigger,
    bool? isEnabled,
  }) {
    return Reminder(
      id: id ?? this.id,
      type: type ?? this.type,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      locationName: locationName ?? this.locationName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radius: radius ?? this.radius,
      contextTrigger: contextTrigger ?? this.contextTrigger,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
