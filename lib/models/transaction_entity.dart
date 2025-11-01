class TransactionEntity {
  int amount;
  String sendBy;
  String? sendTo;
  String? comment;
  DateTime dateTime;

  TransactionEntity({
    required this.amount,
    required this.sendBy,
    this.sendTo,
    this.comment,
    required this.dateTime,
  });

  /// Convert TransactionEntity → JSON
  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'sendBy': sendBy,
      'sendTo': sendTo,
      'comment': comment,
      'dateTime': dateTime.toIso8601String(), // ISO format for backend
    };
  }

  /// Convert JSON → TransactionEntity
  factory TransactionEntity.fromJson(Map<String, dynamic> json) {
    return TransactionEntity(
      amount: json['amount'] ?? 0,
      sendBy: json['sendBy'] ?? '',
      sendTo: json['sendTo'], // nullable
      comment: json['comment'], // nullable
      dateTime: json['dateTime'] != null
          ? DateTime.parse(json['dateTime'])
          : DateTime.now(), // fallback to now if missing
    );
  }
}
