import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BudgetCard extends StatelessWidget {
  final double totalSpent;
  final double budget;
  final VoidCallback onEditBudget;

  const BudgetCard({
    super.key,
    required this.totalSpent,
    required this.budget,
    required this.onEditBudget,
  });

  @override
  Widget build(BuildContext context) {
    final progress = budget > 0 ? (totalSpent / budget) : 0.0;
    final remaining = budget - totalSpent;
    final currencyFormat =
        NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Monthly Budget',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                GestureDetector(
                  onTap: onEditBudget,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              currencyFormat.format(totalSpent),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'of ${currencyFormat.format(budget)}',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation(
                  progress > 0.8
                      ? Colors.red[300]
                      : progress > 0.5
                          ? Colors.orange[300]
                          : Colors.green[300],
                ),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              remaining >= 0
                  ? '${currencyFormat.format(remaining)} remaining'
                  : '${currencyFormat.format(remaining.abs())} over budget!',
              style: TextStyle(
                color: remaining >= 0
                    ? Colors.white.withValues(alpha: 0.7)
                    : Colors.red[200],
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
