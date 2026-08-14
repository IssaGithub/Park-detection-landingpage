import 'package:hive_flutter/hive_flutter.dart';
import '../models/usage_record.dart';
import '../models/achievement.dart';
import '../models/challenge.dart';
import '../models/user_profile.dart';

class StorageService {
  static const String usageRecordsBox = 'usage_records';
  static const String achievementsBox = 'achievements';
  static const String challengesBox = 'challenges';
  static const String userProfileBox = 'user_profile';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    Hive.registerAdapter(UsageRecordAdapter());
    Hive.registerAdapter(AchievementAdapter());
    Hive.registerAdapter(ChallengeAdapter());
    Hive.registerAdapter(UserProfileAdapter());

    await Hive.openBox<UsageRecord>(usageRecordsBox);
    await Hive.openBox<Achievement>(achievementsBox);
    await Hive.openBox<Challenge>(challengesBox);
    await Hive.openBox<UserProfile>(userProfileBox);
  }

  // Usage Records
  static Box<UsageRecord> get usageRecords => Hive.box<UsageRecord>(usageRecordsBox);

  static UsageRecord? getTodayRecord() {
    final today = DateTime.now();
    final key = _dateKey(today);
    return usageRecords.get(key);
  }

  static UsageRecord getOrCreateTodayRecord({int? goalMinutes}) {
    final today = DateTime.now();
    final key = _dateKey(today);
    var record = usageRecords.get(key);
    
    if (record == null) {
      record = UsageRecord(
        date: DateTime(today.year, today.month, today.day),
        goalMinutes: goalMinutes ?? 120,
      );
      usageRecords.put(key, record);
    }
    
    return record;
  }

  static List<UsageRecord> getRecordsForWeek() {
    final now = DateTime.now();
    final records = <UsageRecord>[];
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final key = _dateKey(date);
      final record = usageRecords.get(key);
      if (record != null) {
        records.add(record);
      } else {
        records.add(UsageRecord(
          date: DateTime(date.year, date.month, date.day),
          usedMinutes: 0,
        ));
      }
    }
    
    return records;
  }

  static List<UsageRecord> getRecordsForMonth() {
    final now = DateTime.now();
    final records = <UsageRecord>[];
    
    for (int i = 29; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final key = _dateKey(date);
      final record = usageRecords.get(key);
      if (record != null) {
        records.add(record);
      }
    }
    
    return records;
  }

  static String _dateKey(DateTime date) => '${date.year}-${date.month}-${date.day}';

  // Achievements
  static Box<Achievement> get achievements => Hive.box<Achievement>(achievementsBox);

  static void initializeAchievements() {
    if (achievements.isEmpty) {
      for (final achievement in AchievementDefinitions.getAll()) {
        achievements.put(achievement.id, achievement);
      }
    }
  }

  static List<Achievement> getUnlockedAchievements() {
    return achievements.values.where((a) => a.isUnlocked).toList();
  }

  static List<Achievement> getLockedAchievements() {
    return achievements.values.where((a) => !a.isUnlocked).toList();
  }

  // Challenges
  static Box<Challenge> get challenges => Hive.box<Challenge>(challengesBox);

  static List<Challenge> getActiveChallenges() {
    return challenges.values
        .where((c) => !c.isCompleted && !c.isExpired)
        .toList();
  }

  static List<Challenge> getCompletedChallenges() {
    return challenges.values.where((c) => c.isCompleted).toList();
  }

  static void refreshDailyChallenges() {
    final today = DateTime.now();
    final todayKey = _dateKey(today);
    
    challenges.values
        .where((c) => c.type == 'daily' && c.isExpired)
        .toList()
        .forEach((c) => c.delete());

    final hasDaily = challenges.values.any((c) => 
        c.type == 'daily' && 
        _dateKey(c.createdAt) == todayKey &&
        !c.isExpired);

    if (!hasDaily) {
      final templates = ChallengeTemplates.getDailyChallenges();
      templates.shuffle();
      final dailyCount = 3;
      
      for (int i = 0; i < dailyCount && i < templates.length; i++) {
        final challenge = templates[i];
        challenges.put('${challenge.id}_$todayKey', challenge);
      }
    }
  }

  static void refreshWeeklyChallenges() {
    final weekStart = _getWeekStart(DateTime.now());
    final weekKey = _dateKey(weekStart);
    
    final hasWeekly = challenges.values.any((c) => 
        c.type == 'weekly' && 
        _dateKey(_getWeekStart(c.createdAt)) == weekKey);

    if (!hasWeekly) {
      final templates = ChallengeTemplates.getWeeklyChallenges();
      templates.shuffle();
      final weeklyCount = 2;
      
      for (int i = 0; i < weeklyCount && i < templates.length; i++) {
        final challenge = templates[i];
        challenges.put('${challenge.id}_$weekKey', challenge);
      }
    }
  }

  static DateTime _getWeekStart(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  // User Profile
  static Box<UserProfile> get userProfiles => Hive.box<UserProfile>(userProfileBox);

  static UserProfile getOrCreateProfile() {
    if (userProfiles.isEmpty) {
      final profile = UserProfile();
      userProfiles.put('main', profile);
      return profile;
    }
    return userProfiles.get('main')!;
  }

  static void updateProfile(UserProfile profile) {
    userProfiles.put('main', profile);
  }

  // Statistics
  static int getStreakDays() {
    final records = getRecordsForMonth();
    int streak = 0;
    
    for (int i = records.length - 1; i >= 0; i--) {
      if (records[i].goalAchieved) {
        streak++;
      } else {
        break;
      }
    }
    
    return streak;
  }

  static double getWeeklyAverageUsage() {
    final records = getRecordsForWeek();
    if (records.isEmpty) return 0;
    
    final totalMinutes = records.fold<int>(0, (sum, r) => sum + r.usedMinutes);
    return totalMinutes / records.length;
  }

  static int getGoalAchievementDaysThisWeek() {
    final records = getRecordsForWeek();
    return records.where((r) => r.goalAchieved).length;
  }
}
