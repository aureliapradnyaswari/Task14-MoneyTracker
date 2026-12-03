class MoneyTransaction {
  final int? id;
  final String title;
  final String type;
  final String category;
  final double amount;
  final DateTime date;
  final String note;

  const MoneyTransaction({this.id, required this.title, required this.type,
    required this.category, required this.amount, required this.date,
    this.note = ''});

  Map<String, Object?> toMap() => {
    'title': title, 'type': type, 'category': category,
    'amount': amount, 'date': date.toIso8601String(), 'note': note,
  };

  factory MoneyTransaction.fromMap(Map<String, Object?> m) => MoneyTransaction(
    id: m['id'] as int,
    title: m['title'] as String,
    type: m['type'] as String,
    category: m['category'] as String,
    amount: (m['amount'] as num).toDouble(),
    date: DateTime.parse(m['date'] as String),
    note: (m['note'] as String?) ?? '',
  );
}
