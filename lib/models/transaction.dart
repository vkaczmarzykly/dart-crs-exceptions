class Transaction {
  final String id;
  final String title;
  final double amount;
  final DateTime date;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.date, required String senderAccountId, required String receiverAccountId, required double taxes,
  });

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as String,
      title: map['title'] as String,
      amount: map['amount'] as double,
      date: DateTime.parse(map['date'] as String), senderAccountId: map['senderAccountId'] as String, receiverAccountId: map['receiverAccountId'] as String, taxes: map['taxes'] as double,
    );
  }

  Map<String, dynamic> toMap(){
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
    };
  }
}