// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 3;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      name: fields[0] as String,
      avatarId: fields[1] as String,
      totalPoints: fields[2] as int,
      currentStreak: fields[3] as int,
      longestStreak: fields[4] as int,
      level: fields[5] as int,
      createdAt: fields[6] as DateTime?,
      lastActiveDate: fields[7] as DateTime?,
      dailyGoalMinutes: fields[8] as int,
      weeklyGoalMinutes: fields[9] as int,
      parentPin: fields[10] as String?,
      notificationsEnabled: fields[11] as bool,
      reminderHour: fields[12] as int,
      reminderMinute: fields[13] as int,
      soundEnabled: fields[14] as bool,
      age: fields[15] as int,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.avatarId)
      ..writeByte(2)
      ..write(obj.totalPoints)
      ..writeByte(3)
      ..write(obj.currentStreak)
      ..writeByte(4)
      ..write(obj.longestStreak)
      ..writeByte(5)
      ..write(obj.level)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.lastActiveDate)
      ..writeByte(8)
      ..write(obj.dailyGoalMinutes)
      ..writeByte(9)
      ..write(obj.weeklyGoalMinutes)
      ..writeByte(10)
      ..write(obj.parentPin)
      ..writeByte(11)
      ..write(obj.notificationsEnabled)
      ..writeByte(12)
      ..write(obj.reminderHour)
      ..writeByte(13)
      ..write(obj.reminderMinute)
      ..writeByte(14)
      ..write(obj.soundEnabled)
      ..writeByte(15)
      ..write(obj.age);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
