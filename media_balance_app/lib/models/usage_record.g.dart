// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usage_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UsageRecordAdapter extends TypeAdapter<UsageRecord> {
  @override
  final int typeId = 0;

  @override
  UsageRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UsageRecord(
      date: fields[0] as DateTime,
      usedMinutes: fields[1] as int,
      goalMinutes: fields[2] as int,
      goalAchieved: fields[3] as bool,
      physicalActivityMinutes: fields[4] as int,
      outdoorMinutes: fields[5] as int,
      sleepQuality: fields[6] as String?,
      bedtime: fields[7] as DateTime?,
      completedChallenges: (fields[8] as List?)?.cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, UsageRecord obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.usedMinutes)
      ..writeByte(2)
      ..write(obj.goalMinutes)
      ..writeByte(3)
      ..write(obj.goalAchieved)
      ..writeByte(4)
      ..write(obj.physicalActivityMinutes)
      ..writeByte(5)
      ..write(obj.outdoorMinutes)
      ..writeByte(6)
      ..write(obj.sleepQuality)
      ..writeByte(7)
      ..write(obj.bedtime)
      ..writeByte(8)
      ..write(obj.completedChallenges);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsageRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
