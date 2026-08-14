import 'package:hive/hive.dart';

part 'achievement.g.dart';

@HiveType(typeId: 1)
class Achievement extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String iconName;

  @HiveField(4)
  final int requiredPoints;

  @HiveField(5)
  bool isUnlocked;

  @HiveField(6)
  DateTime? unlockedAt;

  @HiveField(7)
  final String category; // 'balance', 'activity', 'sleep', 'streak', 'special'

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.requiredPoints,
    this.isUnlocked = false,
    this.unlockedAt,
    required this.category,
  });

  void unlock() {
    isUnlocked = true;
    unlockedAt = DateTime.now();
    save();
  }
}

class AchievementDefinitions {
  static List<Achievement> getAll() {
    return [
      // Balance Achievements
      Achievement(
        id: 'first_balance',
        title: 'Erster Ausgleich',
        description: 'Halte dich zum ersten Mal an dein Medienzeit-Ziel',
        iconName: 'star',
        requiredPoints: 0,
        category: 'balance',
      ),
      Achievement(
        id: 'balance_3_days',
        title: 'Dreifach-Champion',
        description: 'Erreiche dein Ziel an 3 Tagen hintereinander',
        iconName: 'local_fire_department',
        requiredPoints: 50,
        category: 'balance',
      ),
      Achievement(
        id: 'balance_7_days',
        title: 'Wochen-Held',
        description: 'Erreiche dein Ziel eine ganze Woche lang',
        iconName: 'emoji_events',
        requiredPoints: 100,
        category: 'balance',
      ),
      Achievement(
        id: 'balance_30_days',
        title: 'Monats-Meister',
        description: 'Erreiche dein Ziel 30 Tage lang',
        iconName: 'military_tech',
        requiredPoints: 500,
        category: 'balance',
      ),
      
      // Activity Achievements
      Achievement(
        id: 'first_activity',
        title: 'Erste Bewegung',
        description: 'Tracke zum ersten Mal körperliche Aktivität',
        iconName: 'directions_run',
        requiredPoints: 0,
        category: 'activity',
      ),
      Achievement(
        id: 'active_hour',
        title: 'Aktive Stunde',
        description: 'Eine Stunde Bewegung an einem Tag',
        iconName: 'fitness_center',
        requiredPoints: 25,
        category: 'activity',
      ),
      Achievement(
        id: 'outdoor_explorer',
        title: 'Draußen-Entdecker',
        description: '2 Stunden draußen an einem Tag verbracht',
        iconName: 'nature_people',
        requiredPoints: 30,
        category: 'activity',
      ),
      Achievement(
        id: 'super_active',
        title: 'Super Aktiv',
        description: '7 Tage hintereinander mindestens 30 Min Bewegung',
        iconName: 'sports_score',
        requiredPoints: 150,
        category: 'activity',
      ),
      
      // Sleep Achievements
      Achievement(
        id: 'good_sleeper',
        title: 'Guter Schläfer',
        description: 'Gehe 3 Tage hintereinander rechtzeitig ins Bett',
        iconName: 'bedtime',
        requiredPoints: 40,
        category: 'sleep',
      ),
      Achievement(
        id: 'sleep_champion',
        title: 'Schlaf-Champion',
        description: 'Eine Woche lang guter Schlaf',
        iconName: 'nights_stay',
        requiredPoints: 100,
        category: 'sleep',
      ),
      Achievement(
        id: 'screen_free_evening',
        title: 'Bildschirmfreier Abend',
        description: 'Keine Medien nach 19 Uhr verwendet',
        iconName: 'do_not_disturb_on',
        requiredPoints: 35,
        category: 'sleep',
      ),
      
      // Streak Achievements
      Achievement(
        id: 'streak_5',
        title: '5-Tage-Strähne',
        description: 'Nutze die App 5 Tage hintereinander',
        iconName: 'local_fire_department',
        requiredPoints: 20,
        category: 'streak',
      ),
      Achievement(
        id: 'streak_14',
        title: '2-Wochen-Strähne',
        description: 'Nutze die App 14 Tage hintereinander',
        iconName: 'whatshot',
        requiredPoints: 75,
        category: 'streak',
      ),
      Achievement(
        id: 'streak_30',
        title: 'Monats-Strähne',
        description: 'Nutze die App einen ganzen Monat',
        iconName: 'celebration',
        requiredPoints: 200,
        category: 'streak',
      ),
      
      // Special Achievements
      Achievement(
        id: 'perfect_day',
        title: 'Perfekter Tag',
        description: 'Medien-Ziel erreicht, 60min Bewegung und guter Schlaf',
        iconName: 'workspace_premium',
        requiredPoints: 100,
        category: 'special',
      ),
      Achievement(
        id: 'comeback_kid',
        title: 'Comeback Kid',
        description: 'Nach einem Rückschlag wieder auf Kurs',
        iconName: 'trending_up',
        requiredPoints: 30,
        category: 'special',
      ),
      Achievement(
        id: 'self_aware',
        title: 'Selbst-Bewusst',
        description: 'Hast deine Medienzeit selbst reduziert',
        iconName: 'psychology',
        requiredPoints: 50,
        category: 'special',
      ),
    ];
  }
}
