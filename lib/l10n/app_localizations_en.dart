// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Money Checker';

  @override
  String get navHome => 'Home';

  @override
  String get navChart => 'Charts';

  @override
  String get navReport => 'Reports';

  @override
  String get navProfile => 'Profile';

  @override
  String get expense => 'Expense';

  @override
  String get income => 'Income';

  @override
  String get transfer => 'Transfer';

  @override
  String get balance => 'Balance';

  @override
  String get search => 'Search';

  @override
  String get selectMonth => 'Select month';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get undo => 'Undo';

  @override
  String get close => 'Close';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get apply => 'Apply';

  @override
  String get clearFilter => 'Clear';

  @override
  String get all => 'All';

  @override
  String get today => 'Today';

  @override
  String get emptyMonthMessage => 'No transactions yet this month';

  @override
  String get addFirstTransaction => 'Add first transaction';

  @override
  String get addTransaction => 'Add transaction';

  @override
  String get saveTransaction => 'Save transaction';

  @override
  String get editTransaction => 'Edit transaction';

  @override
  String get deleteTransaction => 'Delete transaction';

  @override
  String get confirmDeleteTitle => 'Confirm delete';

  @override
  String get confirmDeleteTransaction =>
      'Do you want to delete this transaction?';

  @override
  String deletedTransactionMessage(String category) {
    return 'Deleted \"$category\"';
  }

  @override
  String get deleteTransactionFailed =>
      'Could not delete transaction. Please try again.';

  @override
  String get transactionAdded => 'Transaction added';

  @override
  String get transactionUpdated => 'Transaction updated';

  @override
  String get expenseOverdrawn => 'Expense exceeded the account balance';

  @override
  String get saveTransactionFailed =>
      'Could not save transaction. Please try again.';

  @override
  String get errorMaxDigits => 'Maximum number of digits reached.';

  @override
  String get errorSelectTransferAccounts =>
      'Please select both source and destination accounts.';

  @override
  String get errorSelectCategory => 'Please select a category.';

  @override
  String get errorInvalidAmount => 'Please enter an amount greater than 0.';

  @override
  String get receivedAmountLabel => 'Received';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileSubtitle => 'Personal finance manager';

  @override
  String get searchTransactions => 'Search transactions';

  @override
  String get manageCategories => 'Manage categories';

  @override
  String categoryCount(int count) {
    return '$count categories';
  }

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsDisplay => 'Display';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String get settingsIconSize => 'Icon size';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeExtraLarge => 'Extra large';

  @override
  String get primaryCurrency => 'Primary currency';

  @override
  String primaryCurrencyChanged(String code, String symbol) {
    return 'Primary currency changed to $code ($symbol).';
  }

  @override
  String get exchangeRates => 'Exchange rates';

  @override
  String get exchangeRatesSubtitle => 'Manually adjust currency exchange rates';

  @override
  String get backupJson => 'Backup data (JSON)';

  @override
  String get backupNever => 'Never backed up';

  @override
  String backupLastAt(String time) {
    return 'Last backup: $time';
  }

  @override
  String get backupCreated => 'JSON backup file created.';

  @override
  String get backupExportFailed => 'Could not export backup. Please try again.';

  @override
  String get restoreJson => 'Restore data (JSON)';

  @override
  String get restoreSubtitle => 'Supports safe merge or full replace';

  @override
  String get restoreModeTitle => 'Choose restore mode';

  @override
  String restoreModeContent(
    int version,
    int expenses,
    int accounts,
    int categories,
    int budgets,
  ) {
    return 'Valid backup file (v$version):\n• $expenses transactions\n• $accounts accounts\n• $categories categories\n• $budgets budgets\n\nWould you like to merge or replace all current data?';
  }

  @override
  String get restoreMerge => 'Merge (skip duplicates)';

  @override
  String get restoreReplaceAll => 'Replace all';

  @override
  String get restoreReplaceConfirmTitle => 'Confirm data replacement';

  @override
  String get restoreReplaceConfirmContent =>
      'All current transactions, accounts, categories, and budgets will be replaced with this backup. The app will automatically create a safety backup of your current data first.';

  @override
  String get restoreReplaceAction => 'Replace';

  @override
  String restoreReplaceSuccess(int expenses, int accounts) {
    return 'Restored $expenses transactions and $accounts accounts.';
  }

  @override
  String restoreMergeSuccess(int expenses, int accounts, int skipped) {
    return 'Merged $expenses transactions and $accounts accounts (skipped $skipped duplicates).';
  }

  @override
  String get restoreFailed =>
      'Could not restore data. Your existing data remains unchanged.';

  @override
  String get pinChange => 'Change PIN';

  @override
  String get pinEnable => 'Enable PIN lock';

  @override
  String get pinEnabledSubtitle => 'Require PIN when reopening the app';

  @override
  String get pinDisabledSubtitle => 'Lock the app with a PIN';

  @override
  String get pinDisable => 'Disable PIN lock';

  @override
  String get pinEnterCurrent => 'Enter current PIN';

  @override
  String get pinConfirm => 'Confirm PIN';

  @override
  String get pinEnterNew => 'Enter new PIN';

  @override
  String get pinCreate4Digit => 'Create 4-digit PIN';

  @override
  String get pinStorageNote =>
      'Your PIN is stored as a SHA-256 hash with a cryptographically secure random salt on this device.';

  @override
  String get pinUnlockTitle => 'Unlock Money Checker';

  @override
  String pinLockoutMessage(String time) {
    return 'Too many failed attempts. Try again in $time.';
  }

  @override
  String pinWrongRemaining(int count) {
    return 'Incorrect PIN. $count attempts remaining.';
  }

  @override
  String get biometricTitle => 'Fingerprint / Face unlock';

  @override
  String get biometricSubtitle =>
      'Unlock quickly with biometrics, with PIN always available as fallback';

  @override
  String get biometricEnableReason => 'Authenticate to enable biometric unlock';

  @override
  String get biometricUnlockReason =>
      'Authenticate with biometrics to unlock Money Checker';

  @override
  String get biometricEnabledMessage => 'Biometric unlock enabled.';

  @override
  String get biometricButton => 'Use biometrics';

  @override
  String get privacyModeTitle => 'Privacy mode';

  @override
  String get privacyModeSubtitle =>
      'Hide screen in app switcher & block screenshots (Android)';

  @override
  String get aboutPrivacyTitle => 'About & Privacy';

  @override
  String get aboutPrivacySubtitle => 'Version 1.0.0 • Offline data policy';

  @override
  String get accountDetailTitle => 'Details';

  @override
  String get accountNotFound => 'Account not found or has been deleted';

  @override
  String get editAccount => 'Edit account';

  @override
  String get addAccount => 'Add account';

  @override
  String get manageAccounts => 'Manage accounts';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete account?';

  @override
  String deleteAccountContent(String name) {
    return 'Remove \"$name\" from your accounts?';
  }

  @override
  String get deleteAccountInUse =>
      'Cannot delete an account that is used in transactions.';

  @override
  String get noAccountsYet => 'No accounts yet';

  @override
  String get noTransactionsYet => 'No transactions yet';

  @override
  String netWorth(String currency) {
    return 'Net worth ($currency)';
  }

  @override
  String foreignCurrencyNote(String currency) {
    return 'Estimated conversion to $currency using rates in Settings.';
  }

  @override
  String get assets => 'Assets';

  @override
  String get liabilities => 'Liabilities';

  @override
  String get guide => 'Guide';

  @override
  String get manageAccountsGuide =>
      'Use the pin icon to set your default account. You can edit, delete, or reorder accounts.';

  @override
  String get pinDefault => 'Pin as default';

  @override
  String monthShortLabel(int month, int year) {
    return 'M$month $year';
  }

  @override
  String dayMonthLabel(int day, int month) {
    return '$day M$month';
  }

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get initialBalanceLabel => 'Initial balance';

  @override
  String monthFullLabel(int month, int year) {
    return 'Month $month / $year';
  }

  @override
  String get monthPickerTitle => 'Select month & year';

  @override
  String get exportExcel => 'Export Excel';

  @override
  String get exportExcelFailed =>
      'Could not export Excel file. Please try again.';

  @override
  String get searchHint => 'Title, note, category';

  @override
  String get filter => 'Filter';

  @override
  String get filterTransactionsTitle => 'Filter transactions';

  @override
  String get selectDateRange => 'Select date range';

  @override
  String get transactionType => 'Transaction type';

  @override
  String get category => 'Category';

  @override
  String get allCategories => 'All categories';

  @override
  String get account => 'Account';

  @override
  String get allAccounts => 'All accounts';

  @override
  String get minAmount => 'Min amount';

  @override
  String get maxAmount => 'Max amount';

  @override
  String get noMatchingTransactions => 'No matching transactions found';

  @override
  String get reportTabAnalytics => 'Analytics';

  @override
  String get reportTabAccounts => 'Accounts';

  @override
  String get monthlyStats => 'Monthly summary';

  @override
  String get monthlyBudget => 'Monthly budget';

  @override
  String get remaining => 'Remaining';

  @override
  String get budget => 'Budget';

  @override
  String get budgetManageTitle => 'Budget management';

  @override
  String get budgetSettingsTitle => 'Budget settings';

  @override
  String get chartNoData => 'No data for this period';

  @override
  String get chartTopCategories => 'Top categories';

  @override
  String get chartSelectPeriod => 'Select period';

  @override
  String get chartWeek => 'Week';

  @override
  String get chartMonth => 'Month';

  @override
  String get chartYear => 'Year';

  @override
  String get excelSheetName => 'Transactions';

  @override
  String get excelColDate => 'Date';

  @override
  String get excelColType => 'Type';

  @override
  String get excelColTitle => 'Title';

  @override
  String get excelColNote => 'Note';

  @override
  String get excelColCategory => 'Category';

  @override
  String get excelColSourceAccount => 'Source Account';

  @override
  String get excelColTargetAccount => 'Target Account';

  @override
  String get excelColAmount => 'Amount';

  @override
  String get excelColReceivedAmount => 'Received Amount';

  @override
  String get excelShareText => 'Money Checker Transactions';
}
