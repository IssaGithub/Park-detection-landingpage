import 'package:hive/hive.dart';

part 'usage_record.g.dart';

@HiveType(typeId: 0)
class UsageRecord extends HiveObject {
  @HiveField(0)
  final DateTime date;

  @HiveField(1)
  int usedMinutes;

  @HiveField(2)
  int goalMinutes;

  @HiveField(3)
  bool goalAchieved;

  @HiveField(4)
  int physicalActivityMinutes;

  @HiveField(5)
  int outdoorMinutes;

  @HiveField(6)
  String? sleepQuality; // 'great', 'good', 'okay', 'poor'

  @HiveField(7)
  DateTime? bedtime;

  @HiveField(8)
  List<String> completedChallenges;

  UsageRecord({
    required this.date,
    this.usedMinutes = 0,
    this.goalMinutes = 120,
    this.goalAchieved = false,
    this.physicalActivityMinutes = 0,
    this.outdoorMinutes = 0,
    this.sleepQuality,
    this.bedtime,
    List<String>? completedChallenges,
  }) : completedChallenges = completedChallenges ?? [];

  double get usagePercentage => goalMinutes > 0 ? (usedMinutes / goalMinutes * 100).clamp(0, 100) : 0;
  
  bool get isUnderLimit => usedMinutes <= goalMinutes;
  
  int get remainingMinutes => (goalMinutes - usedMinutes).clamp(0, goalMinutes);

  String get formattedUsedTime {
    final hours = usedMinutes ~/ 60;
    final mins = usedMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${mins}min';
    }
    return '${mins}min';
  }

  String get formattedGoalTime {
    final hours = goalMinutes ~/ 60;
    final mins = goalMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${mins}min';
    }
    return '${mins}min';
  }
}
