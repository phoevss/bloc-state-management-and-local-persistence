class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime createdAt;
  final bool isCleared; // paid / reimbursed

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.createdAt,
    this.isCleared = false,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    DateTime? createdAt,
    bool? isCleared,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      isCleared: isCleared ?? this.isCleared,
    );
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isCleared: json['isCleared'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'createdAt': createdAt.toIso8601String(),
      'isCleared': isCleared,
    };
  }
}
