# Kiến trúc ứng dụng

**[ĐÃ XÁC MINH]** Khi ứng dụng mở, `main()` chờ Hive và danh mục sẵn sàng rồi mới dựng MyApp. Trong thuộc tính `home`, PinLockGate bọc OnboardingGate và MainShell. Khi khóa, Gate vẫn giữ cây con bên dưới, chặn thao tác trỏ, ẩn khỏi công cụ trợ năng rồi phủ màn nhập mã. Khi ghi giao dịch, màn hình gọi hàm Dart trong cùng ứng dụng. Khi xem Trang chủ, màn hình vừa nghe kho Hive vừa gọi dịch vụ tính tổng. [lib/main.dart · main(), MyApp.build() · 15–66](../../lib/main.dart#L15-L66) · [lib/screens/add_expense_screen.dart · _save() · 198–247](../../lib/screens/add_expense_screen.dart#L198-L247) · [lib/screens/home_screen.dart · _HomeScreenState.build() · 146–159](../../lib/screens/home_screen.dart#L146-L159) · [lib/screens/pin_lock_screen.dart · _PinLockGateState.build() · 388–426](../../lib/screens/pin_lock_screen.dart#L388-L426)

```mermaid
flowchart TD
  Start["main"] --> Init["HiveService.init + CategoryService.initialize"]
  Init --> Gate["MyApp → PinLockGate → OnboardingGate → MainShell"]
  Gate --> Home["Trang chủ"]
  Gate --> Form["Màn giao dịch qua nút +"]
  Home --> Sum["TransactionSummaryService"]
  Home -->|Nghe giao dịch và cài đặt| Box["Hive: giao dịch, ví, ngân sách, cài đặt"]
  Form --> Tx["AccountTransactionService"]
  Tx --> Currency["CurrencyService"]
  Tx -->|Ghi số dư ví và giao dịch| Box
  Gate --> Profile["Tôi"]
  Profile --> CategoryUI["Quản lý và sửa danh mục"]
  CategoryUI --> Category["CategoryService → CategoryRepository"]
  Category -->|Ghi danh mục, cập nhật tham chiếu| Box
  Profile --> Backup["BackupService → BackupCodec"]
  Backup --> Box
  Backup --> Device["Trình chọn tệp / hộp chia sẻ"]
```

**[ĐÃ XÁC MINH]** Mũi tên biểu thị bên gọi hoặc đọc. Các cạnh về danh mục, sao lưu và nền tảng có thể kiểm tra ở các vị trí sau. [lib/services/category_service.dart · CategoryService.save() · 49–55](../../lib/services/category_service.dart#L49-L55) · [lib/repositories/category_repository.dart · _write() · 208–209](../../lib/repositories/category_repository.dart#L208-L209) · [lib/services/backup_service.dart · exportJsonBytesAsync(), exportAndShare(), pickAndParseBackupFile() · 92–136](../../lib/services/backup_service.dart#L92-L136) · [lib/screens/profile_screen.dart · _ProfileScreenState.build() · 376–390](../../lib/screens/profile_screen.dart#L376-L390) · [lib/screens/profile_screen.dart · _ProfileScreenState.build() · 450–469](../../lib/screens/profile_screen.dart#L450-L469) · [lib/widgets/common/center_fab_nav_bar.dart · _CenterAddButton.build() · 221–228](../../lib/widgets/common/center_fab_nav_bar.dart#L221-L228) · [lib/screens/category_settings_screen.dart · _edit() · 38–51](../../lib/screens/category_settings_screen.dart#L38-L51) · [lib/screens/add_category_screen.dart · _save() · 50–74](../../lib/screens/add_category_screen.dart#L50-L74) · [lib/services/account_transaction_service.dart · _persist(), làm tròn và ghi · 211–238](../../lib/services/account_transaction_service.dart#L211-L238) · [lib/screens/main_shell.dart · _tabs, build() · 37–80](../../lib/screens/main_shell.dart#L37-L80) · [lib/repositories/category_repository.dart · _updateReferences() · 171–193](../../lib/repositories/category_repository.dart#L171-L193) · [lib/services/hive_service.dart · HiveService.init() · 9–23](../../lib/services/hive_service.dart#L9-L23)

## Những cách tổ chức có thể chỉ ra trong code

| Cách tổ chức | Bằng chứng [ĐÃ XÁC MINH] | Ý nghĩa và phạm vi [SUY LUẬN] |
|---|---|---|
| Dịch vụ nghiệp vụ | `AccountTransactionService.transfer()` kiểm tra và cập nhật số dư. Widget kiểm tra đầu vào, gọi dịch vụ và xử lý kết quả. [lib/screens/add_expense_screen.dart · _save(), phản hồi và lỗi · 248–292](../../lib/screens/add_expense_screen.dart#L248-L292) · [lib/screens/add_expense_screen.dart · _save() · 198–247](../../lib/screens/add_expense_screen.dart#L198-L247) · [lib/services/account_transaction_service.dart · transfer() · 37–102](../../lib/services/account_transaction_service.dart#L37-L102) | Một quy tắc chuyển tiền có thể dùng lại từ nhiều màn và kiểm thử trực tiếp. |
| Repository, lớp chuyên đọc/ghi một loại dữ liệu | CategoryService giữ một CategoryRepository. Repository biết khóa lưu, cách sắp xếp và chuyển dữ liệu cũ. Trang chủ lại đọc giá trị từ box trực tiếp. [lib/repositories/category_repository.dart · initialize(), getAll() · 8–80](../../lib/repositories/category_repository.dart#L8-L80) · [lib/services/category_service.dart · CategoryService · 8–19](../../lib/services/category_service.dart#L8-L19) · [lib/screens/home_screen.dart · build() · 146–159](../../lib/screens/home_screen.dart#L146-L159) | Tên Repository phù hợp với danh mục. Mô tả mọi dữ liệu đều qua repository sẽ sai đường đi ở Trang chủ. |
| Observer, cơ chế bên nghe nhận thông báo | HomeController gọi notifyListeners sau khi đổi tháng. ListenableBuilder của Trang chủ nghe bộ điều khiển và các box rồi dựng lại kết quả. [lib/controllers/home_controller.dart · HomeController.setMonthYear() · 27–32](../../lib/controllers/home_controller.dart#L27-L32) · [lib/screens/home_screen.dart · build() · 146–159](../../lib/screens/home_screen.dart#L146-L159) | Người dùng thấy tổng tháng thay đổi mà nút chọn tháng không cần tự tìm từng dòng trên giao diện để sửa. |
| Adapter, lớp chuyển giữa hai cách biểu diễn | ExpenseAdapter chuyển các trường có số định danh sang dạng nhị phân của Hive. Ở biên thiết bị, _LocalAuthClient thực hiện giao diện BiometricAuthClient, chuyển lời gọi sang plugin. [lib/models/expense.g.dart · ExpenseAdapter.read(), write() · 9–49](../../lib/models/expense.g.dart#L9-L49) · [lib/services/biometric_auth_service.dart · BiometricAuthClient, _LocalAuthClient · 17–49](../../lib/services/biometric_auth_service.dart#L17-L49) · [lib/services/biometric_auth_service.dart · client, resetClient() · 64–68](../../lib/services/biometric_auth_service.dart#L64-L68) | Hai adapter giải quyết hai việc khác nhau. Adapter Hive phục vụ lưu trữ. Giao diện của bộ xác thực giúp thay bằng đối tượng giả khi test. |
| Tách mã chuyển định dạng khỏi điều phối | BackupCodec chuyển đối tượng thành dữ liệu JSON và đọc ngược. BackupService chọn tệp, điều phối ghi, gộp hoặc thay thế. [lib/services/backup_codec.dart · BackupCodec.toMap(), decodeJson() · 14–99](../../lib/services/backup_codec.dart#L14-L99) · [lib/services/backup_service.dart · pickAndParseBackupFile(), restore() · 122–171](../../lib/services/backup_service.dart#L122-L171) | Có thể kiểm tra định dạng mà không cần mở hộp chọn tệp. |
| Hàng đợi ghi và khôi phục khi lỗi | _serialized nối công việc vào một chuỗi Future. _persist giữ số dư trước khi ghi, cố ghi trả lại khi có lỗi rồi ném lại lỗi ban đầu. [lib/services/account_transaction_service.dart · _serialized() · 18–30](../../lib/services/account_transaction_service.dart#L18-L30) · [lib/services/account_transaction_service.dart · _persist() · 211–264](../../lib/services/account_transaction_service.dart#L211-L264) | Phạm vi bảo vệ là các thao tác đi qua hàng đợi trong tiến trình này. Nếu một thao tác bù cũng lỗi hoặc ứng dụng dừng đột ngột, đoạn code này chưa chứng minh việc ghi nhiều box luôn hoàn thành trọn vẹn. |

## Theo dấu một lần cập nhật

```mermaid
sequenceDiagram
  actor U as Người dùng
  participant F as AddExpenseScreen
  participant T as AccountTransactionService
  participant H as Hive
  participant V as HomeScreen
  U->>F: Chọn ví, danh mục, nhập tiền rồi lưu khoản chi
  F->>T: save với giao dịch nhập và bản cũ nếu đang sửa
  T->>T: Xếp hàng, tính chênh lệch
  T->>H: Ghi số dư và giao dịch
  H-->>V: Box thay đổi
  V->>V: Tính lại tổng tháng và nhóm ngày
  T-->>F: Trả trạng thái số dư
  F-->>U: Nếu còn hiển thị, báo khi được phép rồi đóng màn
```

**[ĐÃ XÁC MINH]** Sơ đồ thể hiện quan hệ giữa các thao tác. Thời điểm dựng lại màn hình do Flutter lập lịch. Kết quả boolean của save cho biết khoản chi làm ví âm, trong khi lỗi lưu đi vào nhánh catch. [lib/services/account_transaction_service.dart · save() · 32–35](../../lib/services/account_transaction_service.dart#L32-L35) · [lib/services/account_transaction_service.dart · _save() · 127–155](../../lib/services/account_transaction_service.dart#L127-L155) · [lib/screens/add_expense_screen.dart · _save() · 244–291](../../lib/screens/add_expense_screen.dart#L244-L291) · [lib/screens/home_screen.dart · build() · 146–159](../../lib/screens/home_screen.dart#L146-L159) · [lib/services/transaction_summary_service.dart · summarizeMonth() · 67–101](../../lib/services/transaction_summary_service.dart#L67-L101) · [lib/services/transaction_summary_service.dart · groupByDay() · 177–211](../../lib/services/transaction_summary_service.dart#L177-L211) · [lib/services/account_transaction_service.dart · _persist() · 211–264](../../lib/services/account_transaction_service.dart#L211-L264)

**[SUY LUẬN]** Khi bảo vệ, có thể mô tả là ứng dụng Flutter cục bộ có giao diện, dịch vụ và lớp lưu trữ. Các controller chỉ quản lý một phần trạng thái. Một nhãn chung như “toàn dự án theo MVC” sẽ bỏ qua việc màn ví tự lưu Hive và màn báo cáo tự đọc nhiều kho. [lib/screens/add_account_screen.dart · _AddAccountScreenState._save() · 138–167](../../lib/screens/add_account_screen.dart#L138-L167) · [lib/screens/report_screen.dart · _ReportScreenState.build() · 63–89](../../lib/screens/report_screen.dart#L63-L89)

**[NHÓM CẦN BỔ SUNG]** Nếu nhóm có quyết định kiến trúc ban đầu hoặc lý do chính thức cho việc chọn Hive, bổ sung biên bản. Mã nguồn xác nhận cách hệ thống đang hoạt động.
