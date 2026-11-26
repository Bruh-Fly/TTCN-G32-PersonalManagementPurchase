import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_checker/app_routes.dart';
import 'package:money_checker/models/account.dart';
import 'package:money_checker/models/budget.dart';
import 'package:money_checker/models/expense.dart';
import 'package:money_checker/screens/account_screen.dart';
import 'package:money_checker/screens/account_transactions_screen.dart';
import 'package:money_checker/screens/add_account_screen.dart';
import 'package:money_checker/screens/add_expense_screen.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';
import 'package:money_checker/widgets/account/account_month_bar.dart';
import 'package:money_checker/widgets/home/month_summary_header.dart';

void main() {
  late Directory tempDirectory;

  setUpAll(() async {
    tempDirectory = await Directory.systemTemp.createTemp(
      'account-detail-test-',
    );
    Hive.init(tempDirectory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();

    final now = DateTime.now();
    await HiveService.getAccountBox().put(
      'acc-mb',
      Account(
        id: 'acc-mb',
        name: 'MB',
        balance: 2000000,
        currencyCode: 'VND',
        currencyName: 'Việt Nam Đồng',
        currencySymbol: '₫',
        type: 'Ngân hàng',
        iconCode: Icons.account_balance.codePoint,
      ),
    );
    await HiveService.getAccountBox().put(
      'acc-cash',
      Account(
        id: 'acc-cash',
        name: 'Tiền mặt',
        balance: 500000,
        currencyCode: 'VND',
        currencyName: 'Việt Nam Đồng',
        currencySymbol: '₫',
        type: 'Tiền mặt',
        iconCode: Icons.wallet.codePoint,
      ),
    );

    final firstCat = CategoryService.ofType(false).first;
    await HiveService.getBox().add(
      Expense(
        title: firstCat.name,
        amount: 120000,
        date: DateTime(now.year, now.month, now.day),
        category: firstCat.name,
        categoryId: firstCat.id,
        isIncome: false,
        accountId: 'acc-mb',
        note: 'Ăn trưa MB',
      ),
    );
    // Giao dịch Số tiền ban đầu -> hiện icon lục giác & không tính vào Chi tiêu / Thu nhập
    await HiveService.getBox().add(
      Expense(
        title: 'Số tiền ban đầu',
        amount: 5000000,
        date: DateTime(now.year, now.month, now.day),
        category: 'Số tiền ban đầu',
        categoryId: 'initial_balance',
        transactionType: 'initial_balance',
        isIncome: true,
        accountId: 'acc-mb',
      ),
    );
    await HiveService.getBox().add(
      Expense(
        title: firstCat.name,
        amount: 99000,
        date: DateTime(now.year, now.month, now.day),
        category: firstCat.name,
        categoryId: firstCat.id,
        isIncome: false,
        accountId: 'acc-cash',
        note: 'Chi tiền mặt',
      ),
    );
  });

  Future<void> flushHive(WidgetTester tester) async {
    for (var i = 0; i < 3; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 80)),
      );
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets(
    'AccountTransactionsScreen: dùng AccountMonthBar gọn (không MonthSummaryHeader, không ký hiệu ₫), không hiện SnackBar sau thêm/xóa, hỗ trợ Số tiền ban đầu & chuyển tháng',
    timeout: const Timeout(Duration(seconds: 25)),
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: const Scaffold(body: AccountScreen()),
        ),
      );
      await tester.pump();

      // 1. Bấm vào tài khoản MB -> mở màn Chi tiết tài khoản
      await tester.tap(find.text('MB'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(AccountTransactionsScreen), findsOneWidget);
      expect(find.byType(AccountMonthBar), findsOneWidget);
      expect(find.byType(MonthSummaryHeader), findsNothing);
      expect(find.text('Chi tiết'), findsOneWidget);
      expect(find.text('MB'), findsOneWidget);
      expect(find.text('2.000.000'), findsOneWidget);
      expect(find.byIcon(Icons.payments_outlined), findsOneWidget);

      // Giao dịch của MB hiển thị KHÔNG có ký hiệu ₫, Số tiền ban đầu có icon lục giác & không tính vào Thu nhập (Thu nhập: 0)
      expect(find.text('-120.000'), findsOneWidget);
      expect(find.text('-99.000'), findsNothing);
      expect(find.text('Số tiền ban đầu'), findsOneWidget);
      expect(find.byIcon(Icons.hexagon_outlined), findsOneWidget);
      expect(find.text('Chi tiêu: 120.000'), findsWidgets);
      expect(find.text('Thu nhập: 0'), findsOneWidget);

      // 2. Bấm icon bút chì cạnh số dư -> mở AddAccountScreen
      await tester.tap(find.byTooltip('Sửa tài khoản'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AddAccountScreen), findsOneWidget);

      // Quay lại màn Chi tiết tài khoản
      Navigator.of(tester.element(find.byType(AddAccountScreen))).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AccountTransactionsScreen), findsOneWidget);

      // 3. Bấm nút + -> mở AddExpenseScreen (initialAccountId='acc-mb', showSuccessSnackBar=false)
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      final addScreen = tester.widget<AddExpenseScreen>(
        find.byType(AddExpenseScreen),
      );
      expect(addScreen.initialAccountId, 'acc-mb');
      expect(addScreen.showSuccessSnackBar, isFalse);

      final firstCat = CategoryService.ofType(false).first;
      await tester.tap(find.text(firstCat.name));
      await tester.pump();
      await tester.tap(find.text('5'));
      await tester.pump();
      await tester.tap(find.text('0'));
      await tester.pump();
      await tester.tap(find.text('000'));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.check).last);
      await flushHive(tester);

      // Quay lại màn Chi tiết, số dư cập nhật (2.000.000 -> 1.950.000) & KHÔNG hiện SnackBar "Đã thêm giao dịch"
      expect(find.byType(AccountTransactionsScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.byType(MaterialBanner), findsNothing);
      expect(find.text('1.950.000'), findsOneWidget);
      expect(find.text('Chi tiêu: 170.000'), findsWidgets);

      // 4. Vuốt xóa giao dịch -50.000 + xác nhận -> xóa hẳn ngay, KHÔNG hiện SnackBar / MaterialBanner hoàn tác
      await tester.drag(find.text('-50.000'), const Offset(-400, 0));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Xóa'));
      await flushHive(tester);

      expect(find.text('-50.000'), findsNothing);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.byType(MaterialBanner), findsNothing);
      expect(find.text('2.000.000'), findsOneWidget);

      // 5. Bấm nút chuyển tháng trước -> thấy chữ nhỏ gọn (không icon biên lai to) + nút + vẫn hiển thị
      final now = DateTime.now();
      final prevMonth = now.month == 1 ? 12 : now.month - 1;
      final prevYear = now.month == 1 ? now.year - 1 : now.year;
      final prevMonthLabel = find.text('thg $prevMonth $prevYear');
      await tester.scrollUntilVisible(
        prevMonthLabel,
        150,
        scrollable: find.descendant(
          of: find.byType(AccountTransactionsScreen),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.tap(prevMonthLabel);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byIcon(Icons.receipt_long_outlined), findsNothing);
      expect(find.text('Chưa có giao dịch'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsOneWidget);
    },
  );
}
