import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 3)
class UserProfile extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String avatarId;

  @HiveField(2)
  int totalPoints;

  @HiveField(3)
  int currentStreak;

  @HiveField(4)
  int longestStreak;

  @HiveField(5)
  int level;

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  DateTime? lastActiveDate;

  @HiveField(8)
  int dailyGoalMinutes;

  @HiveField(9)
  int weeklyGoalMinutes;

  @HiveField(10)
  String? parentPin;

  @HiveField(11)
  bool notificationsEnabled;

  @HiveField(12)
  int reminderHour;

  @HiveField(13)
  int reminderMinute;

  @HiveField(14)
  bool soundEnabled;

  @HiveField(15)
  int age;

  UserProfile({
    this.name = 'Held',
    this.avatarId = 'avatar_1',
    this.totalPoints = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.level = 1,
    DateTime? createdAt,
    this.lastActiveDate,
    this.dailyGoalMinutes = 120,
    this.weeklyGoalMinutes = 840,
    this.parentPin,
    this.notificationsEnabled = true,
    this.reminderHour = 18,
    this.reminderMinute = 0,
    this.soundEnabled = true,
    this.age = 10,
  }) : createdAt = createdAt ?? DateTime.now();

  int get pointsToNextLevel => (level * 100) - (totalPoints % (level * 100));
  
  double get levelProgress => (totalPoints % (level * 100)) / (level * 100);

  String get levelTitle {
    if (level <= 2) return 'Anfänger';
    if (level <= 5) return 'Entdecker';
    if (level <= 10) return 'Abenteurer';
    if (level <= 20) return 'Meister';
    if (level <= 35) return 'Champion';
    return 'Legende';
  }

  void addPoints(int points) {
    totalPoints += points;
    _checkLevelUp();
    save();
  }

  void _checkLevelUp() {
    final newLevel = (totalPoints ~/ 100) + 1;
    if (newLevel > level) {
      level = newLevel;
    }
  }

  void updateStreak() {
    final today = DateTime.now();
    if (lastActiveDate == null) {
      currentStreak = 1;
    } else {
      final daysDiff = today.difference(lastActiveDate!).inDays;
      if (daysDiff == 1) {
        currentStreak++;
      } else if (daysDiff > 1) {
        currentStreak = 1;
      }
    }
    
    if (currentStreak > longestStreak) {
      longestStreak = currentStreak;
    }
    
    lastActiveDate = today;
    save();
  }

  int get recommendedDailyMinutes {
    if (age <= 5) return 60;
    if (age <= 8) return 90;
    if (age <= 12) return 120;
    return 150;
  }
}
