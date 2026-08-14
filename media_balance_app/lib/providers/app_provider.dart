import 'package:flutter/material.dart';
import '../models/usage_record.dart';
import '../models/achievement.dart';
import '../models/challenge.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class AppProvider extends ChangeNotifier {
  late UserProfile _profile;
  late UsageRecord _todayRecord;
  List<Achievement> _achievements = [];
  List<Challenge> _activeChallenges = [];
  bool _isInitialized = false;
  bool _timerRunning = false;
  DateTime? _timerStartTime;

  UserProfile get profile => _profile;
  UsageRecord get todayRecord => _todayRecord;
  List<Achievement> get achievements => _achievements;
  List<Challenge> get activeChallenges => _activeChallenges;
  bool get isInitialized => _isInitialized;
  bool get timerRunning => _timerRunning;

  List<Achievement> get unlockedAchievements => 
      _achievements.where((a) => a.isUnlocked).toList();
  
  List<Achievement> get lockedAchievements => 
      _achievements.where((a) => !a.isUnlocked).toList();

  Future<void> initialize() async {
    await StorageService.init();
    StorageService.initializeAchievements();
    StorageService.refreshDailyChallenges();
    StorageService.refreshWeeklyChallenges();

    _profile = StorageService.getOrCreateProfile();
    _todayRecord = StorageService.getOrCreateTodayRecord(
      goalMinutes: _profile.dailyGoalMinutes,
    );
    _achievements = StorageService.achievements.values.toList();
    _activeChallenges = StorageService.getActiveChallenges();

    _profile.updateStreak();
    _isInitialized = true;
    notifyListeners();
  }

  void startTimer() {
    _timerRunning = true;
    _timerStartTime = DateTime.now();
    notifyListeners();
  }

  void stopTimer() {
    if (_timerRunning && _timerStartTime != null) {
      final elapsed = DateTime.now().difference(_timerStartTime!);
      addScreenTime(elapsed.inMinutes);
    }
    _timerRunning = false;
    _timerStartTime = null;
    notifyListeners();
  }

  void addScreenTime(int minutes) {
    _todayRecord.usedMinutes += minutes;
    _todayRecord.save();
    _checkGoalAchievement();
    notifyListeners();
  }

  void setScreenTime(int minutes) {
    _todayRecord.usedMinutes = minutes;
    _todayRecord.save();
    _checkGoalAchievement();
    notifyListeners();
  }

  void addPhysicalActivity(int minutes) {
    _todayRecord.physicalActivityMinutes += minutes;
    _todayRecord.save();
    _updateActivityChallenges(minutes);
    _checkActivityAchievements();
    notifyListeners();
  }

  void addOutdoorTime(int minutes) {
    _todayRecord.outdoorMinutes += minutes;
    _todayRecord.save();
    _updateOutdoorChallenges(minutes);
    notifyListeners();
  }

  void setSleepQuality(String quality) {
    _todayRecord.sleepQuality = quality;
    _todayRecord.save();
    _checkSleepAchievements();
    notifyListeners();
  }

  void setBedtime(DateTime time) {
    _todayRecord.bedtime = time;
    _todayRecord.save();
    notifyListeners();
  }

  void completeChallenge(String challengeId) {
    final challenge = _activeChallenges.firstWhere(
      (c) => c.id == challengeId || c.id.startsWith(challengeId),
      orElse: () => throw Exception('Challenge not found'),
    );
    
    if (!challenge.isCompleted) {
      challenge.complete();
      _profile.addPoints(challenge.rewardPoints);
      _todayRecord.completedChallenges.add(challenge.id);
      _todayRecord.save();
      _refreshChallenges();
      _checkAchievements();
      notifyListeners();
    }
  }

  void incrementChallengeProgress(String challengeId, [int amount = 1]) {
    try {
      final challenge = _activeChallenges.firstWhere(
        (c) => c.id.contains(challengeId),
      );
      
      final wasCompleted = challenge.isCompleted;
      challenge.incrementProgress(amount);
      
      if (challenge.isCompleted && !wasCompleted) {
        _profile.addPoints(challenge.rewardPoints);
        _todayRecord.completedChallenges.add(challenge.id);
        _todayRecord.save();
      }
      
      _refreshChallenges();
      notifyListeners();
    } catch (_) {}
  }

  void _checkGoalAchievement() {
    if (_todayRecord.isUnderLimit && !_todayRecord.goalAchieved) {
      _todayRecord.goalAchieved = true;
      _profile.addPoints(10);
      
      _unlockAchievement('first_balance');
      
      final streak = StorageService.getStreakDays();
      if (streak >= 3) _unlockAchievement('balance_3_days');
      if (streak >= 7) _unlockAchievement('balance_7_days');
      if (streak >= 30) _unlockAchievement('balance_30_days');
      
      incrementChallengeProgress('daily_under_goal');
      incrementChallengeProgress('weekly_5_goals');
    }
  }

  void _checkActivityAchievements() {
    if (_todayRecord.physicalActivityMinutes > 0) {
      _unlockAchievement('first_activity');
    }
    if (_todayRecord.physicalActivityMinutes >= 60) {
      _unlockAchievement('active_hour');
    }
    if (_todayRecord.outdoorMinutes >= 120) {
      _unlockAchievement('outdoor_explorer');
    }
  }

  void _checkSleepAchievements() {
    final records = StorageService.getRecordsForWeek();
    final goodSleepDays = records.where((r) => 
        r.sleepQuality == 'great' || r.sleepQuality == 'good').length;
    
    if (goodSleepDays >= 3) _unlockAchievement('good_sleeper');
    if (goodSleepDays >= 7) _unlockAchievement('sleep_champion');
  }

  void _checkAchievements() {
    if (_todayRecord.goalAchieved && 
        _todayRecord.physicalActivityMinutes >= 60 &&
        (_todayRecord.sleepQuality == 'great' || _todayRecord.sleepQuality == 'good')) {
      _unlockAchievement('perfect_day');
    }

    if (_profile.currentStreak >= 5) _unlockAchievement('streak_5');
    if (_profile.currentStreak >= 14) _unlockAchievement('streak_14');
    if (_profile.currentStreak >= 30) _unlockAchievement('streak_30');
  }

  void _updateActivityChallenges(int minutes) {
    incrementChallengeProgress('daily_movement', minutes);
    if (minutes >= 30) {
      incrementChallengeProgress('weekly_active_days');
    }
  }

  void _updateOutdoorChallenges(int minutes) {
    incrementChallengeProgress('daily_outdoor', minutes);
    incrementChallengeProgress('weekly_outdoor', minutes);
  }

  void _unlockAchievement(String achievementId) {
    try {
      final achievement = _achievements.firstWhere((a) => a.id == achievementId);
      if (!achievement.isUnlocked) {
        achievement.unlock();
        _profile.addPoints(achievement.requiredPoints);
        notifyListeners();
      }
    } catch (_) {}
  }

  void _refreshChallenges() {
    StorageService.refreshDailyChallenges();
    StorageService.refreshWeeklyChallenges();
    _activeChallenges = StorageService.getActiveChallenges();
  }

  void updateProfile({
    String? name,
    String? avatarId,
    int? dailyGoalMinutes,
    int? age,
    bool? notificationsEnabled,
    bool? soundEnabled,
    String? parentPin,
  }) {
    if (name != null) _profile.name = name;
    if (avatarId != null) _profile.avatarId = avatarId;
    if (dailyGoalMinutes != null) {
      _profile.dailyGoalMinutes = dailyGoalMinutes;
      _todayRecord.goalMinutes = dailyGoalMinutes;
      _todayRecord.save();
    }
    if (age != null) _profile.age = age;
    if (notificationsEnabled != null) _profile.notificationsEnabled = notificationsEnabled;
    if (soundEnabled != null) _profile.soundEnabled = soundEnabled;
    if (parentPin != null) _profile.parentPin = parentPin;
    
    _profile.save();
    notifyListeners();
  }

  List<UsageRecord> getWeeklyRecords() => StorageService.getRecordsForWeek();
  List<UsageRecord> getMonthlyRecords() => StorageService.getRecordsForMonth();

  Map<String, dynamic> getStatistics() {
    final weekRecords = getWeeklyRecords();
    final monthRecords = getMonthlyRecords();
    
    return {
      'weeklyAverage': weekRecords.isEmpty ? 0 : 
          weekRecords.fold<int>(0, (sum, r) => sum + r.usedMinutes) / weekRecords.length,
      'weeklyGoalDays': weekRecords.where((r) => r.goalAchieved).length,
      'monthlyGoalDays': monthRecords.where((r) => r.goalAchieved).length,
      'totalPoints': _profile.totalPoints,
      'currentStreak': _profile.currentStreak,
      'longestStreak': _profile.longestStreak,
      'level': _profile.level,
      'weeklyActivityMinutes': weekRecords.fold<int>(0, (sum, r) => sum + r.physicalActivityMinutes),
      'weeklyOutdoorMinutes': weekRecords.fold<int>(0, (sum, r) => sum + r.outdoorMinutes),
    };
  }
}
