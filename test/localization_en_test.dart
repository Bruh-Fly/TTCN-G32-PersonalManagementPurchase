import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_checker/l10n/app_localizations.dart';
import 'package:money_checker/l10n/app_localizations_en.dart';
import 'package:money_checker/models/account.dart';
import 'package:money_checker/models/budget.dart';
import 'package:money_checker/models/expense.dart';
import 'package:money_checker/screens/account_transactions_screen.dart';
import 'package:money_checker/screens/profile_screen.dart';
import 'package:money_checker/services/category_service.dart';
import 'package:money_checker/services/excel_service.dart';
import 'package:money_checker/services/hive_service.dart';
import 'package:money_checker/theme/app_theme.dart';

void main() {
  late Directory tempDirectory;

  setUpAll(() async {
    tempDirectory = await Directory.systemTemp.createTemp('l10n-en-test-');
    Hive.init(tempDirectory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(ExpenseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(AccountAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(BudgetAdapter());
    await Hive.openBox<Expense>(HiveService.boxName);
    await Hive.openBox<Account>('account_box');
    await Hive.openBox<Budget>('budget_box');
    await Hive.openBox<dynamic>('app_settings');
    await CategoryService.initialize();

    await HiveService.getAccountBox().put(
      'acc-en',
      Account(
        id: 'acc-en',
        name: 'Bank EN',
        balance: 1000,
        currencyCode: 'USD',
        currencyName: 'US Dollar',
        currencySymbol: '\$',
        type: 'Bank',
        iconCode: Icons.account_balance.codePoint,
      ),
    );
  });

  testWidgets('ProfileScreen hiển thị đầy đủ tiếng Anh khi Locale là en', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light(),
        home: const ProfileScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Search transactions'), findsOneWidget);
    expect(find.text('Manage categories'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Primary currency'), findsOneWidget);
    expect(find.text('Exchange rates'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Restore data (JSON)'), 300);
    expect(find.text('Backup data (JSON)'), findsOneWidget);
    expect(find.text('Restore data (JSON)'), findsOneWidget);
    expect(find.text('Tôi'), findsNothing);
    expect(find.text('Khôi phục dữ liệu (JSON)'), findsNothing);
  });

  testWidgets(
    'AccountTransactionsScreen hiển thị tiếng Anh khi Locale là en',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.light(),
          home: const AccountTransactionsScreen(accountId: 'acc-en'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Details'), findsOneWidget);
      expect(find.text('No transactions yet'), findsOneWidget);
      expect(find.text('Chi tiết'), findsNothing);
      expect(find.text('Chưa có giao dịch'), findsNothing);
    },
  );

  test(
    'ExcelService xuất tiêu đề cột, tên sheet và loại giao dịch bằng tiếng Anh',
    () async {
      final bytes = await ExcelService.buildXlsxBytes(
        [
          Expense(
            title: 'Coffee',
            amount: 5,
            date: DateTime(2026, 11, 26),
            category: 'Food',
            isIncome: false,
          ),
          Expense(
            title: 'Salary',
            amount: 2000,
            date: DateTime(2026, 11, 26),
            category: 'Salary',
            isIncome: true,
          ),
        ],
        labels: ExcelExportLabels.fromL10n(AppLocalizationsEn()),
      );

      final archive = ZipDecoder().decodeBytes(bytes);
      final workbook = utf8.decode(
        archive.findFile('xl/workbook.xml')!.content as List<int>,
      );
      final sheet = utf8.decode(
        archive.findFile('xl/worksheets/sheet1.xml')!.content as List<int>,
      );

      expect(workbook, contains('name="Transactions"'));
      expect(sheet, contains('Date'));
      expect(sheet, contains('Type'));
      expect(sheet, contains('Source Account'));
      expect(sheet, contains('Expense'));
      expect(sheet, contains('Income'));
      expect(sheet, isNot(contains('Chi tiêu')));
      expect(sheet, isNot(contains('Thu nhập')));
    },
  );
}
