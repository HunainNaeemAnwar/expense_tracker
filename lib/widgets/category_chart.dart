import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/expense_category.dart';

class CategoryChart extends StatelessWidget {
  final Map<ExpenseCategory, double> categoryTotals;

  const CategoryChart({super.key, required this.categoryTotals});

  @override
  Widget build(BuildContext context) {
    final total = categoryTotals.values.fold(0.0, (a, b) => a + b);
    if (total == 0) {
      return Center(
        child: Text(
          'No expenses this month',
          style: TextStyle(color: Colors.grey[500]),
        ),
      );
    }

    final currencyFormat =
        NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 50,
              sections: _buildSections(total),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...categoryTotals.entries.map((entry) {
          final percentage =
              total > 0 ? (entry.value / total * 100).toStringAsFixed(1) : '0';
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: entry.key.color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    entry.key.label,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                Text(
                  '$percentage%',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  currencyFormat.format(entry.value),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  List<PieChartSectionData> _buildSections(double total) {
    final sorted = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.map((entry) {
      final percentage = (entry.value / total * 100);
      return PieChartSectionData(
        value: entry.value,
        title: '${percentage.toStringAsFixed(0)}%',
        radius: 40,
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        color: entry.key.color,
      );
    }).toList();
  }
}
