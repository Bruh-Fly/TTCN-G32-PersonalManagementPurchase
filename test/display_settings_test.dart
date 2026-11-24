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
import 'package:money_checker/services/display_settings_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('display-settings-test-');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    final expenseBox = await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();

    await expenseBox.add(
      Expense(
        title: 'Ăn uống cuối tuần',
        category: 'Đồ ăn',
        amount: 250000,
        date: DateTime.now(),
        isIncome: false,
      ),
    );
  });

  test('Người dùng cũ chưa có khóa cài đặt rơi về mặc định Vừa, không lỗi', () {
    expect(DisplaySettingsService.textScaleLevel, TextScaleLevel.medium);
    expect(DisplaySettingsService.textScale, 1.0);
    expect(DisplaySettingsService.iconSizeLevel, IconSizeLevel.medium);
    expect(DisplaySettingsService.iconSize, 24.0);

    // Giá trị lạ / hỏng cũng rơi về mặc định an toàn
    expect(TextScaleLevel.fromStorage('unknown'), TextScaleLevel.medium);
    expect(IconSizeLevel.fromStorage(12345), IconSizeLevel.medium);
  });

  test('Lưu/đọc cỡ chữ 4 mức, cỡ icon 3 mức và clamp textScaler trong [0.8, 2.0]', () async {
    await DisplaySettingsService.setTextScaleLevel(TextScaleLevel.small);
    expect(DisplaySettingsService.textScale, 0.85);
    expect(DisplaySettingsService.effectiveTextScale(0.7), 0.8);

    await DisplaySettingsService.setTextScaleLevel(TextScaleLevel.extraLarge);
    expect(DisplaySettingsService.textScale, 1.3);
    expect(DisplaySettingsService.effectiveTextScale(1.0), closeTo(1.3, 0.001));
    expect(DisplaySettingsService.effectiveTextScale(1.8), 2.0);

    await DisplaySettingsService.setIconSizeLevel(IconSizeLevel.small);
    expect(DisplaySettingsService.iconSize, 20.0);
    await DisplaySettingsService.setIconSizeLevel(IconSizeLevel.large);
    expect(DisplaySettingsService.iconSize, 28.0);

    // Khôi phục mặc định trước khi chạy widget test
    await DisplaySettingsService.setTextScaleLevel(TextScaleLevel.medium);
    await DisplaySettingsService.setIconSizeLevel(IconSizeLevel.medium);
  });

  testWidgets(
    'Mức Rất lớn (1.3) + Cỡ icon Lớn (28) không overflow ở Home, thanh điều hướng và Thêm giao dịch (320dp)',
    timeout: const Timeout(Duration(seconds: 25)),
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final errors = <FlutterErrorDetails>[];
      final prev = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details);
      addTearDown(() => FlutterError.onError = prev);

      Widget wrap(Widget child) => MaterialApp(
        theme: AppTheme.light(iconSize: IconSizeLevel.large.size),
        onGenerateRoute: AppRoutes.onGenerateRoute,
        builder: (ctx, w) {
          final mq = MediaQuery.of(ctx);
          return MediaQuery(
            data: mq.copyWith(
              textScaler: TextScaler.linear(TextScaleLevel.extraLarge.factor),
            ),
            child: w!,
          );
        },
        home: child,
      );

      // 1. MainShell (HomeScreen + CenterFabNavBar)
      await tester.pumpWidget(wrap(const MainShell()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      // 2. AddExpenseScreen (kể cả mở bàn phím số)
      await tester.pumpWidget(wrap(const AddExpenseScreen()));
      await tester.pump();
      final firstCat = CategoryService.ofType(false).first.name;
      await tester.tap(find.text(firstCat).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      expect(
        errors,
        isEmpty,
        reason: errors.map((e) => e.exceptionAsString()).join('\n'),
      );
    },
  );
}
