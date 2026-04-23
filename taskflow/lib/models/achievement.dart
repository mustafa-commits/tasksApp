@immutable
class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconPath;
  final int requiredCount;
  final AchievementType type;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.requiredCount,
    required this.type,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? iconPath,
    int? requiredCount,
    AchievementType? type,
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconPath: iconPath ?? this.iconPath,
      requiredCount: requiredCount ?? this.requiredCount,
      type: type ?? this.type,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

enum AchievementType {
  streak, // Consecutive days completing tasks
  taskMaster, // Total tasks completed
  earlyBird, // Completing tasks before deadline
  planner, // Creating tasks in advance
  categoryExplorer, // Using multiple categories
  reminderPro, // Using smart reminders effectively
}

class DefaultAchievements {
  static const sevenDayStreak = Achievement(
    id: 'streak_7',
    title: 'Week Warrior',
    description: 'Complete tasks for 7 consecutive days',
    iconPath: 'assets/images/achievements/streak.png',
    requiredCount: 7,
    type: AchievementType.streak,
  );

  static const thirtyDayStreak = Achievement(
    id: 'streak_30',
    title: 'Monthly Master',
    description: 'Complete tasks for 30 consecutive days',
    iconPath: 'assets/images/achievements/streak.png',
    requiredCount: 30,
    type: AchievementType.streak,
  );

  static const taskMaster100 = Achievement(
    id: 'tasks_100',
    title: 'Task Master',
    description: 'Complete 100 tasks',
    iconPath: 'assets/images/achievements/task_master.png',
    requiredCount: 100,
    type: AchievementType.taskMaster,
  );

  static const earlyBird10 = Achievement(
    id: 'early_bird_10',
    title: 'Early Bird',
    description: 'Complete 10 tasks before their deadline',
    iconPath: 'assets/images/achievements/early_bird.png',
    requiredCount: 10,
    type: AchievementType.earlyBird,
  );

  static const categoryExplorer = Achievement(
    id: 'category_explorer',
    title: 'Category Explorer',
    description: 'Use all 6 default categories',
    iconPath: 'assets/images/achievements/explorer.png',
    requiredCount: 6,
    type: AchievementType.categoryExplorer,
  );

  static List<Achievement> get defaults => [
        sevenDayStreak,
        thirtyDayStreak,
        taskMaster100,
        earlyBird10,
        categoryExplorer,
      ];
}

class UserStats {
  final int totalTasksCreated;
  final int totalTasksCompleted;
  final int currentStreak;
  final int longestStreak;
  final int tasksCompletedOnTime;
  final Map<String, int> tasksByCategory;
  final List<DateTime> completionDates;
  final Map<String, dynamic> weeklyProgress;

  const UserStats({
    this.totalTasksCreated = 0,
    this.totalTasksCompleted = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.tasksCompletedOnTime = 0,
    this.tasksByCategory = const {},
    this.completionDates = const [],
    this.weeklyProgress = const {},
  });

  double get completionRate {
    if (totalTasksCreated == 0) return 0.0;
    return totalTasksCompleted / totalTasksCreated;
  }

  UserStats copyWith({
    int? totalTasksCreated,
    int? totalTasksCompleted,
    int? currentStreak,
    int? longestStreak,
    int? tasksCompletedOnTime,
    Map<String, int>? tasksByCategory,
    List<DateTime>? completionDates,
    Map<String, dynamic>? weeklyProgress,
  }) {
    return UserStats(
      totalTasksCreated: totalTasksCreated ?? this.totalTasksCreated,
      totalTasksCompleted: totalTasksCompleted ?? this.totalTasksCompleted,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      tasksCompletedOnTime: tasksCompletedOnTime ?? this.tasksCompletedOnTime,
      tasksByCategory: tasksByCategory ?? this.tasksByCategory,
      completionDates: completionDates ?? this.completionDates,
      weeklyProgress: weeklyProgress ?? this.weeklyProgress,
    );
  }
}
