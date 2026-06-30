class Income {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String? note;

  const Income({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    this.note,
  });

  Income copyWith({
    String? id,
    String? title,
    double? amount,
    DateTime? date,
    String? note,
    bool clearNote = false,
  }) {
    return Income(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      note: clearNote ? null : (note ?? this.note),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'note': note,
    };
  }

  factory Income.fromMap(Map<dynamic, dynamic> map) {
    return Income(
      id: map['id'] as String,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      note: map['note'] as String?,
    );
  }
}
