import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sổ thu chi'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get navHome;

  /// No description provided for @navChart.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ'**
  String get navChart;

  /// No description provided for @navReport.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo'**
  String get navReport;

  /// No description provided for @navProfile.
  ///
  /// In vi, this message translates to:
  /// **'Tôi'**
  String get navProfile;

  /// No description provided for @expense.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiêu'**
  String get expense;

  /// No description provided for @income.
  ///
  /// In vi, this message translates to:
  /// **'Thu nhập'**
  String get income;

  /// No description provided for @transfer.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển khoản'**
  String get transfer;

  /// No description provided for @balance.
  ///
  /// In vi, this message translates to:
  /// **'Số dư'**
  String get balance;

  /// No description provided for @search.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm'**
  String get search;

  /// No description provided for @selectMonth.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tháng'**
  String get selectMonth;

  /// No description provided for @previousMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng trước'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng sau'**
  String get nextMonth;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get delete;

  /// No description provided for @undo.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tác'**
  String get undo;

  /// No description provided for @close.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get close;

  /// No description provided for @add.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get edit;

  /// No description provided for @apply.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng'**
  String get apply;

  /// No description provided for @clearFilter.
  ///
  /// In vi, this message translates to:
  /// **'Xóa lọc'**
  String get clearFilter;

  /// No description provided for @all.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get all;

  /// No description provided for @today.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get today;

  /// No description provided for @emptyMonthMessage.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chi tiêu nào trong tháng này'**
  String get emptyMonthMessage;

  /// No description provided for @addFirstTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Thêm giao dịch đầu tiên'**
  String get addFirstTransaction;

  /// No description provided for @addTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Thêm giao dịch'**
  String get addTransaction;

  /// No description provided for @saveTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Lưu giao dịch'**
  String get saveTransaction;

  /// No description provided for @editTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Sửa giao dịch'**
  String get editTransaction;

  /// No description provided for @deleteTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Xóa giao dịch'**
  String get deleteTransaction;

  /// No description provided for @confirmDeleteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận xóa'**
  String get confirmDeleteTitle;

  /// No description provided for @confirmDeleteTransaction.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có muốn xóa giao dịch này?'**
  String get confirmDeleteTransaction;

  /// No description provided for @deletedTransactionMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa giao dịch \"{category}\"'**
  String deletedTransactionMessage(String category);

  /// No description provided for @deleteTransactionFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể xóa giao dịch. Vui lòng thử lại.'**
  String get deleteTransactionFailed;

  /// No description provided for @transactionAdded.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm giao dịch'**
  String get transactionAdded;

  /// No description provided for @transactionUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật giao dịch'**
  String get transactionUpdated;

  /// No description provided for @expenseOverdrawn.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiêu đã vượt quá số dư tài khoản'**
  String get expenseOverdrawn;

  /// No description provided for @saveTransactionFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể lưu giao dịch. Vui lòng thử lại.'**
  String get saveTransactionFailed;

  /// No description provided for @errorMaxDigits.
  ///
  /// In vi, this message translates to:
  /// **'Đã đạt giới hạn tối đa chữ số cho số tiền.'**
  String get errorMaxDigits;

  /// No description provided for @errorSelectTransferAccounts.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chọn tài khoản nguồn và tài khoản đích.'**
  String get errorSelectTransferAccounts;

  /// No description provided for @errorSelectCategory.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng chọn danh mục.'**
  String get errorSelectCategory;

  /// No description provided for @errorInvalidAmount.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập số tiền lớn hơn 0.'**
  String get errorInvalidAmount;

  /// No description provided for @receivedAmountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get receivedAmountLabel;

  /// No description provided for @profileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tôi'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý chi tiêu cá nhân'**
  String get profileSubtitle;

  /// No description provided for @searchTransactions.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm giao dịch'**
  String get searchTransactions;

  /// No description provided for @manageCategories.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý danh mục'**
  String get manageCategories;

  /// No description provided for @categoryCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} danh mục'**
  String categoryCount(int count);

  /// No description provided for @settingsAppearance.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo hệ thống'**
  String get languageSystem;

  /// No description provided for @languageVietnamese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// No description provided for @languageEnglish.
  ///
  /// In vi, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @themeSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo hệ thống'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In vi, this message translates to:
  /// **'Sáng'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In vi, this message translates to:
  /// **'Tối'**
  String get themeDark;

  /// No description provided for @settingsDisplay.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị'**
  String get settingsDisplay;

  /// No description provided for @settingsTextSize.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ'**
  String get settingsTextSize;

  /// No description provided for @settingsIconSize.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ icon'**
  String get settingsIconSize;

  /// No description provided for @sizeSmall.
  ///
  /// In vi, this message translates to:
  /// **'Nhỏ'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In vi, this message translates to:
  /// **'Vừa'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In vi, this message translates to:
  /// **'Lớn'**
  String get sizeLarge;

  /// No description provided for @sizeExtraLarge.
  ///
  /// In vi, this message translates to:
  /// **'Rất lớn'**
  String get sizeExtraLarge;

  /// No description provided for @primaryCurrency.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tệ chính'**
  String get primaryCurrency;

  /// No description provided for @primaryCurrencyChanged.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi tiền tệ chính sang {code} ({symbol}).'**
  String primaryCurrencyChanged(String code, String symbol);

  /// No description provided for @exchangeRates.
  ///
  /// In vi, this message translates to:
  /// **'Tỷ giá tham khảo'**
  String get exchangeRates;

  /// No description provided for @exchangeRatesSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh tay tỷ giá quy đổi ngoại tệ'**
  String get exchangeRatesSubtitle;

  /// No description provided for @backupJson.
  ///
  /// In vi, this message translates to:
  /// **'Sao lưu dữ liệu (JSON)'**
  String get backupJson;

  /// No description provided for @backupNever.
  ///
  /// In vi, this message translates to:
  /// **'Chưa từng sao lưu'**
  String get backupNever;

  /// No description provided for @backupLastAt.
  ///
  /// In vi, this message translates to:
  /// **'Gần nhất: {time}'**
  String backupLastAt(String time);

  /// No description provided for @backupCreated.
  ///
  /// In vi, this message translates to:
  /// **'Đã tạo tệp sao lưu JSON.'**
  String get backupCreated;

  /// No description provided for @backupExportFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể xuất bản sao lưu. Vui lòng thử lại.'**
  String get backupExportFailed;

  /// No description provided for @restoreJson.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục dữ liệu (JSON)'**
  String get restoreJson;

  /// No description provided for @restoreSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hỗ trợ gộp hoặc thay thế an toàn'**
  String get restoreSubtitle;

  /// No description provided for @restoreModeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn cách khôi phục'**
  String get restoreModeTitle;

  /// No description provided for @restoreModeContent.
  ///
  /// In vi, this message translates to:
  /// **'Tệp sao lưu hợp lệ (v{version}):\n• {expenses} giao dịch\n• {accounts} tài khoản\n• {categories} danh mục\n• {budgets} ngân sách\n\nBạn muốn gộp thêm hay thay thế toàn bộ dữ liệu hiện tại?'**
  String restoreModeContent(
    int version,
    int expenses,
    int accounts,
    int categories,
    int budgets,
  );

  /// No description provided for @restoreMerge.
  ///
  /// In vi, this message translates to:
  /// **'Gộp (bỏ trùng)'**
  String get restoreMerge;

  /// No description provided for @restoreReplaceAll.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế toàn bộ'**
  String get restoreReplaceAll;

  /// No description provided for @restoreReplaceConfirmTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận thay thế dữ liệu'**
  String get restoreReplaceConfirmTitle;

  /// No description provided for @restoreReplaceConfirmContent.
  ///
  /// In vi, this message translates to:
  /// **'Toàn bộ giao dịch, tài khoản, danh mục và ngân sách hiện tại sẽ bị thay thế bằng bản sao lưu này. Ứng dụng sẽ tự động tạo bản sao lưu dự phòng dữ liệu hiện tại trước khi ghi.'**
  String get restoreReplaceConfirmContent;

  /// No description provided for @restoreReplaceAction.
  ///
  /// In vi, this message translates to:
  /// **'Thay thế'**
  String get restoreReplaceAction;

  /// No description provided for @restoreReplaceSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã khôi phục {expenses} giao dịch và {accounts} tài khoản.'**
  String restoreReplaceSuccess(int expenses, int accounts);

  /// No description provided for @restoreMergeSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã gộp thêm {expenses} giao dịch, {accounts} tài khoản (bỏ qua {skipped} mục trùng).'**
  String restoreMergeSuccess(int expenses, int accounts, int skipped);

  /// No description provided for @restoreFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể khôi phục dữ liệu. Dữ liệu cũ vẫn được giữ nguyên.'**
  String get restoreFailed;

  /// No description provided for @pinChange.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mã PIN'**
  String get pinChange;

  /// No description provided for @pinEnable.
  ///
  /// In vi, this message translates to:
  /// **'Bật khóa PIN'**
  String get pinEnable;

  /// No description provided for @pinEnabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu PIN khi mở lại ứng dụng'**
  String get pinEnabledSubtitle;

  /// No description provided for @pinDisabledSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Khóa ứng dụng bằng mã PIN'**
  String get pinDisabledSubtitle;

  /// No description provided for @pinDisable.
  ///
  /// In vi, this message translates to:
  /// **'Tắt khóa PIN'**
  String get pinDisable;

  /// No description provided for @pinEnterCurrent.
  ///
  /// In vi, this message translates to:
  /// **'Nhập PIN hiện tại'**
  String get pinEnterCurrent;

  /// No description provided for @pinConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận PIN'**
  String get pinConfirm;

  /// No description provided for @pinEnterNew.
  ///
  /// In vi, this message translates to:
  /// **'Nhập PIN mới'**
  String get pinEnterNew;

  /// No description provided for @pinCreate4Digit.
  ///
  /// In vi, this message translates to:
  /// **'Tạo mã PIN 4 số'**
  String get pinCreate4Digit;

  /// No description provided for @pinStorageNote.
  ///
  /// In vi, this message translates to:
  /// **'Mã PIN được lưu dưới dạng mã băm SHA-256 kèm salt ngẫu nhiên an toàn trên thiết bị.'**
  String get pinStorageNote;

  /// No description provided for @pinUnlockTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa Sổ thu chi'**
  String get pinUnlockTitle;

  /// No description provided for @pinLockoutMessage.
  ///
  /// In vi, this message translates to:
  /// **'Nhập sai quá nhiều lần. Thử lại sau {time}.'**
  String pinLockoutMessage(String time);

  /// No description provided for @pinWrongRemaining.
  ///
  /// In vi, this message translates to:
  /// **'PIN không chính xác. Còn {count} lần thử.'**
  String pinWrongRemaining(int count);

  /// No description provided for @biometricTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa bằng vân tay / khuôn mặt'**
  String get biometricTitle;

  /// No description provided for @biometricSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa nhanh bằng sinh trắc học, luôn hỗ trợ dự phòng bằng mã PIN'**
  String get biometricSubtitle;

  /// No description provided for @biometricEnableReason.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực để bật mở khóa bằng sinh trắc học'**
  String get biometricEnableReason;

  /// No description provided for @biometricUnlockReason.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực sinh trắc học để mở khóa Sổ thu chi'**
  String get biometricUnlockReason;

  /// No description provided for @biometricEnabledMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật mở khóa bằng sinh trắc học.'**
  String get biometricEnabledMessage;

  /// No description provided for @biometricButton.
  ///
  /// In vi, this message translates to:
  /// **'Dùng sinh trắc học'**
  String get biometricButton;

  /// No description provided for @privacyModeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ riêng tư'**
  String get privacyModeTitle;

  /// No description provided for @privacyModeSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Che màn hình khi đa nhiệm & chặn chụp màn hình (Android)'**
  String get privacyModeSubtitle;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu & Quyền riêng tư'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacySubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản 1.0.0 • Chính sách dữ liệu ngoại tuyến'**
  String get aboutPrivacySubtitle;

  /// No description provided for @accountDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết'**
  String get accountDetailTitle;

  /// No description provided for @accountNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản không tồn tại hoặc đã bị xóa'**
  String get accountNotFound;

  /// No description provided for @editAccount.
  ///
  /// In vi, this message translates to:
  /// **'Sửa tài khoản'**
  String get editAccount;

  /// No description provided for @addAccount.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tài khoản'**
  String get addAccount;

  /// No description provided for @manageAccounts.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý tài khoản'**
  String get manageAccounts;

  /// No description provided for @deleteAccount.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountContent.
  ///
  /// In vi, this message translates to:
  /// **'Xóa \"{name}\" khỏi danh sách tài khoản?'**
  String deleteAccountContent(String name);

  /// No description provided for @deleteAccountInUse.
  ///
  /// In vi, this message translates to:
  /// **'Không thể xóa tài khoản đang được dùng trong giao dịch.'**
  String get deleteAccountInUse;

  /// No description provided for @noAccountsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản nào'**
  String get noAccountsYet;

  /// No description provided for @noTransactionsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có giao dịch'**
  String get noTransactionsYet;

  /// No description provided for @netWorth.
  ///
  /// In vi, this message translates to:
  /// **'Tài sản ròng ({currency})'**
  String netWorth(String currency);

  /// No description provided for @foreignCurrencyNote.
  ///
  /// In vi, this message translates to:
  /// **'Quy đổi tham khảo sang {currency} theo tỷ giá trong Cài đặt.'**
  String foreignCurrencyNote(String currency);

  /// No description provided for @assets.
  ///
  /// In vi, this message translates to:
  /// **'Tài sản'**
  String get assets;

  /// No description provided for @liabilities.
  ///
  /// In vi, this message translates to:
  /// **'Nợ phải trả'**
  String get liabilities;

  /// No description provided for @guide.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn'**
  String get guide;

  /// No description provided for @manageAccountsGuide.
  ///
  /// In vi, this message translates to:
  /// **'Dùng biểu tượng ghim để chọn tài khoản mặc định. Bạn có thể sửa, xóa hoặc kéo thả từng tài khoản.'**
  String get manageAccountsGuide;

  /// No description provided for @pinDefault.
  ///
  /// In vi, this message translates to:
  /// **'Ghim mặc định'**
  String get pinDefault;

  /// No description provided for @monthShortLabel.
  ///
  /// In vi, this message translates to:
  /// **'thg {month} {year}'**
  String monthShortLabel(int month, int year);

  /// No description provided for @dayMonthLabel.
  ///
  /// In vi, this message translates to:
  /// **'{day} thg {month}'**
  String dayMonthLabel(int day, int month);

  /// No description provided for @weekdayMonday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ hai'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ ba'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ tư'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ năm'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ sáu'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ bảy'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In vi, this message translates to:
  /// **'Chủ nhật'**
  String get weekdaySunday;

  /// No description provided for @initialBalanceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền ban đầu'**
  String get initialBalanceLabel;

  /// No description provided for @monthFullLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month} / {year}'**
  String monthFullLabel(int month, int year);

  /// No description provided for @monthPickerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tháng & năm'**
  String get monthPickerTitle;

  /// No description provided for @exportExcel.
  ///
  /// In vi, this message translates to:
  /// **'Xuất Excel'**
  String get exportExcel;

  /// No description provided for @exportExcelFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể xuất tệp Excel. Vui lòng thử lại.'**
  String get exportExcelFailed;

  /// No description provided for @searchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên giao dịch, ghi chú, danh mục'**
  String get searchHint;

  /// No description provided for @filter.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc'**
  String get filter;

  /// No description provided for @filterTransactionsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc giao dịch'**
  String get filterTransactionsTitle;

  /// No description provided for @selectDateRange.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khoảng ngày'**
  String get selectDateRange;

  /// No description provided for @transactionType.
  ///
  /// In vi, this message translates to:
  /// **'Loại giao dịch'**
  String get transactionType;

  /// No description provided for @category.
  ///
  /// In vi, this message translates to:
  /// **'Danh mục'**
  String get category;

  /// No description provided for @allCategories.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả danh mục'**
  String get allCategories;

  /// No description provided for @account.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get account;

  /// No description provided for @allAccounts.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả tài khoản'**
  String get allAccounts;

  /// No description provided for @minAmount.
  ///
  /// In vi, this message translates to:
  /// **'Từ số tiền'**
  String get minAmount;

  /// No description provided for @maxAmount.
  ///
  /// In vi, this message translates to:
  /// **'Đến số tiền'**
  String get maxAmount;

  /// No description provided for @noMatchingTransactions.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy giao dịch phù hợp'**
  String get noMatchingTransactions;

  /// No description provided for @reportTabAnalytics.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích'**
  String get reportTabAnalytics;

  /// No description provided for @reportTabAccounts.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get reportTabAccounts;

  /// No description provided for @monthlyStats.
  ///
  /// In vi, this message translates to:
  /// **'Thống kê hàng tháng'**
  String get monthlyStats;

  /// No description provided for @monthlyBudget.
  ///
  /// In vi, this message translates to:
  /// **'Ngân sách hàng tháng'**
  String get monthlyBudget;

  /// No description provided for @remaining.
  ///
  /// In vi, this message translates to:
  /// **'Còn lại'**
  String get remaining;

  /// No description provided for @budget.
  ///
  /// In vi, this message translates to:
  /// **'Ngân sách'**
  String get budget;

  /// No description provided for @budgetManageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý ngân sách'**
  String get budgetManageTitle;

  /// No description provided for @budgetSettingsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt ngân sách'**
  String get budgetSettingsTitle;

  /// No description provided for @chartNoData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu trong khoảng thời gian này'**
  String get chartNoData;

  /// No description provided for @chartTopCategories.
  ///
  /// In vi, this message translates to:
  /// **'Danh mục hàng đầu'**
  String get chartTopCategories;

  /// No description provided for @chartSelectPeriod.
  ///
  /// In vi, this message translates to:
  /// **'Chọn khoảng thời gian'**
  String get chartSelectPeriod;

  /// No description provided for @chartWeek.
  ///
  /// In vi, this message translates to:
  /// **'Tuần'**
  String get chartWeek;

  /// No description provided for @chartMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng'**
  String get chartMonth;

  /// No description provided for @chartYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm'**
  String get chartYear;

  /// No description provided for @excelSheetName.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch'**
  String get excelSheetName;

  /// No description provided for @excelColDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get excelColDate;

  /// No description provided for @excelColType.
  ///
  /// In vi, this message translates to:
  /// **'Loại'**
  String get excelColType;

  /// No description provided for @excelColTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tên giao dịch'**
  String get excelColTitle;

  /// No description provided for @excelColNote.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get excelColNote;

  /// No description provided for @excelColCategory.
  ///
  /// In vi, this message translates to:
  /// **'Danh mục'**
  String get excelColCategory;

  /// No description provided for @excelColSourceAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản nguồn'**
  String get excelColSourceAccount;

  /// No description provided for @excelColTargetAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản đích'**
  String get excelColTargetAccount;

  /// No description provided for @excelColAmount.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền'**
  String get excelColAmount;

  /// No description provided for @excelColReceivedAmount.
  ///
  /// In vi, this message translates to:
  /// **'Số tiền nhận'**
  String get excelColReceivedAmount;

  /// No description provided for @excelShareText.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch Money Checker'**
  String get excelShareText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
