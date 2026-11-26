// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Sổ thu chi';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navChart => 'Biểu đồ';

  @override
  String get navReport => 'Báo cáo';

  @override
  String get navProfile => 'Tôi';

  @override
  String get expense => 'Chi tiêu';

  @override
  String get income => 'Thu nhập';

  @override
  String get transfer => 'Chuyển khoản';

  @override
  String get balance => 'Số dư';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get selectMonth => 'Chọn tháng';

  @override
  String get previousMonth => 'Tháng trước';

  @override
  String get nextMonth => 'Tháng sau';

  @override
  String get cancel => 'Hủy';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get close => 'Đóng';

  @override
  String get add => 'Thêm';

  @override
  String get edit => 'Sửa';

  @override
  String get apply => 'Áp dụng';

  @override
  String get clearFilter => 'Xóa lọc';

  @override
  String get all => 'Tất cả';

  @override
  String get today => 'Hôm nay';

  @override
  String get emptyMonthMessage => 'Chưa có chi tiêu nào trong tháng này';

  @override
  String get addFirstTransaction => 'Thêm giao dịch đầu tiên';

  @override
  String get addTransaction => 'Thêm giao dịch';

  @override
  String get saveTransaction => 'Lưu giao dịch';

  @override
  String get editTransaction => 'Sửa giao dịch';

  @override
  String get deleteTransaction => 'Xóa giao dịch';

  @override
  String get confirmDeleteTitle => 'Xác nhận xóa';

  @override
  String get confirmDeleteTransaction => 'Bạn có muốn xóa giao dịch này?';

  @override
  String deletedTransactionMessage(String category) {
    return 'Đã xóa giao dịch \"$category\"';
  }

  @override
  String get deleteTransactionFailed =>
      'Không thể xóa giao dịch. Vui lòng thử lại.';

  @override
  String get transactionAdded => 'Đã thêm giao dịch';

  @override
  String get transactionUpdated => 'Đã cập nhật giao dịch';

  @override
  String get expenseOverdrawn => 'Chi tiêu đã vượt quá số dư tài khoản';

  @override
  String get saveTransactionFailed =>
      'Không thể lưu giao dịch. Vui lòng thử lại.';

  @override
  String get errorMaxDigits => 'Đã đạt giới hạn tối đa chữ số cho số tiền.';

  @override
  String get errorSelectTransferAccounts =>
      'Hãy chọn tài khoản nguồn và tài khoản đích.';

  @override
  String get errorSelectCategory => 'Vui lòng chọn danh mục.';

  @override
  String get errorInvalidAmount => 'Vui lòng nhập số tiền lớn hơn 0.';

  @override
  String get receivedAmountLabel => 'Nhận';

  @override
  String get profileTitle => 'Tôi';

  @override
  String get profileSubtitle => 'Quản lý chi tiêu cá nhân';

  @override
  String get searchTransactions => 'Tìm kiếm giao dịch';

  @override
  String get manageCategories => 'Quản lý danh mục';

  @override
  String categoryCount(int count) {
    return '$count danh mục';
  }

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get settingsDisplay => 'Hiển thị';

  @override
  String get settingsTextSize => 'Cỡ chữ';

  @override
  String get settingsIconSize => 'Cỡ icon';

  @override
  String get sizeSmall => 'Nhỏ';

  @override
  String get sizeMedium => 'Vừa';

  @override
  String get sizeLarge => 'Lớn';

  @override
  String get sizeExtraLarge => 'Rất lớn';

  @override
  String get primaryCurrency => 'Tiền tệ chính';

  @override
  String primaryCurrencyChanged(String code, String symbol) {
    return 'Đã đổi tiền tệ chính sang $code ($symbol).';
  }

  @override
  String get exchangeRates => 'Tỷ giá tham khảo';

  @override
  String get exchangeRatesSubtitle => 'Chỉnh tay tỷ giá quy đổi ngoại tệ';

  @override
  String get backupJson => 'Sao lưu dữ liệu (JSON)';

  @override
  String get backupNever => 'Chưa từng sao lưu';

  @override
  String backupLastAt(String time) {
    return 'Gần nhất: $time';
  }

  @override
  String get backupCreated => 'Đã tạo tệp sao lưu JSON.';

  @override
  String get backupExportFailed =>
      'Không thể xuất bản sao lưu. Vui lòng thử lại.';

  @override
  String get restoreJson => 'Khôi phục dữ liệu (JSON)';

  @override
  String get restoreSubtitle => 'Hỗ trợ gộp hoặc thay thế an toàn';

  @override
  String get restoreModeTitle => 'Chọn cách khôi phục';

  @override
  String restoreModeContent(
    int version,
    int expenses,
    int accounts,
    int categories,
    int budgets,
  ) {
    return 'Tệp sao lưu hợp lệ (v$version):\n• $expenses giao dịch\n• $accounts tài khoản\n• $categories danh mục\n• $budgets ngân sách\n\nBạn muốn gộp thêm hay thay thế toàn bộ dữ liệu hiện tại?';
  }

  @override
  String get restoreMerge => 'Gộp (bỏ trùng)';

  @override
  String get restoreReplaceAll => 'Thay thế toàn bộ';

  @override
  String get restoreReplaceConfirmTitle => 'Xác nhận thay thế dữ liệu';

  @override
  String get restoreReplaceConfirmContent =>
      'Toàn bộ giao dịch, tài khoản, danh mục và ngân sách hiện tại sẽ bị thay thế bằng bản sao lưu này. Ứng dụng sẽ tự động tạo bản sao lưu dự phòng dữ liệu hiện tại trước khi ghi.';

  @override
  String get restoreReplaceAction => 'Thay thế';

  @override
  String restoreReplaceSuccess(int expenses, int accounts) {
    return 'Đã khôi phục $expenses giao dịch và $accounts tài khoản.';
  }

  @override
  String restoreMergeSuccess(int expenses, int accounts, int skipped) {
    return 'Đã gộp thêm $expenses giao dịch, $accounts tài khoản (bỏ qua $skipped mục trùng).';
  }

  @override
  String get restoreFailed =>
      'Không thể khôi phục dữ liệu. Dữ liệu cũ vẫn được giữ nguyên.';

  @override
  String get pinChange => 'Đổi mã PIN';

  @override
  String get pinEnable => 'Bật khóa PIN';

  @override
  String get pinEnabledSubtitle => 'Yêu cầu PIN khi mở lại ứng dụng';

  @override
  String get pinDisabledSubtitle => 'Khóa ứng dụng bằng mã PIN';

  @override
  String get pinDisable => 'Tắt khóa PIN';

  @override
  String get pinEnterCurrent => 'Nhập PIN hiện tại';

  @override
  String get pinConfirm => 'Xác nhận PIN';

  @override
  String get pinEnterNew => 'Nhập PIN mới';

  @override
  String get pinCreate4Digit => 'Tạo mã PIN 4 số';

  @override
  String get pinStorageNote =>
      'Mã PIN được lưu dưới dạng mã băm SHA-256 kèm salt ngẫu nhiên an toàn trên thiết bị.';

  @override
  String get pinUnlockTitle => 'Mở khóa Sổ thu chi';

  @override
  String pinLockoutMessage(String time) {
    return 'Nhập sai quá nhiều lần. Thử lại sau $time.';
  }

  @override
  String pinWrongRemaining(int count) {
    return 'PIN không chính xác. Còn $count lần thử.';
  }

  @override
  String get biometricTitle => 'Mở khóa bằng vân tay / khuôn mặt';

  @override
  String get biometricSubtitle =>
      'Mở khóa nhanh bằng sinh trắc học, luôn hỗ trợ dự phòng bằng mã PIN';

  @override
  String get biometricEnableReason =>
      'Xác thực để bật mở khóa bằng sinh trắc học';

  @override
  String get biometricUnlockReason =>
      'Xác thực sinh trắc học để mở khóa Sổ thu chi';

  @override
  String get biometricEnabledMessage => 'Đã bật mở khóa bằng sinh trắc học.';

  @override
  String get biometricButton => 'Dùng sinh trắc học';

  @override
  String get privacyModeTitle => 'Chế độ riêng tư';

  @override
  String get privacyModeSubtitle =>
      'Che màn hình khi đa nhiệm & chặn chụp màn hình (Android)';

  @override
  String get aboutPrivacyTitle => 'Giới thiệu & Quyền riêng tư';

  @override
  String get aboutPrivacySubtitle =>
      'Phiên bản 1.0.0 • Chính sách dữ liệu ngoại tuyến';

  @override
  String get accountDetailTitle => 'Chi tiết';

  @override
  String get accountNotFound => 'Tài khoản không tồn tại hoặc đã bị xóa';

  @override
  String get editAccount => 'Sửa tài khoản';

  @override
  String get addAccount => 'Thêm tài khoản';

  @override
  String get manageAccounts => 'Quản lý tài khoản';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountTitle => 'Xóa tài khoản?';

  @override
  String deleteAccountContent(String name) {
    return 'Xóa \"$name\" khỏi danh sách tài khoản?';
  }

  @override
  String get deleteAccountInUse =>
      'Không thể xóa tài khoản đang được dùng trong giao dịch.';

  @override
  String get noAccountsYet => 'Chưa có tài khoản nào';

  @override
  String get noTransactionsYet => 'Chưa có giao dịch';

  @override
  String netWorth(String currency) {
    return 'Tài sản ròng ($currency)';
  }

  @override
  String foreignCurrencyNote(String currency) {
    return 'Quy đổi tham khảo sang $currency theo tỷ giá trong Cài đặt.';
  }

  @override
  String get assets => 'Tài sản';

  @override
  String get liabilities => 'Nợ phải trả';

  @override
  String get guide => 'Hướng dẫn';

  @override
  String get manageAccountsGuide =>
      'Dùng biểu tượng ghim để chọn tài khoản mặc định. Bạn có thể sửa, xóa hoặc kéo thả từng tài khoản.';

  @override
  String get pinDefault => 'Ghim mặc định';

  @override
  String monthShortLabel(int month, int year) {
    return 'thg $month $year';
  }

  @override
  String dayMonthLabel(int day, int month) {
    return '$day thg $month';
  }

  @override
  String get weekdayMonday => 'Thứ hai';

  @override
  String get weekdayTuesday => 'Thứ ba';

  @override
  String get weekdayWednesday => 'Thứ tư';

  @override
  String get weekdayThursday => 'Thứ năm';

  @override
  String get weekdayFriday => 'Thứ sáu';

  @override
  String get weekdaySaturday => 'Thứ bảy';

  @override
  String get weekdaySunday => 'Chủ nhật';

  @override
  String get initialBalanceLabel => 'Số tiền ban đầu';

  @override
  String monthFullLabel(int month, int year) {
    return 'Tháng $month / $year';
  }

  @override
  String get monthPickerTitle => 'Chọn tháng & năm';

  @override
  String get exportExcel => 'Xuất Excel';

  @override
  String get exportExcelFailed => 'Không thể xuất tệp Excel. Vui lòng thử lại.';

  @override
  String get searchHint => 'Tên giao dịch, ghi chú, danh mục';

  @override
  String get filter => 'Bộ lọc';

  @override
  String get filterTransactionsTitle => 'Bộ lọc giao dịch';

  @override
  String get selectDateRange => 'Chọn khoảng ngày';

  @override
  String get transactionType => 'Loại giao dịch';

  @override
  String get category => 'Danh mục';

  @override
  String get allCategories => 'Tất cả danh mục';

  @override
  String get account => 'Tài khoản';

  @override
  String get allAccounts => 'Tất cả tài khoản';

  @override
  String get minAmount => 'Từ số tiền';

  @override
  String get maxAmount => 'Đến số tiền';

  @override
  String get noMatchingTransactions => 'Không tìm thấy giao dịch phù hợp';

  @override
  String get reportTabAnalytics => 'Phân tích';

  @override
  String get reportTabAccounts => 'Tài khoản';

  @override
  String get monthlyStats => 'Thống kê hàng tháng';

  @override
  String get monthlyBudget => 'Ngân sách hàng tháng';

  @override
  String get remaining => 'Còn lại';

  @override
  String get budget => 'Ngân sách';

  @override
  String get budgetManageTitle => 'Quản lý ngân sách';

  @override
  String get budgetSettingsTitle => 'Cài đặt ngân sách';

  @override
  String get chartNoData => 'Chưa có dữ liệu trong khoảng thời gian này';

  @override
  String get chartTopCategories => 'Danh mục hàng đầu';

  @override
  String get chartSelectPeriod => 'Chọn khoảng thời gian';

  @override
  String get chartWeek => 'Tuần';

  @override
  String get chartMonth => 'Tháng';

  @override
  String get chartYear => 'Năm';

  @override
  String get excelSheetName => 'Giao dịch';

  @override
  String get excelColDate => 'Ngày';

  @override
  String get excelColType => 'Loại';

  @override
  String get excelColTitle => 'Tên giao dịch';

  @override
  String get excelColNote => 'Ghi chú';

  @override
  String get excelColCategory => 'Danh mục';

  @override
  String get excelColSourceAccount => 'Tài khoản nguồn';

  @override
  String get excelColTargetAccount => 'Tài khoản đích';

  @override
  String get excelColAmount => 'Số tiền';

  @override
  String get excelColReceivedAmount => 'Số tiền nhận';

  @override
  String get excelShareText => 'Giao dịch Money Checker';
}
