import 'package:hive/hive.dart';

part 'challenge.g.dart';

@HiveType(typeId: 2)
class Challenge extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String iconName;

  @HiveField(4)
  final int rewardPoints;

  @HiveField(5)
  final String type; // 'daily', 'weekly', 'special'

  @HiveField(6)
  bool isCompleted;

  @HiveField(7)
  DateTime? completedAt;

  @HiveField(8)
  final int targetValue;

  @HiveField(9)
  int currentValue;

  @HiveField(10)
  DateTime createdAt;

  @HiveField(11)
  DateTime expiresAt;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.rewardPoints,
    required this.type,
    this.isCompleted = false,
    this.completedAt,
    required this.targetValue,
    this.currentValue = 0,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       expiresAt = expiresAt ?? _defaultExpiry(type);

  static DateTime _defaultExpiry(String type) {
    final now = DateTime.now();
    switch (type) {
      case 'daily':
        return DateTime(now.year, now.month, now.day, 23, 59, 59);
      case 'weekly':
        return now.add(const Duration(days: 7));
      default:
        return now.add(const Duration(days: 1));
    }
  }

  double get progressPercentage => 
      targetValue > 0 ? (currentValue / targetValue * 100).clamp(0, 100) : 0;

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  void complete() {
    isCompleted = true;
    completedAt = DateTime.now();
    save();
  }

  void incrementProgress([int amount = 1]) {
    currentValue = (currentValue + amount).clamp(0, targetValue);
    if (currentValue >= targetValue && !isCompleted) {
      complete();
    }
    save();
  }
}

class ChallengeTemplates {
  static List<Challenge> getDailyChallenges() {
    return [
      Challenge(
        id: 'daily_under_goal',
        title: 'Unter dem Ziel bleiben',
        description: 'Halte dich heute an deine Medienzeit',
        iconName: 'timer',
        rewardPoints: 15,
        type: 'daily',
        targetValue: 1,
      ),
      Challenge(
        id: 'daily_outdoor',
        title: 'Draußen sein',
        description: 'Verbringe 30 Minuten draußen',
        iconName: 'park',
        rewardPoints: 10,
        type: 'daily',
        targetValue: 30,
      ),
      Challenge(
        id: 'daily_movement',
        title: 'Bewegung macht Spaß',
        description: '20 Minuten körperliche Aktivität',
        iconName: 'directions_run',
        rewardPoints: 10,
        type: 'daily',
        targetValue: 20,
      ),
      Challenge(
        id: 'daily_no_screen_morning',
        title: 'Bildschirmfreier Morgen',
        description: 'Keine Medien vor 9 Uhr',
        iconName: 'wb_sunny',
        rewardPoints: 15,
        type: 'daily',
        targetValue: 1,
      ),
      Challenge(
        id: 'daily_early_bedtime',
        title: 'Früh ins Bett',
        description: 'Lege das Gerät vor 20 Uhr weg',
        iconName: 'bedtime',
        rewardPoints: 20,
        type: 'daily',
        targetValue: 1,
      ),
      Challenge(
        id: 'daily_reading',
        title: 'Lesezeit',
        description: 'Lies 15 Minuten in einem Buch',
        iconName: 'menu_book',
        rewardPoints: 10,
        type: 'daily',
        targetValue: 15,
      ),
      Challenge(
        id: 'daily_creative',
        title: 'Kreativ sein',
        description: 'Male, bastle oder baue etwas',
        iconName: 'palette',
        rewardPoints: 15,
        type: 'daily',
        targetValue: 1,
      ),
      Challenge(
        id: 'daily_family_time',
        title: 'Familienzeit',
        description: 'Verbringe 30 Minuten mit der Familie (ohne Bildschirm)',
        iconName: 'family_restroom',
        rewardPoints: 15,
        type: 'daily',
        targetValue: 30,
      ),
    ];
  }

  static List<Challenge> getWeeklyChallenges() {
    return [
      Challenge(
        id: 'weekly_5_goals',
        title: 'Wochen-Ziel-Jäger',
        description: 'Erreiche dein Tagesziel an 5 von 7 Tagen',
        iconName: 'flag',
        rewardPoints: 50,
        type: 'weekly',
        targetValue: 5,
      ),
      Challenge(
        id: 'weekly_active_days',
        title: 'Aktive Woche',
        description: '5 Tage mit mindestens 30min Bewegung',
        iconName: 'fitness_center',
        rewardPoints: 40,
        type: 'weekly',
        targetValue: 5,
      ),
      Challenge(
        id: 'weekly_outdoor',
        title: 'Naturentdecker',
        description: 'Insgesamt 5 Stunden draußen diese Woche',
        iconName: 'nature',
        rewardPoints: 45,
        type: 'weekly',
        targetValue: 300,
      ),
      Challenge(
        id: 'weekly_sleep',
        title: 'Schlaf-Routine',
        description: '5 Tage mit guter Schlafzeit',
        iconName: 'nights_stay',
        rewardPoints: 50,
        type: 'weekly',
        targetValue: 5,
      ),
      Challenge(
        id: 'weekly_screen_free',
        title: 'Bildschirmfreie Stunden',
        description: 'Sammle 10 bildschirmfreie Nachmittags-Stunden',
        iconName: 'visibility_off',
        rewardPoints: 60,
        type: 'weekly',
        targetValue: 10,
      ),
    ];
  }

  static Challenge getSpecialChallenge() {
    return Challenge(
      id: 'special_weekend_warrior',
      title: 'Wochenend-Krieger',
      description: 'Verbringe das Wochenende hauptsächlich offline',
      iconName: 'weekend',
      rewardPoints: 75,
      type: 'special',
      targetValue: 2,
    );
  }
}
