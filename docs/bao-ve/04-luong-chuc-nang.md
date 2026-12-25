# Từ thao tác trên màn hình đến kết quả

**[ĐÃ XÁC MINH]** API trong chương là hàm mà màn hình gọi. Phản hồi có thể là giá trị Dart, thông báo ở màn hình, dữ liệu Hive thay đổi hoặc hộp thoại của thiết bị. Mỗi sơ đồ đọc từ trên xuống. Ở màn gốc, PinLockGate có thể phủ màn nhập mã lên nội dung. `home` và `onGenerateRoute` được cấu hình riêng. Không nên khẳng định mỗi màn được đẩy lên đều có một cổng xác minh riêng. Không thấy kiểm tra vai trò theo từng người dùng ở các hàm được dẫn. Các bước đòi xác minh thêm được ghi ngay trong luồng. [lib/main.dart · MyApp.build() · 65–66](../../lib/main.dart#L65-L66) · [lib/screens/pin_lock_screen.dart · _PinLockGateState.build() · 388–425](../../lib/screens/pin_lock_screen.dart#L388-L425) · [lib/screens/profile_screen.dart · _changePin() · 254–270](../../lib/screens/profile_screen.dart#L254-L270)

**[SUY LUẬN]** Để tập bảo vệ, bắt đầu ở mục 5–8. Bốn thao tác ghi, chuyển, sửa, xóa cùng tác động lên số dư nhưng khác nhau ở dữ liệu đầu vào và cách xử lý số dư âm. Các sơ đồ diễn đạt trình tự tóm tắt. Phần chữ ghi điều kiện, dữ liệu và nhánh kết quả cụ thể.

### 1. Khởi động

**[ĐÃ XÁC MINH]** Sau bước thiết lập giao diện hệ thống, khởi tạo Hive, đăng ký các bộ chuyển đổi dữ liệu (adapter) còn thiếu rồi mở bốn kho. Sau đó nạp hoặc chuẩn hóa danh mục. `main()` chờ cả hai bước xong mới gọi `runApp()`. Hàm này không có khối `catch` để hiển thị lỗi khởi động. [lib/main.dart · main() · 15–28](../../lib/main.dart#L15-L28) · [lib/services/hive_service.dart · init() · 9–23](../../lib/services/hive_service.dart#L9-L23) · [lib/repositories/category_repository.dart · initialize() · 8–66](../../lib/repositories/category_repository.dart#L8-L66) · [lib/services/category_service.dart · CategoryService.initialize() · 49](../../lib/services/category_service.dart#L49)

```mermaid
sequenceDiagram
  participant U as main
  participant S as HiveService.init + CategoryService.initialize
  participant D as Hive: 4 box
  U->>S: Khởi động
  S->>D: Khởi tạo Hive và đăng ký adapter còn thiếu
  S->>D: Mở bốn box rồi chuẩn bị danh mục
  S-->>U: Hoàn tất để main gọi runApp
```

### 2. Hướng dẫn và chọn tiền lần đầu

**[ĐÃ XÁC MINH]** Kiểm tra cờ hoàn tất và dữ liệu đã có. Chọn tiền ghi ngay đồng chính. Bỏ qua hoặc hoàn tất chỉ đánh dấu đã qua hướng dẫn. Hiện hướng dẫn khi sổ mới, sau đó vào MainShell. [lib/services/onboarding_service.dart · shouldShow, complete() · 10–23](../../lib/services/onboarding_service.dart#L10-L23) · [lib/screens/onboarding_screen.dart · _finish(), _selectCurrency(), build() · 17–86](../../lib/screens/onboarding_screen.dart#L17-L86) · [lib/services/currency_service.dart · setPrimaryCurrency() · 39–45](../../lib/services/currency_service.dart#L39-L45)

```mermaid
sequenceDiagram
  participant U as OnboardingGate
  participant S as OnboardingService và CurrencyService
  participant D as Hive: settings, ví, giao dịch
  U->>S: Hướng dẫn và chọn tiền lần đầu
  S->>D: Đọc cờ, ví và giao dịch
  opt Người dùng chọn tiền
    U->>S: Chọn đồng tiền
    S->>D: Ghi ngay lựa chọn
  end
  opt Bỏ qua hoặc hoàn tất hướng dẫn
    S->>D: Đặt cờ hoàn tất
  end
  S-->>U: Hướng dẫn hoặc màn chính
```

### 3. Chuyển tab và mở màn

**[ĐÃ XÁC MINH]** Chọn lại tab hiện tại thì dừng. Đổi chỉ số để hiển thị màn tương ứng. Nút + đẩy màn thêm giao dịch. Giữ màn con trong IndexedStack. Tham số mở màn sai kiểu có thể lỗi khi ép kiểu. [lib/screens/main_shell.dart · _onSelectTab(), build() · 50–79](../../lib/screens/main_shell.dart#L50-L79) · [lib/widgets/common/center_fab_nav_bar.dart · _CenterAddButton.build() · 221–228](../../lib/widgets/common/center_fab_nav_bar.dart#L221-L228) · [lib/app_routes.dart · onGenerateRoute() · 100–122](../../lib/app_routes.dart#L100-L122)

```mermaid
sequenceDiagram
  participant U as MainShell / nút +
  participant S as _onSelectTab / AppRoutes.onGenerateRoute
  participant D as Bộ nhớ màn hình
  U->>S: Chuyển tab và mở màn
  S->>D: Đổi chỉ số tab hoặc thêm màn vào ngăn điều hướng
  S-->>U: Màn đích
```

### 4. Nhập số, chọn ngày và ví

**[ĐÃ XÁC MINH]** Giới hạn số chữ số và phần lẻ theo tiền. Ngày mặc định là lúc mở biểu mẫu mới. Đổi ví thường hoặc ví nguồn làm tròn số đang nhập theo đồng tiền tương ứng, không nhân tỷ giá. Phím vượt giới hạn có thể bị bỏ qua hoặc chỉ thêm số 0 vừa đủ phần lẻ. Nhập số hoặc đổi ngày chỉ sửa bản nháp. Riêng nút thêm ví trong bộ chọn mở một màn có thể ghi ví mới trước khi lưu giao dịch. [lib/screens/add_expense_screen.dart · _pickDate(), _activeCurrencyCode(), _normalizeAmountForCurrency() · 110–137](../../lib/screens/add_expense_screen.dart#L110-L137) · [lib/utils/number_input_helper.dart · applyKeypadInput() · 75–115](../../lib/utils/number_input_helper.dart#L75-L115) · [lib/screens/add_expense_screen.dart · _save() · 198–225](../../lib/screens/add_expense_screen.dart#L198-L225) · [lib/screens/add_expense_screen.dart · selectedDate, initState() · 52–82](../../lib/screens/add_expense_screen.dart#L52-L82) · [lib/screens/add_expense_screen.dart · _pickTransactionAccount(), _onKeypadPressed() · 137–195](../../lib/screens/add_expense_screen.dart#L137-L195) · [lib/widgets/account/account_picker_sheet.dart · _addAccount(), build() · 38–75](../../lib/widgets/account/account_picker_sheet.dart#L38-L75) · [lib/screens/add_account_screen.dart · _save() · 162–167](../../lib/screens/add_account_screen.dart#L162-L167)

```mermaid
sequenceDiagram
  participant U as AddExpenseScreen
  participant S as applyKeypadInput / _normalizeAmountForCurrency
  participant D as Bộ nhớ bản nháp và danh sách ví
  U->>S: Nhập số, chọn ngày và ví
  S->>D: Đọc ví và đổi giá trị bản nháp
  S-->>U: Số tiền đang nhập
```

### 5. Ghi thu và ghi chi

**[ĐÃ XÁC MINH]** Màn nhập kiểm tra đã chọn danh mục và số tiền lớn hơn 0. Dịch vụ kiểm tra số hữu hạn, dương và từ chối loại chuyển khoản. Dịch vụ không tự tra xem danh mục còn tồn tại. Nếu có ví, thu cộng và chi trừ số dư. Không chọn ví vẫn có thể lưu. Khi khoản chi khiến ví âm, dịch vụ trả `true`. Màn nhập chỉ hiện cảnh báo nếu còn hiển thị và `showSuccessSnackBar` được bật. Nếu ghi lỗi, màn nhập báo lưu thất bại. [lib/screens/add_expense_screen.dart · _save() · 198–291](../../lib/screens/add_expense_screen.dart#L198-L291) · [lib/services/account_transaction_service.dart · _save(), _account() · 127–163](../../lib/services/account_transaction_service.dart#L127-L163) · [lib/services/account_transaction_service.dart · _addEffect(), _persist() · 193–238](../../lib/services/account_transaction_service.dart#L193-L238) · [lib/services/account_transaction_service.dart · save(), _serialized() · 18–35](../../lib/services/account_transaction_service.dart#L18-L35) · [lib/services/account_transaction_service.dart · _persist(), nhánh lỗi · 239–264](../../lib/services/account_transaction_service.dart#L239-L264) · [lib/screens/add_expense_screen.dart · build(), nút lưu · 312–320](../../lib/screens/add_expense_screen.dart#L312-L320) · [lib/screens/add_expense_screen.dart · build(), bàn phím · 418–426](../../lib/screens/add_expense_screen.dart#L418-L426)

```mermaid
sequenceDiagram
  participant U as AddExpenseScreen
  participant S as AccountTransactionService.save
  participant D as Hive: giao dịch và ví nếu có
  U->>U: Kiểm tra danh mục và số tiền
  U->>S: Gửi Expense khi hợp lệ
  opt Có chọn ví
    S->>D: Tìm ví và lưu số dư mới
  end
  S->>D: Thêm giao dịch
  alt Ghi thành công
    S-->>U: Trả cờ báo chi âm để màn hình quyết định cảnh báo
  else Lỗi khi ghi
    S->>D: Cố phục hồi trạng thái cũ
    S-->>U: Ném lại lỗi để báo lưu thất bại
  end
```

### 6. Chuyển giữa hai ví

**[ĐÃ XÁC MINH]** Hai ví phải khác nhau, số dương hữu hạn, đủ tỷ giá khi khác đồng và đủ số dư nguồn dự kiến. Làm tròn số nguồn rồi tính số nhận. Số nhận phải hữu hạn và dương. Khi thêm mới, hai ví cùng gắn với một bản ghi chuyển. Trả giao dịch khi thành công. Màn nhập hiển thị thông báo từ `InsufficientTransferBalanceException`. Các lỗi khác, kể cả khi không tìm thấy ví, dùng thông báo lưu thất bại. [lib/services/account_transaction_service.dart · _account() · 158–163](../../lib/services/account_transaction_service.dart#L158-L163) [lib/screens/add_expense_screen.dart · _save() · 202–232](../../lib/screens/add_expense_screen.dart#L202-L232) · [lib/services/account_transaction_service.dart · transfer() · 37–103](../../lib/services/account_transaction_service.dart#L37-L103) · [lib/screens/add_expense_screen.dart · _save(), catch · 274–291](../../lib/screens/add_expense_screen.dart#L274-L291) · [lib/services/account_transaction_service.dart · _addEffect(), _projectBalances(), _persist() · 173–238](../../lib/services/account_transaction_service.dart#L173-L238)

```mermaid
sequenceDiagram
  participant U as AddExpenseScreen
  participant S as AccountTransactionService.transfer
  participant D as Hive: ví nguồn, đích và giao dịch
  U->>S: Gửi hai ID ví, số tiền, ngày và ghi chú
  alt Hai ID giống nhau hoặc số tiền không hợp lệ
    S-->>U: Báo lỗi trước khi ghi
  else Đầu vào hợp lệ và tìm được hai ví
    S->>D: Đọc ví nguồn và đích
    S->>S: Tính số tiền nhận và số dư dự kiến
    alt Thiếu tỷ giá, quy đổi lỗi hoặc ví nguồn sẽ âm
      S-->>U: Trả lỗi nghiệp vụ, giữ nguyên dữ liệu
    else Có thể chuyển
      S->>D: Lưu hai số dư rồi ghi một giao dịch
      S-->>U: Trả giao dịch nếu ghi thành công
    end
  end
```

### 7. Sửa giao dịch

**[ĐÃ XÁC MINH]** Khi chạm sửa ở Trang chủ, ứng dụng truyền giao dịch cũ vào AddExpenseArgs. Dịch vụ đảo tác động của bản cũ rồi cộng tác động của bản mới, ghi vào bản đang sửa. Áp dụng lại kiểm tra đầu vào của loại mới. Nhấn lưu hoàn tất đóng màn. Nếu ghi lỗi dịch vụ cố khôi phục số dư và dữ liệu trước đó. [lib/app_routes.dart · AddExpenseArgs · 20–29](../../lib/app_routes.dart#L20-L29) · [lib/screens/add_expense_screen.dart · _save() · 217–277](../../lib/screens/add_expense_screen.dart#L217-L277) · [lib/services/account_transaction_service.dart · _balanceChanges() · 165–171](../../lib/services/account_transaction_service.dart#L165-L171) · [lib/services/account_transaction_service.dart · _persist() · 211–264](../../lib/services/account_transaction_service.dart#L211-L264) · [lib/screens/home_screen.dart · build(), onEdit · 226–237](../../lib/screens/home_screen.dart#L226-L237) · [lib/services/account_transaction_service.dart · transfer(), _save() · 94–156](../../lib/services/account_transaction_service.dart#L94-L156)

```mermaid
sequenceDiagram
  participant U as AddExpenseScreen có Expense cũ
  participant S as save hoặc transfer với existing
  participant D as Hive: giao dịch cũ và các ví liên quan
  U->>S: Sửa giao dịch
  S->>S: Tính chênh lệch giữa tác động mới và cũ theo ví
  S->>D: Giữ số dư trước sửa, lưu ví rồi cập nhật giao dịch
  alt Ghi xong
    S-->>U: Hoàn tất để đóng màn nhập
  else Lỗi ghi
    S->>D: Cố ghi lại từng số dư và giao dịch cũ
    S-->>U: Báo lỗi gốc
  end
```

### 8. Xóa và hoàn tác trên Trang chủ

**[ĐÃ XÁC MINH]** Vuốt hết dòng gọi thẳng `_performDeleteWithUndo`. Nút xóa đi qua `_deleteExpense` để hỏi xác nhận. Cả hai giữ bản chụp, đảo tác động số dư rồi xóa giao dịch. Bấm hoàn tác dùng bản chụp để thêm lại giao dịch và áp lại tác động. Bộ hẹn giờ ẩn thanh hoàn tác sau 5 giây. Đổi tab có thể đóng thanh sớm hơn. Xóa thất bại có thông báo trên màn hình. Nếu chính lần hoàn tác bị lỗi, nhánh bắt chỉ gọi `ErrorLogger.log`, hàm này chỉ in trong chế độ debug. [lib/screens/home_screen.dart · _performDeleteWithUndo(), _deleteExpense() · 60–122](../../lib/screens/home_screen.dart#L60-L122) · [lib/services/account_transaction_service.dart · delete(), snapshot(), restore() · 105–118](../../lib/services/account_transaction_service.dart#L105-L118) · [lib/services/account_transaction_service.dart · _persistDelete() · 267–299](../../lib/services/account_transaction_service.dart#L267-L299) · [lib/screens/home_screen.dart · build(), onDismissed, onDelete · 195–239](../../lib/screens/home_screen.dart#L195-L239) · [lib/screens/main_shell.dart · _onSelectTab() · 50–56](../../lib/screens/main_shell.dart#L50-L56) · [lib/utils/error_logger.dart · ErrorLogger.log() · 7–13](../../lib/utils/error_logger.dart#L7-L13)

```mermaid
sequenceDiagram
  participant U as HomeScreen
  participant S as snapshot / delete / restore
  participant D as Hive: giao dịch và ví
  U->>S: Vuốt hoặc xác nhận nút xóa, chụp bản sao và yêu cầu xóa
  S->>D: Đảo tác động lên ví trước khi xóa giao dịch
  alt Xóa thành công
    S-->>U: Mở thanh hoàn tác, hẹn ẩn sau 5 giây
    opt Người dùng bấm hoàn tác
      U->>S: restore với bản chụp
      S->>D: Áp tác động lên ví, thêm bản sao
      S-->>U: Hoàn tất hoặc trả lỗi để ghi nhật ký
    end
  else Xóa thất bại
    S-->>U: Trả lỗi để thông báo
  end
```

### 9. Xem sổ, chuyển tháng và nhóm ngày

**[ĐÃ XÁC MINH]** Đọc tháng/năm chọn, lọc giao dịch, giữ khoản chuyển và khoản đầu kỳ trong danh sách nhưng bỏ cả hai khi cộng tổng tháng và ngày. Nhóm giao dịch theo ngày. Dựng tiêu đề tổng và danh sách ngày. Hủy chọn tháng giữ nguyên kỳ. Khi tháng trống, nút thêm giao dịch đầu tiên mở cùng route nhập liệu. [lib/screens/home_screen.dart · _pickMonthYear() · 49–59](../../lib/screens/home_screen.dart#L49-L59) · [lib/screens/home_screen.dart · build() · 146–173](../../lib/screens/home_screen.dart#L146-L173) · [lib/services/transaction_summary_service.dart · summarizeMonth() · 67–101](../../lib/services/transaction_summary_service.dart#L67-L101) · [lib/services/transaction_summary_service.dart · groupByDay() · 177–212](../../lib/services/transaction_summary_service.dart#L177-L212) · [lib/screens/home_screen.dart · build(), EmptyState · 170–181](../../lib/screens/home_screen.dart#L170-L181)

```mermaid
sequenceDiagram
  participant U as HomeScreen
  participant S as HomeController + TransactionSummaryService
  participant D as Hive: giao dịch, danh mục và tiền chính
  U->>U: Xem sổ, chuyển tháng và nhóm ngày
  U->>D: Lấy các giao dịch từ box
  U->>S: Truyền danh sách, tháng và năm
  S->>S: Lọc tháng và nhóm theo ngày
  S-->>U: Danh sách theo ngày
```

### 10. Thêm hoặc sửa ví

**[ĐÃ XÁC MINH]** Tên sau trim phải có nội dung. Chặn đổi đồng tiền của ví đang được dùng. Số dư nhập không đọc được lấy 0. Thêm ví ghi số dư thẳng vào Account, không tạo giao dịch đầu kỳ. Khi sửa, số nhập thay thế số dư cũ. Nếu màn còn hiển thị, trả Account cho màn trước. Nếu ghi lỗi, giữ form và báo lỗi. [lib/screens/add_account_screen.dart · _AddAccountScreenState._save() · 117–175](../../lib/screens/add_account_screen.dart#L117-L175) · [lib/services/account_transaction_service.dart · accountIsUsed() · 120–125](../../lib/services/account_transaction_service.dart#L120-L125)

```mermaid
sequenceDiagram
  participant U as AddAccountScreen
  participant S as _save và accountIsUsed
  participant D as Hive: ví và giao dịch
  U->>S: Thêm hoặc sửa ví
  S->>D: Thêm đối tượng mới hoặc lưu các trường đã sửa
  S-->>U: Ví đã lưu hoặc lý do từ chối
```

### 11. Xóa, ghim và sắp ví

**[ĐÃ XÁC MINH]** Xóa cần xác nhận, chặn ví đã xuất hiện ở đầu nào của giao dịch. Kéo thả cập nhật từng vị trí. Ghim đặt pinned cho ví chọn và bỏ ghim các ví còn lại. Danh sách nhận thay đổi từ kho. Ba thao tác ghi trực tiếp. `_reorder` gọi `putAt` lần lượt. Không có khối bắt lỗi ghi riêng tại các điểm gọi này. [lib/screens/manage_accounts_screen.dart · _delete(), _reorder() · 23–48](../../lib/screens/manage_accounts_screen.dart#L23-L48) · [lib/screens/manage_accounts_screen.dart · build(), nút ghim · 135–146](../../lib/screens/manage_accounts_screen.dart#L135-L146) · [lib/services/account_transaction_service.dart · accountIsUsed() · 120–125](../../lib/services/account_transaction_service.dart#L120-L125) · [lib/screens/manage_accounts_screen.dart · build(), ValueListenableBuilder và onReorder · 74–88](../../lib/screens/manage_accounts_screen.dart#L74-L88)

```mermaid
sequenceDiagram
  participant U as ManageAccountsScreen
  participant S as _delete / _reorder / nút ghim
  participant D as Hive: ví và giao dịch
  U->>S: Xóa, ghim và sắp ví
  S->>D: Kiểm tra tham chiếu hoặc ghi trạng thái và thứ tự ví
  S-->>U: Danh sách ví cập nhật
```

### 12. Tổng tài sản và nợ

**[ĐÃ XÁC MINH]** Nhóm tất cả ví theo loại. Chỉ ví includeInTotal tham gia tổng. Nợ dùng độ lớn số dư, các số được quy về tiền chính. Hiện tài sản, nợ và tài sản ròng. Các nhóm vẫn có thể chứa ví loại khỏi tổng. [lib/screens/report_screen.dart · build() · 58–73](../../lib/screens/report_screen.dart#L58-L73) · [lib/screens/account_screen.dart · AccountScreen.build() · 19–34](../../lib/screens/account_screen.dart#L19-L34) · [lib/services/account_summary_service.dart · netWorth và summarize() · 19–56](../../lib/services/account_summary_service.dart#L19-L56) · [lib/screens/account_screen.dart · _AccountSummary.build() · 80–132](../../lib/screens/account_screen.dart#L80-L132)

```mermaid
sequenceDiagram
  participant U as Báo cáo → Tài khoản
  participant S as AccountSummaryService.summarize
  participant D as Hive: ví và cài đặt tiền
  U->>U: Tổng tài sản và nợ
  U->>D: Đọc danh sách ví
  U->>S: Truyền danh sách
  S->>D: Đọc đồng chính và tỷ giá khi quy đổi
  S-->>U: Tài sản và nợ
```

### 13. Lịch sử từng ví

**[ĐÃ XÁC MINH]** Tìm ví theo ID, lọc theo tháng và cả hai đầu khoản chuyển. Có lối thêm/sửa và xóa từ ví đang xem. Thêm hoặc sửa từ đây đặt `showSuccessSnackBar` bằng false, nên không hiện cả cảnh báo chi âm sau lưu. Thiếu ví có màn phản hồi riêng. Xóa ở màn chi tiết cần xác nhận, trả bool cho thao tác vuốt, không có bước hoàn tác như Trang chủ. [lib/screens/account_transactions_screen.dart · _confirmAndDelete() · 112–136](../../lib/screens/account_transactions_screen.dart#L112-L136) · [lib/screens/account_transactions_screen.dart · build() · 180–216](../../lib/screens/account_transactions_screen.dart#L180-L216) · [lib/services/transaction_summary_service.dart · summarizeAccountMonth() · 134–169](../../lib/services/transaction_summary_service.dart#L134-L169) · [lib/screens/account_transactions_screen.dart · _findAccount() · 54–59](../../lib/screens/account_transactions_screen.dart#L54-L59) · [lib/screens/account_transactions_screen.dart · _openAddExpense(), _openEditExpense() · 87–109](../../lib/screens/account_transactions_screen.dart#L87-L109) · [lib/screens/account_transactions_screen.dart · build(), confirmDismiss và onTap · 289–320](../../lib/screens/account_transactions_screen.dart#L289-L320) · [lib/screens/add_expense_screen.dart · _save() · 244–275](../../lib/screens/add_expense_screen.dart#L244-L275)

```mermaid
sequenceDiagram
  participant U as AccountTransactionsScreen
  participant S as summarizeAccountMonth / groupByDay
  participant D as Hive: ví và giao dịch
  U->>U: Lịch sử từng ví
  U->>D: Tra ví theo ID và lấy danh sách giao dịch
  U->>S: Chuyển ID ví, đồng tiền và kỳ
  S->>S: Chọn các dòng liên quan và nhóm theo ngày
  S-->>U: Giao dịch thuộc ví
```

### 14. Tạo và sửa danh mục

**[ĐÃ XÁC MINH]** Tên không rỗng, chống trùng trong cùng loại khi bỏ khoảng trắng hai đầu và không phân biệt hoa thường. Chặn đổi loại khi `_isUsed()` tìm thấy giao dịch khớp. Kiểm tra này không duyệt ngân sách. Khi sửa, cập nhật các giao dịch và hạn mức khớp trước khi ghi danh sách danh mục. Trả kết quả đã lưu hoặc hiện lỗi tên/ghi dữ liệu trên form. [lib/screens/add_category_screen.dart · _save() · 50–87](../../lib/screens/add_category_screen.dart#L50-L87) · [lib/repositories/category_repository.dart · save() · 83–127](../../lib/repositories/category_repository.dart#L83-L127) · [lib/repositories/category_repository.dart · _updateReferences() · 171–193](../../lib/repositories/category_repository.dart#L171-L193) · [lib/repositories/category_repository.dart · _isUsed() · 161–169](../../lib/repositories/category_repository.dart#L161-L169) · [lib/services/category_service.dart · save() · 49–51](../../lib/services/category_service.dart#L49-L51)

```mermaid
sequenceDiagram
  participant U as AddCategoryScreen
  participant S as CategoryService.save → CategoryRepository.save
  participant D as Hive: settings, giao dịch, ngân sách
  U->>S: Tạo và sửa danh mục
  S->>D: Kiểm tra trùng, sửa tham chiếu nếu cần rồi ghi danh sách danh mục
  S-->>U: Kết quả lưu hoặc lỗi tên
```

### 15. Xóa và sắp danh mục

**[ĐÃ XÁC MINH]** Xóa có xác nhận. Giao dịch giữ tên và ID lịch sử. Sắp xếp giới hạn trong cùng loại và đánh lại thứ tự. Danh mục bị xóa khỏi danh sách do CategoryService cung cấp. Bộ chọn hạn mức dùng danh sách riêng. Nếu ID không tồn tại thì hàm remove kết thúc. [lib/screens/category_settings_screen.dart · _delete() · 22–37](../../lib/screens/category_settings_screen.dart#L22-L37) · [lib/repositories/category_repository.dart · remove(), reorder() · 129–159](../../lib/repositories/category_repository.dart#L129-L159) · [lib/screens/category_settings_screen.dart · build(), onReorder · 104–114](../../lib/screens/category_settings_screen.dart#L104-L114) · [lib/services/category_service.dart · remove(), reorder() · 52–55](../../lib/services/category_service.dart#L52-L55) · [lib/services/category_service.dart · ofType() · 13–18](../../lib/services/category_service.dart#L13-L18) · [lib/screens/budget_settings_screen.dart · build() · 135–144](../../lib/screens/budget_settings_screen.dart#L135-L144)

```mermaid
sequenceDiagram
  participant U as CategorySettingsScreen
  participant S as CategoryRepository.remove / reorder
  participant D as Hive: danh sách categories_v2
  U->>S: Xóa và sắp danh mục
  S->>D: Ghi lại danh sách theo loại và thứ tự
  S-->>U: Danh mục theo thứ tự
```

### 16. Biểu đồ thu hoặc chi

**[ĐÃ XÁC MINH]** Chọn tuần, tháng, năm hoặc khoảng ngày. Lọc ngày và loại, bỏ chuyển khoản, quy đổi rồi xếp nhóm giảm dần. Hiển thị biểu đồ và danh sách theo tổng nhóm. Khi kết quả lọc trống, màn hình dùng EmptyState. Đổi bộ lọc chỉ đổi trạng thái xem. [lib/screens/chart_screen.dart · _onPickMode() · 31–45](../../lib/screens/chart_screen.dart#L31-L45) · [lib/screens/chart_screen.dart · build() · 163–188](../../lib/screens/chart_screen.dart#L163-L188) · [lib/services/chart_analytics_service.dart · filter(), groupByCategory() · 110–146](../../lib/services/chart_analytics_service.dart#L110-L146) · [lib/screens/chart_screen.dart · build(), EmptyState và ChartContent · 189–205](../../lib/screens/chart_screen.dart#L189-L205) · [lib/controllers/chart_controller.dart · setMode(), setRange() · 26–36](../../lib/controllers/chart_controller.dart#L26-L36)

```mermaid
sequenceDiagram
  participant U as ChartScreen
  participant S as ChartController + filter / groupByCategory
  participant D as Hive: giao dịch và tỷ giá
  U->>U: Biểu đồ thu hoặc chi
  U->>D: Đọc giao dịch
  U->>S: Gửi dữ liệu và bộ lọc kỳ
  S->>S: Lọc kỳ, quy đổi và nhóm theo danh mục
  S-->>U: Tổng theo danh mục
```

### 17. Báo cáo và cảnh báo hạn mức

**[ĐÃ XÁC MINH]** Báo cáo gọi `totalIncome`, `totalExpense` và `summarizeMonthly` riêng. Khác với Trang chủ, `totalIncome` vẫn cộng khoản đầu kỳ nếu đó là dòng thu trong tháng và không phải chuyển khoản. Hạn mức dương với tỷ lệ đạt 0,8 bắt đầu cảnh báo, đạt 1 chuyển trạng thái chạm/vượt trần. Vòng ngân sách đổi màu và nhãn. Ở đúng 100% nhãn đã là “Vượt quá”. Trong `_save()` của màn giao dịch, không thấy lời gọi `BudgetService.alertMessage` để bật cảnh báo hạn mức sau mỗi lần lưu. Hạn mức không dương có trạng thái chưa đặt. [lib/screens/report_screen.dart · _ReportScreenState.build() · 63–106](../../lib/screens/report_screen.dart#L63-L106) · [lib/services/budget_service.dart · summarizeMonthly() · 94–119](../../lib/services/budget_service.dart#L94-L119) · [lib/models/budget.dart · getBudgetStatus() · 35–43](../../lib/models/budget.dart#L35-L43) · [lib/services/budget_service.dart · totalIncome(), totalExpense() · 34–38](../../lib/services/budget_service.dart#L34-L38) · [lib/services/transaction_summary_service.dart · summarizeMonth(), totalIncome(), totalExpense() · 78–132](../../lib/services/transaction_summary_service.dart#L78-L132) · [lib/services/budget_service.dart · BudgetSummary.status · 8–17](../../lib/services/budget_service.dart#L8-L17) · [lib/widgets/budget_widgets.dart · BudgetRing.build() · 17–51](../../lib/widgets/budget_widgets.dart#L17-L51) · [lib/utils/ui_helpers.dart · T4.statusLabel() · 33–38](../../lib/utils/ui_helpers.dart#L33-L38) · [lib/services/budget_service.dart · alertMessageFrom(), alertMessage() · 200–236](../../lib/services/budget_service.dart#L200-L236) · [lib/screens/add_expense_screen.dart · _save() · 198–292](../../lib/screens/add_expense_screen.dart#L198-L292)

```mermaid
sequenceDiagram
  participant U as ReportScreen
  participant S as BudgetService và BudgetSummary.status
  participant D as Hive: giao dịch, ngân sách
  U->>U: Báo cáo và cảnh báo hạn mức
  U->>D: Lấy giao dịch và hạn mức
  U->>S: Truyền các tập dữ liệu và tháng cần tính
  S->>S: Tính thu, chi và ngân sách hiệu lực
  S-->>U: Mức đã dùng so với hạn mức
```

### 18. Đặt, sửa và xóa hạn mức

**[ĐÃ XÁC MINH]** Chọn tháng và danh mục hoặc hạn mức tổng. Số dương để lưu. Xóa hết chữ số rồi xác nhận trả về 0 và gọi xóa. Nút thùng rác có hộp xác nhận riêng. Chỉ khi lưu hạn mức danh mục, `setBudget` mới tự nâng hoặc thêm bản ghi tháng nếu tổng danh mục cao hơn. Kho phát thay đổi cho màn ngân sách. Hủy nhập giữ nguyên. Xóa khóa không có bản ghi thì kết thúc. [lib/screens/budget_manage_screen.dart · _pickMonth(), _edit() · 27–46](../../lib/screens/budget_manage_screen.dart#L27-L46) · [lib/screens/budget_settings_screen.dart · _edit(), _delete() · 23–47](../../lib/screens/budget_settings_screen.dart#L23-L47) · [lib/services/budget_service.dart · setBudget(), removeBudget() · 137–197](../../lib/services/budget_service.dart#L137-L197) · [lib/widgets/budget_keypad_sheet.dart · _KeypadState._press(), _back() · 28–42](../../lib/widgets/budget_keypad_sheet.dart#L28-L42) · [lib/widgets/budget_keypad_sheet.dart · build(), nút xác nhận · 145–151](../../lib/widgets/budget_keypad_sheet.dart#L145-L151) · [lib/screens/budget_manage_screen.dart · build(), kho được lắng nghe · 71–80](../../lib/screens/budget_manage_screen.dart#L71-L80)

**[ĐÃ XÁC MINH]** Màn Cài đặt ngân sách liệt kê 16 tên cố định trong `CategoryStyle.expenseCategories`. Danh sách chi mặc định có cả “Thú cưng” nhưng bộ chọn hạn mức không có tên này. Hàm `spentFor` so khớp theo tên, dùng tiêu đề khi tên danh mục trống. [lib/screens/budget_settings_screen.dart · BudgetSettingsScreen.build() · 118–145](../../lib/screens/budget_settings_screen.dart#L118-L145) · [lib/utils/category_style.dart · expenseCategories · 9–13](../../lib/utils/category_style.dart#L9-L13) · [lib/data/categories/default_categories.dart · DefaultCategories.expenseCategories · 7–35](../../lib/data/categories/default_categories.dart#L7-L35) · [lib/services/budget_service.dart · categoryOf(), spentFor() · 27–59](../../lib/services/budget_service.dart#L27-L59) · [lib/screens/add_expense_screen.dart · _buildCategoryList() · 432–448](../../lib/screens/add_expense_screen.dart#L432-L448)

```mermaid
sequenceDiagram
  participant U as BudgetManage / BudgetSettings
  participant S as BudgetService.setBudget / removeBudget
  participant D as Hive: budget_box
  U->>S: Đặt, sửa và xóa hạn mức
  S->>D: Tìm theo kỳ rồi thêm, cập nhật hoặc xóa hạn mức
  S-->>U: Ngân sách cập nhật
```

### 19. Tìm kiếm và đặt bộ lọc

**[ĐÃ XÁC MINH]** Từ khóa tìm trong tiêu đề, ghi chú và tên danh mục. Bộ lọc ví riêng so tên ví nguồn hoặc đích đã lưu, nhưng danh sách lựa chọn chỉ lấy tên từ `accountName`. Ngày kết thúc lấy đến 23 giờ 59 phút 59 giây. Khi lọc thu hoặc chi, khoản chuyển bị loại. So sánh tiền với amount của bản ghi. Sắp ngày giảm dần. Trả danh sách có thể rỗng. Hủy hộp lọc giữ điều kiện trước, không cập nhật sổ. [lib/screens/search_screen.dart · _openFilters() · 47–55](../../lib/screens/search_screen.dart#L47-L55) · [lib/screens/search_screen.dart · build() · 99–114](../../lib/screens/search_screen.dart#L99-L114) · [lib/services/transaction_search_service.dart · filter() · 37–77](../../lib/services/transaction_search_service.dart#L37-L77) · [lib/widgets/search/search_filter_sheet.dart · showSearchFilterSheet() · 17–30](../../lib/widgets/search/search_filter_sheet.dart#L17-L30)

```mermaid
sequenceDiagram
  participant U as SearchScreen
  participant S as TransactionSearchService.filter
  participant D as Hive: giao dịch
  U->>U: Tìm kiếm và đặt bộ lọc
  U->>D: Lấy toàn bộ giao dịch
  U->>S: Gửi danh sách và tiêu chí lọc
  S->>S: Lọc rồi sắp ngày giảm dần
  S-->>U: Kết quả đã sắp xếp
```

### 20. Xuất Excel từ danh sách đã lọc

**[ĐÃ XÁC MINH]** Lọc lại với điều kiện hiện tại, lập dòng dữ liệu, đóng gói bảng .xlsx rồi gọi chia sẻ. Đánh dấu đang xuất và dọn trạng thái trong finally. Nếu có ngoại lệ và màn còn hiển thị, báo xuất thất bại. Hàm chia sẻ không xét kết quả chọn nơi nhận. [lib/screens/search_screen.dart · _exportExcel() · 58–78](../../lib/screens/search_screen.dart#L58-L78) · [lib/services/excel_service.dart · buildXlsxBytes(), exportAndShare() · 152–199](../../lib/services/excel_service.dart#L152-L199) · [lib/screens/search_screen.dart · build(), nút xuất · 90–101](../../lib/screens/search_screen.dart#L90-L101)

```mermaid
sequenceDiagram
  participant U as SearchScreen
  participant S as filter → ExcelService.buildXlsxBytes / exportAndShare
  participant D as Hive đọc và hộp chia sẻ thiết bị
  U->>U: Xuất Excel từ danh sách đã lọc
  U->>D: Lấy các dòng từ Hive
  U->>S: Lọc và chuyển kết quả cho ExcelService
  S->>D: Đưa bảng tính cho hộp chia sẻ
  S-->>U: Hoàn tất lời gọi hoặc ném lỗi
```

### 21. Sao lưu JSON

**[ĐÃ XÁC MINH]** Lấy mốc giờ trước khi tạo tệp. Sau khi chuyển bốn tập dữ liệu thành JSON và chờ `shareXFiles` kết thúc bình thường, ghi mốc giờ đó vào settings. Code không kiểm tra kết quả chia sẻ. Thông báo đã tạo tệp không xác nhận bên nhận đã lưu được tệp. Thông báo thành công hoặc lỗi, trạng thái bận ngăn bấm lặp từ màn hình. [lib/screens/profile_screen.dart · _exportBackup() · 97–111](../../lib/screens/profile_screen.dart#L97-L111) · [lib/services/backup_service.dart · exportJsonBytesAsync(), exportAndShare() · 92–120](../../lib/services/backup_service.dart#L92-L120) · [lib/services/backup_service.dart · _encodeBackupJsonBytes() · 16–19](../../lib/services/backup_service.dart#L16-L19) · [lib/screens/profile_screen.dart · build(), _busy · 450–470](../../lib/screens/profile_screen.dart#L450-L470)

```mermaid
sequenceDiagram
  participant U as ProfileScreen
  participant S as BackupService.exportAndShare
  participant D as Hive và trình chia sẻ
  U->>S: Sao lưu JSON
  S->>D: Đọc bốn tập dữ liệu rồi chuyển tệp cho hộp chia sẻ
  S->>D: Ghi mốc bắt đầu nếu lời gọi chia sẻ không ném lỗi
  S-->>U: Hoàn tất hoặc ném lỗi
```

### 22. Nhập và gộp bản sao

**[ĐÃ XÁC MINH]** Kiểm tra tệp, phiên bản, kiểu dữ liệu rồi chọn gộp. Ví so ID, danh mục so ID hoặc tên trong loại, ngân sách so khóa kỳ, giao dịch so dấu nhận dạng và số lần. Thông báo gộp chỉ nêu số giao dịch và ví thêm cùng tổng số mục bỏ qua. Hủy chọn tệp dừng. Màn hiển thị thông điệp của `BackupValidationException`. Ngoại lệ khác đi vào thông báo lỗi chung. Lỗi ghi dẫn tới cố khôi phục. [lib/screens/profile_screen.dart · _importBackup() · 112–190](../../lib/screens/profile_screen.dart#L112-L190) · [lib/services/backup_codec.dart · decodeBytes(), decodeJson() · 50–110](../../lib/services/backup_codec.dart#L50-L110) · [lib/services/backup_service.dart · restore() · 147–171](../../lib/services/backup_service.dart#L147-L171) · [lib/services/backup_service.dart · _applyMerge() · 221–299](../../lib/services/backup_service.dart#L221-L299) · [lib/services/backup_service.dart · pickAndParseBackupFile() · 122–137](../../lib/services/backup_service.dart#L122-L137) · [lib/services/backup_codec.dart · expenseSignature() · 143–157](../../lib/services/backup_codec.dart#L143-L157) · [lib/services/backup_service.dart · _rollback() · 302–308](../../lib/services/backup_service.dart#L302-L308)

```mermaid
sequenceDiagram
  participant U as ProfileScreen
  participant S as pickAndParseBackupFile → restore(merge)
  participant D as Hive: bốn tập dữ liệu
  U->>S: Chọn tệp và kiểm tra định dạng
  alt Hủy hoặc tệp không hợp lệ
    S-->>U: Dừng hoặc thông báo lỗi, chưa ghi
  else Đã đọc được dữ liệu
    S-->>U: Trả nội dung để chọn chế độ
    U->>S: Chọn gộp
    S->>D: Chụp dữ liệu cũ, so khớp và thêm mục mới
    S-->>U: Thống kê khi thành công, cố phục hồi nếu ghi lỗi
  end
```

### 23. Nhập và thay thế bản sao

**[ĐÃ XÁC MINH]** Chọn thay thế cần xác nhận lần nữa. Dịch vụ chụp bốn tập dữ liệu trước khi ghi và lưu thêm bản dự phòng ở settings. Xóa và nạp lại các kho nghiệp vụ, ghi lại danh sách danh mục. Trả thống kê. Khi bước áp dụng lỗi, cố nạp lại bản trước. Lỗi ở bước tạo hoặc lưu dự phòng nằm ngoài khối `try` này. Đây là khôi phục từng bước. [lib/screens/profile_screen.dart · _importBackup() · 112–190](../../lib/screens/profile_screen.dart#L112-L190) · [lib/services/backup_service.dart · restore(), _applyReplace() · 147–207](../../lib/services/backup_service.dart#L147-L207) · [lib/services/backup_service.dart · _rollback() · 302–308](../../lib/services/backup_service.dart#L302-L308)

```mermaid
sequenceDiagram
  participant U as ProfileScreen
  participant S as restore(replace) → _applyReplace
  participant D as Hive: giao dịch, ví, ngân sách, danh mục
  U->>S: Sau khi xác nhận thay thế, gửi dữ liệu đã đọc
  S->>D: Lưu bản dự phòng và thời điểm vào settings
  S->>D: Thay lần lượt ví, danh mục, ngân sách và giao dịch
  alt Thành công
    S-->>U: Trả số bản ghi theo từng loại
  else Lỗi trong bước thay dữ liệu
    S->>D: Thử nạp lại bản chụp trước khi thay
    S-->>U: Báo lỗi
  end
```

### 24. Chọn tiền chính và tỷ giá

**[ĐÃ XÁC MINH]** Chọn đồng chính hoặc đặt tỷ giá dương hữu hạn. Tỷ giá nhập theo tiền chính được đổi về mốc USD trước khi ghi. Có thao tác xóa tỷ giá riêng. Màn nghe cài đặt tính lại số quy đổi. Nếu mã tiền trùng đồng chính, hàm đặt tỷ giá riêng dừng sau khi kiểm tra số hợp lệ. Nhập tỷ giá sai ở hộp chỉnh sửa hiện thông báo. [lib/screens/profile_screen.dart · _pickPrimaryCurrency(), _manageExchangeRates() · 202–222](../../lib/screens/profile_screen.dart#L202-L222) · [lib/widgets/settings/exchange_rates_sheet.dart · _editRate() · 98–149](../../lib/widgets/settings/exchange_rates_sheet.dart#L98-L149) · [lib/services/currency_service.dart · setPrimaryCurrency(), setCustomRateToPrimary(), removeCustomRate() · 39–84](../../lib/services/currency_service.dart#L39-L84) · [lib/widgets/settings/exchange_rates_sheet.dart · _editRate() · 139–152](../../lib/widgets/settings/exchange_rates_sheet.dart#L139-L152) · [lib/screens/chart_screen.dart · build(), nghe thay đổi tỷ giá · 165–182](../../lib/screens/chart_screen.dart#L165-L182)

```mermaid
sequenceDiagram
  participant U as Tôi / CurrencyPicker / bảng tỷ giá
  participant S as setPrimaryCurrency / setCustomRateToPrimary / removeCustomRate
  participant D as Hive: settings
  U->>S: Chọn tiền chính và tỷ giá
  S->>D: Đọc lựa chọn và ghi mã tiền hoặc tỷ giá chuẩn hóa
  S-->>U: Giá trị quy đổi mới
```

### 25. Đổi giao diện, ngôn ngữ và kích thước

**[ĐÃ XÁC MINH]** Lưu lựa chọn sáng/tối/hệ thống, Việt/Anh/hệ thống, cỡ chữ và biểu tượng. Hệ số chữ kết hợp với hệ thống và giới hạn vào 0,8–2,0. MyApp nghe cài đặt rồi dựng lại giao diện. Đóng bộ chọn ngôn ngữ trước khi chọn không ghi. [lib/screens/profile_screen.dart · _pickThemeMode() · 223–249](../../lib/screens/profile_screen.dart#L223-L249) · [lib/screens/profile_screen.dart · _pickLanguage() · 273–307](../../lib/screens/profile_screen.dart#L273-L307) · [lib/services/display_settings_service.dart · effectiveTextScale(), setters · 50–82](../../lib/services/display_settings_service.dart#L50-L82) · [lib/main.dart · MyApp.build() · 35–63](../../lib/main.dart#L35-L63) · [lib/screens/profile_screen.dart · _pickThemeMode(), xử lý lựa chọn · 248–252](../../lib/screens/profile_screen.dart#L248-L252) · [lib/services/theme_service.dart · setThemeMode() · 29–36](../../lib/services/theme_service.dart#L29-L36) · [lib/services/locale_service.dart · setLanguageCode() · 51–55](../../lib/services/locale_service.dart#L51-L55)

```mermaid
sequenceDiagram
  participant U as Tôi / bảng hiển thị
  participant S as ThemeService, LocaleService, DisplaySettingsService
  participant D as Hive: settings
  U->>S: Đổi giao diện, ngôn ngữ và kích thước
  S->>D: Ghi cài đặt và phát thông báo thay đổi
  S-->>U: Giao diện theo lựa chọn
```

### 26. Tạo, đổi và tắt PIN

**[ĐÃ XÁC MINH]** Khi đổi hoặc tắt, màn Tôi yêu cầu `PinEntryScreen` trả về true. Màn này chấp nhận PIN hoặc sinh trắc học nếu đã bật và đủ điều kiện. Màn đặt nhận bốn chữ số. Tắt xóa thông tin PIN, tắt sinh trắc học và đặt lại đếm sai. Xác minh bị hủy thì kết thúc. Cập nhật cờ bảo vệ nền tảng sau thao tác. [lib/screens/profile_screen.dart · _changePin() · 254–270](../../lib/screens/profile_screen.dart#L254-L270) · [lib/screens/profile_screen.dart · _disablePin() · 311–322](../../lib/screens/profile_screen.dart#L311-L322) · [lib/screens/pin_lock_screen.dart · _PinManagementScreenState._enter() · 23–36](../../lib/screens/pin_lock_screen.dart#L23-L36) · [lib/services/pin_security_service.dart · setPin(), clearPin() · 93–105](../../lib/services/pin_security_service.dart#L93-L105) · [lib/screens/pin_lock_screen.dart · _initBiometric(), _authenticateWithBiometrics() · 123–157](../../lib/screens/pin_lock_screen.dart#L123-L157) · [lib/screens/pin_lock_screen.dart · _key() · 219–240](../../lib/screens/pin_lock_screen.dart#L219-L240)

```mermaid
sequenceDiagram
  participant U as Tôi / PinManagementScreen
  participant S as setPin / clearPin
  participant D as Hive: settings
  U->>S: Tạo, đổi và tắt PIN
  S->>D: Ghi hoặc xóa dữ liệu xác minh cục bộ
  S-->>U: Trạng thái PIN mới
```

### 27. Mở khóa và xử lý nhập sai

**[ĐÃ XÁC MINH]** Kiểm tra thời gian khóa còn lại trước khi đối chiếu mã. Thành công xóa bộ đếm. Thất bại tăng số lần sai và có thể đặt thời gian chờ. Kết quả chứa thành công, còn bao nhiêu lần và thời gian chờ. Màn gọi onVerified hoặc trả true. [lib/screens/pin_lock_screen.dart · _PinEntryScreenState._key() · 219–256](../../lib/screens/pin_lock_screen.dart#L219-L256) · [lib/services/pin_security_service.dart · verify() · 177–232](../../lib/services/pin_security_service.dart#L177-L232)

```mermaid
sequenceDiagram
  participant U as PinLockGate / PinEntryScreen
  participant S as PinSecurityService.verify
  participant D as Hive: settings và đồng hồ thiết bị
  U->>S: Mở khóa và xử lý nhập sai
  S->>D: Đọc thời gian khóa rồi cập nhật trạng thái lần thử
  S-->>U: Kết quả kiểm tra mã
```

### 28. Bật và dùng sinh trắc học

**[ĐÃ XÁC MINH]** Bật cần có PIN, thiết bị hỗ trợ và lần xác thực thành công. Khi mở khóa kiểm tra thời gian khóa, khả năng thiết bị và sinh trắc học đã đăng ký. Trả trạng thái thành công, hủy, chưa sẵn sàng hoặc lỗi để giao diện xử lý. [lib/screens/profile_screen.dart · _toggleBiometric() · 68–87](../../lib/screens/profile_screen.dart#L68-L87) · [lib/services/biometric_auth_service.dart · enabled, setEnabled() · 70–80](../../lib/services/biometric_auth_service.dart#L70-L80) · [lib/services/biometric_auth_service.dart · authenticate() · 105–155](../../lib/services/biometric_auth_service.dart#L105-L155) · [lib/screens/pin_lock_screen.dart · _authenticateWithBiometrics() · 143–172](../../lib/screens/pin_lock_screen.dart#L143-L172) · [lib/services/biometric_auth_service.dart · isDeviceCapable(), isAvailable() · 83–103](../../lib/services/biometric_auth_service.dart#L83-L103) · [lib/screens/pin_lock_screen.dart · _initBiometric() · 129–141](../../lib/screens/pin_lock_screen.dart#L129-L141)

```mermaid
sequenceDiagram
  participant U as Tôi / PinEntryScreen
  participant S as BiometricAuthService.authenticate
  participant D as Hệ điều hành và settings
  U->>S: Bật và dùng sinh trắc học
  S->>D: Kiểm tra khóa tạm và khả năng thiết bị trước khi xác thực
  S-->>U: Trạng thái xác thực
```

### 29. Riêng tư và quay lại ứng dụng

**[ĐÃ XÁC MINH]** Đổi cờ riêng tư, đồng bộ bảo vệ cửa sổ trên Android. Khi app chuyển trạng thái, gate xét PIN, riêng tư và thao tác sinh trắc học đang diễn ra. Khi không có hộp sinh trắc học đang xác thực, `inactive` hoặc `paused` bật màn che nếu bật riêng tư hoặc có PIN. Chỉ `paused` kèm PIN mới đặt lại trạng thái khóa. `resumed` gỡ màn che, giữ yêu cầu mở khóa nếu còn. Lỗi plugin được xử lý ở cầu nối. [lib/services/privacy_service.dart · setEnabled(), syncPlatformFlag() · 20–40](../../lib/services/privacy_service.dart#L20-L40) · [android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt · configureFlutterEngine() · 14–33](../../android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt#L14-L33) · [lib/screens/pin_lock_screen.dart · _PinLockGateState · 349–425](../../lib/screens/pin_lock_screen.dart#L349-L425) · [lib/screens/profile_screen.dart · build(), onChanged · 507–514](../../lib/screens/profile_screen.dart#L507-L514)

```mermaid
sequenceDiagram
  participant U as Tôi / PinLockGate
  participant S as PrivacyService và PinLockGate
  participant D as Hive: settings và Android
  U->>S: Riêng tư và quay lại ứng dụng
  S->>D: Đổi cờ thiết bị hoặc che nội dung theo vòng đời
  S-->>U: Màn che hoặc màn khóa
```

### 30. Đọc thông tin và chính sách

**[ĐÃ XÁC MINH]** Nhấn mục thông tin để mở màn chính sách. Phiên bản trên màn này lấy từ hằng `appVersion` viết tay, hiện bằng phiên bản khai báo ở pubspec. Dựng các mục thông tin, không ghi dữ liệu nghiệp vụ ở luồng này. [lib/screens/profile_screen.dart · _ProfileScreenState.build() · 520–527](../../lib/screens/profile_screen.dart#L520-L527) · [lib/app_routes.dart · onGenerateRoute() · 190–194](../../lib/app_routes.dart#L190-L194) · [lib/screens/about_privacy_screen.dart · AboutPrivacyScreen.build() · 4–101](../../lib/screens/about_privacy_screen.dart#L4-L101) · [pubspec.yaml · version · 7](../../pubspec.yaml#L7)

```mermaid
sequenceDiagram
  participant U as Tôi
  participant S as AppRoutes.aboutPrivacy → AboutPrivacyScreen
  participant D as Nội dung tĩnh trong ứng dụng
  U->>S: Đọc thông tin và chính sách
  S->>D: Hiển thị nội dung từ mã màn hình
  S-->>U: Màn thông tin
```
