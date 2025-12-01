import 'package:equatable/equatable.dart';

import '../models/expense.dart';

class ExpenseState extends Equatable {
  final List<Expense> expenses;
  final bool isLoading;
  final String? errorMessage;

  const ExpenseState({
    this.expenses = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  double get totalAmount => expenses.fold(0.0, (sum, e) => sum + e.amount);

  ExpenseState copyWith({
    List<Expense>? expenses,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ExpenseState(
      expenses: expenses ?? this.expenses,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [expenses, isLoading, errorMessage];
}
