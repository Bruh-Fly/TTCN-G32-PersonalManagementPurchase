import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_checker/models/account.dart';
import 'package:money_checker/models/budget.dart';
import 'package:money_checker/models/expense.dart';
import 'package:money_checker/screens/report_screen.dart';
import 'package:money_checker/services/budget_service.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/currency_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';
import 'package:money_checker/utils/ui_helpers.dart';
import 'package:money_checker/widgets/budget_widgets.dart';

void main() {
  late Directory tempDir;
  final now = DateTime.now();

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('report-budget-ring-');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    final expenseBox = await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    final budgetBox = await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();
    await CurrencyService.setPrimaryCurrency('VND');

    // Chỉ cài ngân sách cho từng danh mục (chưa cài __monthly__) + có chi tiêu trong tháng hiện tại
    await budgetBox.addAll([
      Budget(
        id: 'b_food',
        category: 'Đồ ăn',
        amountLimit: 2000000,
        month: now.month,
        year: now.year,
      ),
      Budget(
        id: 'b_move',
        category: 'Đi lại',
        amountLimit: 1000000,
        month: now.month,
        year: now.year,
      ),
    ]);
    await expenseBox.add(
      Expense(
        title: 'Đồ ăn',
        category: 'Đồ ăn',
        amount: 1500000,
        date: now,
        isIncome: false,
      ),
    );
  });

  testWidgets(
    'ReportScreen hiển thị vòng ngân sách khi chỉ cài ngân sách danh mục và tự cập nhật khi đổi/xóa ngân sách',
    timeout: const Timeout(Duration(seconds: 25)),
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(theme: AppTheme.light(), home: const ReportScreen()),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      // 1. Có 2 ngân sách danh mục (2tr + 1tr = 3tr), đã chi 1.5tr -> 50%, không phải "--"
      final ring = tester.widget<BudgetRing>(find.byType(BudgetRing));
      expect(ring.summary.hasBudget, isTrue);
      expect(ring.summary.limit, 3000000);
      expect(ring.summary.spent, 1500000);
      expect(ring.summary.ratio, closeTo(0.5, 0.001));
      expect(find.text(fmtPercent(50)), findsOneWidget);

      // 2. Cập nhật ngân sách danh mục trực tiếp -> ReportScreen cập nhật ngay không cần chuyển tab
      await tester.runAsync(() async {
        await BudgetService.setBudget('Đồ ăn', 500000, now.month, now.year);
      });
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      // Tổng mới: 500k + 1tr = 1.5tr, đã chi 1.5tr -> 100% (Bội chi)
      final updatedRing = tester.widget<BudgetRing>(find.byType(BudgetRing));
      expect(updatedRing.summary.limit, 1500000);
      expect(updatedRing.summary.status, BudgetStatus.exceeded);
      expect(find.text(fmtPercent(100)), findsOneWidget);

      // 3. Xóa hết ngân sách tháng này -> hiển thị trạng thái hợp lý ("--"), không crash / chia cho 0
      await tester.runAsync(() async {
        await BudgetService.removeBudget('Đồ ăn', now.month, now.year);
        await BudgetService.removeBudget('Đi lại', now.month, now.year);
      });
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      final emptyRing = tester.widget<BudgetRing>(find.byType(BudgetRing));
      expect(emptyRing.summary.hasBudget, isFalse);
      expect(emptyRing.summary.limit, 0);
      expect(emptyRing.summary.ratio, 0);
      expect(find.text('--'), findsOneWidget);
    },
  );
}
