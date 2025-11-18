import '../../domain/entities/txn.dart';

class TxnModel extends TxnEntity {
  TxnModel({
    required super.id,
    required super.type,
    required super.amount,
    required super.referenceNo,
    required super.createdAt,
  });

  factory TxnModel.fromJson(Map<String, dynamic> json) {
    return TxnModel(
      id: json['id'],
      type: json['type'],
      amount: (json['amount'] as num).toDouble(),
      referenceNo: json['reference_no'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

