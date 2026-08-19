// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlanAdapter extends TypeAdapter<Plan> {
  @override
  final int typeId = 2;

  @override
  Plan read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Plan(
      id: fields[0] as int,
      lesson: fields[1] as String,
      time: (fields[2] as List).cast<int>(),
      cunterTests: fields[3] as int,
      markUpTime: (fields[4] as List).cast<String>(),
      markUpHour: (fields[5] as List).cast<int>(),
    );
  }

  @override
  void write(BinaryWriter writer, Plan obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.lesson)
      ..writeByte(2)
      ..write(obj.time)
      ..writeByte(3)
      ..write(obj.cunterTests)
      ..writeByte(4)
      ..write(obj.markUpTime)
      ..writeByte(5)
      ..write(obj.markUpHour);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
