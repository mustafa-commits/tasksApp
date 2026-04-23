import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/category.dart';
import '../models/achievement.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  List<Category> _categories = DefaultCategories.defaults;
  UserStats _stats = const UserStats();
  List<Achievement> _achievements = DefaultAchievements.defaults;
  bool _isLoading = false;

  List<Task> get tasks => _tasks;
  List<Category> get categories => _categories;
  UserStats get stats => _stats;
  List<Achievement> get achievements => _achievements;
  bool get isLoading => _isLoading;

  List<Task> get pendingTasks =>
      _tasks.where((t) => t.status != TaskStatus.completed).toList();

  List<Task> get completedTasks =>
      _tasks.where((t) => t.status == TaskStatus.completed).toList();

  List<Task> get priorityTasks => _tasks
      .where((t) =>
          (t.priority == TaskPriority.high || t.priority == TaskPriority.urgent) &&
          t.status != TaskStatus.completed)
      .toList();

  List<Task> get overdueTasks =>
      _tasks.where((t) => t.isOverdue).toList();

  List<Task> get todayTasks => _tasks
      .where((t) => t.isToday && t.status != TaskStatus.completed)
      .toList();

  List<Task> getTasksByCategory(String categoryId) =>
      _tasks.where((t) => t.categoryId == categoryId).toList();

  List<Task> getRecurringTasks =>
      _tasks.where((t) => t.isRecurring).toList();

  Category? getCategoryById(String id) {
    try {
      return _categories.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTask(Task task) {
    _tasks.add(task);
    _updateStatsOnTaskCreated();
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = _tasks[index];
      final newStatus = task.status == TaskStatus.completed
          ? TaskStatus.pending
          : TaskStatus.completed;
      
      _tasks[index] = task.copyWith(
        status: newStatus,
        completedAt: newStatus == TaskStatus.completed ? DateTime.now() : null,
      );
      
      if (newStatus == TaskStatus.completed) {
        _updateStatsOnTaskCompleted(task);
        _checkAchievements();
      } else {
        _revertStatsOnTaskUncompleted(task);
      }
      
      notifyListeners();
    }
  }

  void addCategory(Category category) {
    _categories.add(category);
    notifyListeners();
  }

  void updateCategory(Category updatedCategory) {
    final index = _categories.indexWhere((c) => c.id == updatedCategory.id);
    if (index != -1) {
      _categories[index] = updatedCategory;
      notifyListeners();
    }
  }

  void deleteCategory(String categoryId) {
    // Don't allow deleting default categories
    final defaultIds = DefaultCategories.defaults.map((c) => c.id);
    if (defaultIds.contains(categoryId)) return;
    
    _categories.removeWhere((c) => c.id == categoryId);
    notifyListeners();
  }

  void _updateStatsOnTaskCreated() {
    _stats = _stats.copyWith(
      totalTasksCreated: _stats.totalTasksCreated + 1,
    );
  }

  void _updateStatsOnTaskCompleted(Task task) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Update completion dates
    final updatedDates = [..._stats.completionDates, today];
    
    // Calculate streak
    int currentStreak = _calculateStreak(updatedDates);
    
    // Check if completed on time
    final completedOnTime = task.dueDate == null || 
        (task.completedAt != null && task.completedAt!.isBefore(task.dueDate!));
    
    _stats = _stats.copyWith(
      totalTasksCompleted: _stats.totalTasksCompleted + 1,
      currentStreak: currentStreak,
      longestStreak: max(_stats.longestStreak, currentStreak),
      tasksCompletedOnTime: completedOnTime 
          ? _stats.tasksCompletedOnTime + 1 
          : _stats.tasksCompletedOnTime,
      completionDates: updatedDates,
      tasksByCategory: Map.from(_stats.tasksByCategory)
        ..update(
          task.categoryId,
          (value) => value + 1,
          ifAbsent: () => 1,
        ),
    );
  }

  void _revertStatsOnTaskUncompleted(Task task) {
    _stats = _stats.copyWith(
      totalTasksCompleted: max(0, _stats.totalTasksCompleted - 1),
    );
    // Note: Streak calculation would need more sophisticated logic to revert
  }

  int _calculateStreak(List<DateTime> dates) {
    if (dates.isEmpty) return 0;
    
    final uniqueDates = dates.toSet().toList()..sort((a, b) => b.compareTo(a));
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterday = todayDate.subtract(const Duration(days: 1));
    
    // Check if user completed tasks today or yesterday (streak continues)
    if (uniqueDates.first != todayDate && uniqueDates.first != yesterday) {
      return 0;
    }
    
    int streak = 1;
    for (int i = 1; i < uniqueDates.length; i++) {
      final expectedDate = todayDate.subtract(Duration(days: i));
      if (uniqueDates[i] == expectedDate) {
        streak++;
      } else {
        break;
      }
    }
    
    return streak;
  }

  void _checkAchievements() {
    final updatedAchievements = _achievements.map((achievement) {
      if (achievement.isUnlocked) return achievement;
      
      bool shouldUnlock = false;
      
      switch (achievement.type) {
        case AchievementType.streak:
          shouldUnlock = _stats.currentStreak >= achievement.requiredCount;
          break;
        case AchievementType.taskMaster:
          shouldUnlock = _stats.totalTasksCompleted >= achievement.requiredCount;
          break;
        case AchievementType.earlyBird:
          shouldUnlock = _stats.tasksCompletedOnTime >= achievement.requiredCount;
          break;
        case AchievementType.categoryExplorer:
          shouldUnlock = _stats.tasksByCategory.length >= achievement.requiredCount;
          break;
        default:
          break;
      }
      
      if (shouldUnlock) {
        return achievement.copyWith(
          isUnlocked: true,
          unlockedAt: DateTime.now(),
        );
      }
      
      return achievement;
    }).toList();
    
    // Check if any new achievements were unlocked
    final newlyUnlocked = updatedAchievements
        .where((a) => a.isUnlocked && !_achievements.any((old) => old.id == a.id && old.isUnlocked))
        .toList();
    
    if (newlyUnlocked.isNotEmpty) {
      _achievements = updatedAchievements;
      // Could trigger a notification here for the achievement
      notifyListeners();
    }
  }

  int max(int a, int b) => a > b ? a : b;

  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate loading from storage
    await Future.delayed(const Duration(milliseconds: 500));
    
    _isLoading = false;
    notifyListeners();
  }

  Map<String, int> getWeeklyProgress() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    
    Map<String, int> progress = {};
    for (int i = 0; i < 7; i++) {
      final date = weekStart.add(Duration(days: i));
      final key = '${date.month}/${date.day}';
      final count = _stats.completionDates
          .where((d) => 
              d.year == date.year && 
              d.month == date.month && 
              d.day == date.day)
          .length;
      progress[key] = count;
    }
    
    return progress;
  }
}
