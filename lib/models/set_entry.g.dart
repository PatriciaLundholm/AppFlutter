// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SetEntryAdapter extends TypeAdapter<SetEntry> {
  @override
  final int typeId = 0;

  @override
  SetEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SetEntry(
      id: fields[0] as String,
      exerciseId: fields[1] as String,
      reps: fields[2] as int,
      weight: fields[3] as double,
    );
  }

  @override
  void write(BinaryWriter writer, SetEntry obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.exerciseId)
      ..writeByte(2)
      ..write(obj.reps)
      ..writeByte(3)
      ..write(obj.weight);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SetEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
