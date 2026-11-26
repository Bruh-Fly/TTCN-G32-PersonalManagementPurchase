import '../models/expense.dart';
import 'currency_service.dart';

class DailyTransactionGroup {
  final DateTime date;
  final List<Expense> items;
  final double totalIncome;
  final double totalExpense;
  final String currencyCode;

  const DailyTransactionGroup({
    required this.date,
    required this.items,
    required this.totalIncome,
    required this.totalExpense,
    required this.currencyCode,
  });
}

class MonthlySummary {
  final List<Expense> items;
  final double totalIncome;
  final double totalExpense;
  final String currencyCode;
  final bool hasForeignCurrency;

  const MonthlySummary({
    required this.items,
    required this.totalIncome,
    required this.totalExpense,
    required this.currencyCode,
    this.hasForeignCurrency = false,
  });

  double get balance =>
      CurrencyService.subtract(totalIncome, totalExpense, currencyCode);
}

/// Nguồn chân lý duy nhất để lọc giao dịch theo tháng và tính tổng thu/chi/số dư
/// quy đổi về tiền tệ chính hiện tại. Giao dịch chuyển khoản không bao giờ tính vào thu/chi.
class TransactionSummaryService {
  TransactionSummaryService._();

  static bool isInMonth(Expense expense, int month, int year) =>
      expense.date.month == month && expense.date.year == year;

  /// Nhận diện giao dịch "Số tiền ban đầu" (không tính vào Thu nhập/Chi tiêu của tháng/ngày).
  static bool isInitialBalance(Expense item) {
    if (item.transactionType == 'initial_balance' ||
        item.categoryId == 'initial_balance') {
      return true;
    }
    final cat = item.category.trim().toLowerCase();
    final title = item.title.trim().toLowerCase();
    return cat == 'số tiền ban đầu' ||
        cat == 'initial balance' ||
        title == 'số tiền ban đầu' ||
        title == 'initial balance';
  }

  static List<Expense> forMonth(
    Iterable<Expense> all,
    int month,
    int year,
  ) => all.where((e) => isInMonth(e, month, year)).toList();

  static MonthlySummary summarizeMonth(
    Iterable<Expense> all,
    int month,
    int year,
  ) {
    final primary = CurrencyService.primaryCurrency;
    final items = <Expense>[];
    var income = 0.0;
    var expense = 0.0;
    var hasForeign = false;

    for (final item in all) {
      if (!isInMonth(item, month, year)) continue;
      items.add(item);
      if (item.isTransfer || isInitialBalance(item)) continue;
      final itemCode = CurrencyService.effectiveCode(item.accountCurrencyCode);
      if (itemCode != primary) hasForeign = true;
      final converted = CurrencyService.convert(
        item.amount,
        from: itemCode,
        to: primary,
      );
      if (item.isIncome) {
        income = CurrencyService.add(income, converted, primary);
      } else {
        expense = CurrencyService.add(expense, converted, primary);
      }
    }
    return MonthlySummary(
      items: items,
      totalIncome: income,
      totalExpense: expense,
      currencyCode: primary,
      hasForeignCurrency: hasForeign,
    );
  }

  static double totalIncome(Iterable<Expense> all, int month, int year) {
    final primary = CurrencyService.primaryCurrency;
    var total = 0.0;
    for (final item in all) {
      if (isInMonth(item, month, year) && item.isIncome && !item.isTransfer) {
        final converted = CurrencyService.toPrimary(
          item.amount,
          from: item.accountCurrencyCode,
        );
        total = CurrencyService.add(total, converted, primary);
      }
    }
    return total;
  }

  static double totalExpense(Iterable<Expense> all, int month, int year) {
    final primary = CurrencyService.primaryCurrency;
    var total = 0.0;
    for (final item in all) {
      if (isInMonth(item, month, year) && item.isExpense) {
        final converted = CurrencyService.toPrimary(
          item.amount,
          from: item.accountCurrencyCode,
        );
        total = CurrencyService.add(total, converted, primary);
      }
    }
    return total;
  }

  static MonthlySummary summarizeAccountMonth(
    Iterable<Expense> all, {
    required String accountId,
    required String currencyCode,
    required int month,
    required int year,
  }) {
    final code = CurrencyService.effectiveCode(currencyCode);
    final items = <Expense>[];
    var income = 0.0;
    var expense = 0.0;

    for (final item in all) {
      if (!isInMonth(item, month, year)) continue;
      final belongsToAccount =
          item.accountId == accountId ||
          (item.isTransfer && item.transferToAccountId == accountId);
      if (!belongsToAccount) continue;
      items.add(item);
      if (item.isTransfer || isInitialBalance(item)) continue;
      final itemCode = CurrencyService.effectiveCode(
        item.accountCurrencyCode.isNotEmpty ? item.accountCurrencyCode : code,
      );
      final converted = itemCode == code
          ? item.amount
          : CurrencyService.convert(item.amount, from: itemCode, to: code);
      if (item.isIncome) {
        income = CurrencyService.add(income, converted, code);
      } else {
        expense = CurrencyService.add(expense, converted, code);
      }
    }
    return MonthlySummary(
      items: items,
      totalIncome: income,
      totalExpense: expense,
      currencyCode: code,
      hasForeignCurrency: false,
    );
  }

  /// Nhóm danh sách giao dịch theo ngày (mới nhất lên đầu) và tính tổng thu/chi mỗi ngày.
  /// Giao dịch chuyển khoản vẫn hiện trong danh sách ngày nhưng không cộng vào tổng thu/chi.
  static List<DailyTransactionGroup> groupByDay(
    Iterable<Expense> items, {
    String? currencyCode,
  }) {
    final targetCode = currencyCode != null && currencyCode.isNotEmpty
        ? CurrencyService.effectiveCode(currencyCode)
        : CurrencyService.primaryCurrency;
    final grouped = <DateTime, List<Expense>>{};
    for (final item in items) {
      final dayKey = DateTime(item.date.year, item.date.month, item.date.day);
      grouped.putIfAbsent(dayKey, () => <Expense>[]).add(item);
    }

    final sortedDays = grouped.keys.toList()..sort((a, b) => b.compareTo(a));
    return sortedDays.map((day) {
      final dayItems = List<Expense>.from(grouped[day]!)
        ..sort((a, b) => b.date.compareTo(a.date));
      var income = 0.0;
      var expense = 0.0;
      for (final item in dayItems) {
        if (item.isTransfer || isInitialBalance(item)) continue;
        final itemCode = CurrencyService.effectiveCode(
          item.accountCurrencyCode.isNotEmpty
              ? item.accountCurrencyCode
              : targetCode,
        );
        final converted = itemCode == targetCode
            ? item.amount
            : CurrencyService.convert(
                item.amount,
                from: itemCode,
                to: targetCode,
              );
        if (item.isIncome) {
          income = CurrencyService.add(income, converted, targetCode);
        } else {
          expense = CurrencyService.add(expense, converted, targetCode);
        }
      }
      return DailyTransactionGroup(
        date: day,
        items: dayItems,
        totalIncome: income,
        totalExpense: expense,
        currencyCode: targetCode,
      );
    }).toList();
  }
}
