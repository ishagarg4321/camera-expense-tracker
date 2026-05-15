import 'package:hive/hive.dart';

part 'expense.g.dart';

@HiveType(typeId: 1)
class Expense extends HiveObject {
  @HiveField(0)
  String localId;

  @HiveField(1)
  String? remoteId;

  @HiveField(2)
  double amount;

  @HiveField(3)
  String category;

  @HiveField(4)
  String note;

  @HiveField(5)
  DateTime date;

  @HiveField(6)
  String localImagePath;

  @HiveField(7)
  String? imageUrl;

  @HiveField(8)
  bool synced;

  Expense({
    required this.localId,
    this.remoteId,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
    required this.localImagePath,
    this.imageUrl,
    this.synced = false,
  });

  factory Expense.fromApi(Map<String, dynamic> json) {
    return Expense(
      localId: json['_id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      remoteId: json['_id'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      note: json['note'] ?? '',
      date: DateTime.parse(json['date']),
      localImagePath: '',
      imageUrl: json['imageUrl'],
      synced: true,
    );
  }
}
