import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];
  double _monthlyBudget = 50000.0;
  String _searchQuery = '';
  ExpenseCategory? _selectedCategory;

  List<Expense> get expenses {
    if (_searchQuery.isEmpty && _selectedCategory == null) {
      return List.unmodifiable(_expenses);
    }
    return _expenses.where((e) {
      final matchesSearch = _searchQuery.isEmpty ||
          e.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == null || e.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<Expense> get currentMonthExpenses {
    final now = DateTime.now();
    return _expenses.where((e) =>
        e.date.month == now.month && e.date.year == now.year).toList();
  }

  double get monthlyBudget => _monthlyBudget;
  double get totalThisMonth =>
      currentMonthExpenses.fold(0.0, (sum, e) => sum + e.amount);
  double get budgetRemaining =>
      _monthlyBudget - totalThisMonth;
  double get budgetProgress =>
      _monthlyBudget > 0 ? totalThisMonth / _monthlyBudget : 0;

  String get searchQuery => _searchQuery;
  ExpenseCategory? get selectedCategory => _selectedCategory;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategoryFilter(ExpenseCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void addExpense(Expense expense) {
    _expenses.insert(0, expense);
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void updateBudget(double amount) {
    _monthlyBudget = amount;
    notifyListeners();
  }

  Map<ExpenseCategory, double> get categoryTotals {
    final totals = <ExpenseCategory, double>{};
    for (final expense in currentMonthExpenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  String get formattedTotalThisMonth =>
      NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0)
          .format(totalThisMonth);

  String get formattedBudgetRemaining =>
      NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0)
          .format(budgetRemaining);

  String get formattedBudget =>
      NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0)
          .format(_monthlyBudget);
}
