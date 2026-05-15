// Generated-like Hive adapter included so project runs without build_runner first.
import 'package:hive/hive.dart';
import 'expense.dart';

class ExpenseAdapter extends TypeAdapter<Expense> {
  @override
  final int typeId = 1;

  @override
  Expense read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Expense(
      localId: fields[0] as String,
      remoteId: fields[1] as String?,
      amount: fields[2] as double,
      category: fields[3] as String,
      note: fields[4] as String,
      date: fields[5] as DateTime,
      localImagePath: fields[6] as String,
      imageUrl: fields[7] as String?,
      synced: fields[8] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Expense obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)..write(obj.localId)
      ..writeByte(1)..write(obj.remoteId)
      ..writeByte(2)..write(obj.amount)
      ..writeByte(3)..write(obj.category)
      ..writeByte(4)..write(obj.note)
      ..writeByte(5)..write(obj.date)
      ..writeByte(6)..write(obj.localImagePath)
      ..writeByte(7)..write(obj.imageUrl)
      ..writeByte(8)..write(obj.synced);
  }
}
