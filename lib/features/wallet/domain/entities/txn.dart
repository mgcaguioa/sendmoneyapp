class TxnEntity {
  final int id;
  final String type; // "debit" or "credit"
  final double amount;
  final String referenceNo;
  final DateTime createdAt;

  TxnEntity({
    required this.id,
    required this.type,
    required this.amount,
    required this.referenceNo,
    required this.createdAt,
  });
}
