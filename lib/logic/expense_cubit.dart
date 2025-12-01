import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/expense_repository.dart';
import '../models/expense.dart';
import 'expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  final ExpenseRepository _repository;

  ExpenseCubit(this._repository) : super(const ExpenseState()) {
    loadExpenses();
  }

  Future<void> loadExpenses() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final expenses = await _repository.loadExpenses();
      emit(state.copyWith(isLoading: false, expenses: expenses));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load expenses: $e',
        ),
      );
    }
  }

  Future<void> addExpense(String title, double amount) async {
    if (title.trim().isEmpty || amount <= 0) return;

    final newExpense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      amount: amount,
      createdAt: DateTime.now(),
    );

    final updated = [...state.expenses, newExpense];
    emit(state.copyWith(expenses: updated));
    await _repository.saveExpenses(updated);
  }

  Future<void> deleteExpense(String id) async {
    final updated = state.expenses.where((e) => e.id != id).toList();
    emit(state.copyWith(expenses: updated));
    await _repository.saveExpenses(updated);
  }

  Future<void> toggleCleared(String id) async {
    final updated = state.expenses
        .map(
          (e) => e.id == id ? e.copyWith(isCleared: !e.isCleared) : e,
        )
        .toList();
    emit(state.copyWith(expenses: updated));
    await _repository.saveExpenses(updated);
  }

  void clearError() {
    emit(state.copyWith(errorMessage: null));
  }
}
