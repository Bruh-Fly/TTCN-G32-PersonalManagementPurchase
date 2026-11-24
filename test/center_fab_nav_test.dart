import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_checker/app_routes.dart';
import 'package:money_checker/models/account.dart';
import 'package:money_checker/models/budget.dart';
import 'package:money_checker/models/expense.dart';
import 'package:money_checker/screens/add_expense_screen.dart';
import 'package:money_checker/screens/main_shell.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';
import 'package:money_checker/widgets/common/center_fab_nav_bar.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('center-fab-nav-test-');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    final expenseBox = await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();

    final now = DateTime.now();
    // Tạo danh sách dài 15 giao dịch để kiểm tra cuộn qua khỏi nút "+" ở màn 320dp
    for (var i = 0; i < 15; i++) {
      await expenseBox.add(
        Expense(
          title: 'Giao dịch cuối #$i',
          category: 'Đồ ăn',
          note: 'Mục số $i',
          amount: 1000.0 + i * 100,
          date: now.subtract(Duration(minutes: i)),
          isIncome: false,
        ),
      );
    }
  });

  testWidgets(
    'MainShell có đúng 1 nút + ở giữa (>=56dp), mở AddExpenseScreen và không che mục cuối ở 320dp',
    timeout: const Timeout(Duration(seconds: 25)),
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: const MainShell(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // 1. Đúng 1 nút +, vùng chạm >= 56dp, nằm chính giữa ngang màn 320dp
      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);
      final fabRect = tester.getRect(fabFinder);
      expect(fabRect.width, greaterThanOrEqualTo(56));
      expect(fabRect.height, greaterThanOrEqualTo(56));
      expect(fabRect.center.dx, closeTo(160, 2));

      // 2. Cuộn danh sách Home dài xuống đáy -> mục cuối (-2.400 ₫) nằm trên mép trên nút +
      final lastItem = find.text('-2.400 ₫');
      await tester.scrollUntilVisible(
        lastItem,
        250,
        scrollable: find.descendant(
          of: find.byType(CustomScrollView),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.pump();
      // Kéo thêm hết khoảng padding đáy
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -250));
      await tester.pump();
      final lastItemRect = tester.getRect(lastItem);
      expect(lastItemRect.bottom, lessThanOrEqualTo(fabRect.top));

      // 3. Chuyển sang Báo cáo -> Tài khoản: nút "Quản lý tài khoản" không bị nút + che
      await tester.tap(find.text('Báo cáo'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Tài khoản'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      final manageBtn = find.text('Quản lý tài khoản');
      expect(manageBtn, findsOneWidget);
      final manageRect = tester.getRect(manageBtn);
      expect(manageRect.bottom, lessThanOrEqualTo(fabRect.top));

      // 4. Bấm nút + -> mở AddExpenseScreen, không còn thanh dưới và không còn nút +
      await tester.tap(fabFinder);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AddExpenseScreen), findsOneWidget);
      expect(find.byType(CenterFabNavBar), findsNothing);
      expect(find.byType(FloatingActionButton), findsNothing);
    },
  );
}
