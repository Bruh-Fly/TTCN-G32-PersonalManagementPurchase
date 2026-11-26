import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_checker/app_routes.dart';
import 'package:money_checker/models/account.dart';
import 'package:money_checker/models/budget.dart';
import 'package:money_checker/models/expense.dart';
import 'package:money_checker/screens/main_shell.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';

void main() {
  late Directory tempDirectory;

  setUpAll(() async {
    tempDirectory = await Directory.systemTemp.createTemp('undo-banner-test-');
    Hive.init(tempDirectory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();
  });

  Future<void> flushHive(WidgetTester tester) async {
    for (var i = 0; i < 2; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 80)),
      );
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets(
    'Xóa giao dịch hiện MaterialBanner ở trên cùng (không dùng SnackBar đáy), bấm + xóa banner & không tự khôi phục khi thêm giao dịch mới',
    timeout: const Timeout(Duration(seconds: 25)),
    (tester) async {
      final box = HiveService.getBox();
      await tester.runAsync(() => box.clear());
      final now = DateTime.now();
      final cat = CategoryService.ofType(false).first;
      await tester.runAsync(
        () => box.add(
          Expense(
            title: cat.name,
            amount: 111000,
            date: DateTime(now.year, now.month, now.day),
            category: cat.name,
            categoryId: cat.id,
            isIncome: false,
          ),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: const MainShell(),
        ),
      );
      await tester.pump();

      // 1. Xóa giao dịch 111.000 qua nút xóa + xác nhận
      await tester.tap(find.byIcon(Icons.delete));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Xóa'));
      await flushHive(tester);

      expect(box.length, 0);
      expect(find.byType(MaterialBanner), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('Hoàn tác'), findsOneWidget);

      // 2. Bấm nút + mở màn Thêm giao dịch -> MaterialBanner biến mất ngay
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(MaterialBanner), findsNothing);

      // 3. Thêm giao dịch mới 222.000 -> giao dịch 111.000 KHÔNG bị khôi phục
      await tester.tap(find.text(cat.name));
      await tester.pump();
      await tester.tap(find.text('2'));
      await tester.pump();
      await tester.tap(find.text('2'));
      await tester.pump();
      await tester.tap(find.text('2'));
      await tester.pump();
      await tester.tap(find.text('000'));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.check).last);
      await flushHive(tester);

      expect(box.length, 1);
      expect(box.values.single.amount, 222000);

      // 4. Xóa 222.000 và bấm chủ động "Hoàn tác" -> khôi phục lại đúng 222.000
      await tester.tap(find.byIcon(Icons.delete));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Xóa'));
      await flushHive(tester);
      expect(box.length, 0);

      await tester.tap(find.text('Hoàn tác'));
      await flushHive(tester);
      expect(box.length, 1);
      expect(box.values.single.amount, 222000);
    },
  );
}
