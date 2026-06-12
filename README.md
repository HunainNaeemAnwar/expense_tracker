# 💰 Expense Tracker

A clean and modern Flutter expense tracker app to manage your daily spending with budget tracking and visual insights.

## Features

- **Add Expenses** — Log expenses with title, amount, category, date, and optional notes
- **Categories** — Food, Transport, Shopping, Entertainment, Bills, Health, Education, Other (each with unique icon & color)
- **Monthly Budget** — Set a monthly budget and track your remaining balance with a progress bar
- **Pie Chart** — Visual breakdown of spending by category
- **Search & Filter** — Quickly search expenses or filter by category
- **Delete Expenses** — Swipe or tap to remove entries

## Screenshots

*(Add screenshots here)*

## Tech Stack

| Package   | Usage                  |
|-----------|------------------------|
| Flutter   | UI framework (Material 3) |
| Provider  | State management       |
| fl_chart  | Pie chart visualization |
| intl      | Date & currency formatting |

## Getting Started

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/flutter-expense-tracker.git

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Project Structure

```
lib/
├── main.dart                     # App entry point & theme
├── models/
│   ├── expense.dart              # Expense data model
│   └── expense_category.dart     # Category enum (icon, color, label)
├── providers/
│   └── expense_provider.dart     # ChangeNotifier state management
├── screens/
│   ├── home_screen.dart          # Main screen with list, search, budget card
│   └── add_expense_screen.dart   # Form to add new expense
└── widgets/
    ├── budget_card.dart          # Budget progress card with gradient
    ├── category_chart.dart       # Pie chart breakdown
    └── expense_tile.dart         # Individual expense list tile
```
