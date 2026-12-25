# 80 câu hỏi bảo vệ có thể luyện theo cặp

**Cách luyện.** Một bạn đọc câu hỏi, bạn còn lại trả lời ngắn rồi mở đúng file khi được hỏi sâu. Mỗi chủ đề có 3 câu dễ, 4 câu trung bình và 3 câu khó. **[ĐÃ XÁC MINH]** áp dụng cho các mô tả triển khai có dẫn chứng trong từng câu. **[SUY LUẬN]** đánh dấu đánh giá, lý do thiết kế suy ra và phương án thay đổi. **[NHÓM CẦN BỔ SUNG]** dành cho bằng chứng cần người trong nhóm xác nhận. Các ví dụ giả định là bài tập suy luận, không phải kết quả đo.

## 1. Sản phẩm, công nghệ và phiên bản

### 1. Đồ án giải quyết nhu cầu nào? (Dễ)

**Trả lời trong 30 giây.** Ghi thu, chi và chuyển giữa các ví để xem tiền còn ở đâu và đã tiêu bao nhiêu.

**Trả lời sâu.** Một khoản chuyển có mặt trong lịch sử, nhưng hàm tổng tháng bỏ qua khi cộng thu hoặc chi. Đó là khác biệt giữa theo dõi ví và theo dõi chi tiêu.

**Chỉ trong repo.** [lib/services/transaction_summary_service.dart · summarizeMonth() · 78–101](../../lib/services/transaction_summary_service.dart#L78-L101) · [lib/services/account_transaction_service.dart · _addEffect() · 173–201](../../lib/services/account_transaction_service.dart#L173-L201) · [lib/services/account_summary_service.dart · summarize() · 26–56](../../lib/services/account_summary_service.dart#L26-L56)

**Câu vặn tiếp.** Chỉ dòng nào thêm vào danh sách trước khi bỏ qua phép cộng?

### 2. Tài khoản trong mô hình là gì? (Dễ)

**Trả lời trong 30 giây.** Đó là ví tài chính có tên, đồng tiền và số dư.

**Trả lời sâu.** Hai trường includeInTotal và isLiability cho biết cách tính tổng tài sản. Quyền mở ứng dụng được kiểm tra ở PinLockGate riêng.

**Chỉ trong repo.** [lib/models/account.dart · Account · 6–30](../../lib/models/account.dart#L6-L30) · [lib/services/account_summary_service.dart · summarize() · 31–47](../../lib/services/account_summary_service.dart#L31-L47) · [lib/screens/pin_lock_screen.dart · _PinLockGateState · 349–351](../../lib/screens/pin_lock_screen.dart#L349-L351) · [lib/screens/pin_lock_screen.dart · _PinLockGateState.build() · 388–426](../../lib/screens/pin_lock_screen.dart#L388-L426)

**Câu vặn tiếp.** Một ví bị loại khỏi tổng còn hiện trong nhóm không?

### 3. Ứng dụng lưu sổ ở đâu? (Dễ)

**Trả lời trong 30 giây.** Trên thiết bị, trong các box của Hive.

**Trả lời sâu.** Khi khởi động, HiveService đăng ký adapter cho giao dịch, ví và ngân sách rồi mở thêm box động cho cài đặt. Hãy mở main để chỉ thứ tự khởi tạo.

**Chỉ trong repo.** [lib/main.dart · main() · 15–28](../../lib/main.dart#L15-L28) · [lib/services/hive_service.dart · init() · 9–23](../../lib/services/hive_service.dart#L9-L23) · [lib/repositories/category_repository.dart · _write() · 208–209](../../lib/repositories/category_repository.dart#L208-L209)

**Câu vặn tiếp.** Danh mục nằm ở đâu trong bốn box?

### 4. Nhóm dùng phiên bản fl_chart nào? (Trung bình)

**Trả lời trong 30 giây.** Khai báo ^0.66.0, lockfile chốt 0.66.2.

**Trả lời sâu.** Tệp pubspec.yaml nêu khoảng có thể dùng. Khi mô tả bản dựng từ bộ gói hiện tại, trả lời bằng giá trị version của mục fl_chart trong lockfile.

**Chỉ trong repo.** [pubspec.yaml · fl_chart · 26](../../pubspec.yaml#L26) · [pubspec.lock · fl_chart, flutter · 268–280](../../pubspec.lock#L268-L280)

**Câu vặn tiếp.** SDK Flutter có lấy theo dòng 0.0.0 trong lockfile được không?

### 5. SDK và phiên bản sản phẩm khác nhau thế nào? (Trung bình)

**Trả lời trong 30 giây.** 1.0.0+1 là bản của ứng dụng, Dart và Flutter có ràng buộc riêng.

**Trả lời sâu.** Trong workspace có dấu vết lần sinh cấu hình bằng Flutter 3.38.6. Lockfile yêu cầu Flutter từ 3.38.4. Muốn nói về máy demo phải kiểm tra trên chính máy đó.

**Chỉ trong repo.** [pubspec.yaml · version và environment · 7–13](../../pubspec.yaml#L7-L13) · [pubspec.lock · sdks · 925–927](../../pubspec.lock#L925-L927) · [.dart_tool/package_config.json · flutterVersion · 716](../../.dart_tool/package_config.json#L716) · [.gitignore · .dart_tool · 29](../../.gitignore#L29)

**Câu vặn tiếp.** File nào được Git bỏ qua?

### 6. Tại sao dùng Hive cho bài toán này? (Trung bình)

**Trả lời trong 30 giây.** [SUY LUẬN] Ứng dụng cá nhân có thể mở kho trên thiết bị và lưu trực tiếp đối tượng Dart.

**Trả lời sâu.** Code hiện dùng box và adapter. Lợi ích có thể chỉ ra là luồng ghi sổ cục bộ gọn. Nếu cần truy vấn nhiều điều kiện trên sổ rất lớn, phải đánh giá chi phí duyệt hoặc cân nhắc SQLite.

**Chỉ trong repo.** [lib/services/hive_service.dart · init() · 9–23](../../lib/services/hive_service.dart#L9-L23) · [lib/services/transaction_search_service.dart · filter() · 37–77](../../lib/services/transaction_search_service.dart#L37-L77) · [test/performance_benchmark_test.dart · main(), G-01 · 33–110](../../test/performance_benchmark_test.dart#L33-L110)

**Câu vặn tiếp.** Repo có phép đo Hive nhanh hơn SQLite không?

### 7. Khi nào app cần gọi Kotlin? (Trung bình)

**Trả lời trong 30 giây.** Khi đồng bộ cờ bảo vệ cửa sổ Android hoặc đọc đồng hồ thời gian trôi qua.

**Trả lời sâu.** Dart gửi tên phương thức qua MethodChannel. MainActivity xử lý từng tên. Lời gọi ngoài danh mục nhận notImplemented.

**Chỉ trong repo.** [android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt · configureFlutterEngine() · 14–35](../../android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt#L14-L35) · [lib/services/privacy_service.dart · syncPlatformFlag() · 29–39](../../lib/services/privacy_service.dart#L29-L39) · [lib/services/pin_security_service.dart · currentElapsedRealtimeMs() · 66–82](../../lib/services/pin_security_service.dart#L66-L82)

**Câu vặn tiếp.** Trên web hàm đặt cờ xử lý thế nào?

### 8. Dùng intl thì định dạng tiền và tỷ giá được xử lý ra sao? (Khó)

**Trả lời trong 30 giây.** intl định dạng số để đọc. Dịch vụ tiền tệ của app tự quy đổi.

**Trả lời sâu.** CurrencyService.convert nhân số tiền với tỷ giá. format lấy số chữ số và mẫu vi_VN rồi thêm ký hiệu tiền. Thay ngôn ngữ UI chưa chắc làm đổi quy ước định dạng này.

**Chỉ trong repo.** [lib/services/currency_service.dart · round(), convert(), format() · 115–166](../../lib/services/currency_service.dart#L115-L166) · [lib/services/currency_service.dart · _formatsByDigits · 19–24](../../lib/services/currency_service.dart#L19-L24)

**Câu vặn tiếp.** Chỉ cho thầy mã làm tròn trước khi định dạng.

### 9. Nếu xuất Excel trên web thì compute chạy thế nào? (Khó)

**Trả lời trong 30 giây.** Hàm đóng gói được giao cho compute. Flutter web chạy callback trên vòng xử lý sự kiện hiện tại.

**Trả lời sâu.** Trên nền tảng native callback chạy trong isolate riêng. Ngay cả ở đó, danh sách dòng Excel vẫn được dựng trước khi gọi compute. Vì thế cần đo cả bước chuẩn bị lẫn đóng gói.

**Chỉ trong repo.** [lib/services/excel_service.dart · buildXlsxBytes() · 152–181](../../lib/services/excel_service.dart#L152-L181) · [Flutter, compute theo nền tảng](https://api.flutter.dev/flutter/foundation/compute.html)

**Câu vặn tiếp.** Bước nào có thể còn giữ giao diện bận khi có nhiều dòng?

### 10. Có thể lấy số commit làm phần trăm đóng góp không? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Số commit chỉ mô tả lịch sử Git theo tác giả.

**Trả lời sâu.** Một commit có thể lớn hoặc nhỏ, còn việc thiết kế và demo cần hồ sơ riêng. Tại mốc khảo sát có 68 commit trong lịch sử. Đọc bảng Git chương 00 và xác nhận phân công cùng nhóm.

**Chỉ trong repo.** [docs/bao-ve/00-tong-quan.md · Đóng góp ghi nhận trong Git · 54–63](../../docs/bao-ve/00-tong-quan.md#L54-L63)

**Câu vặn tiếp.** Muốn chứng minh ai phụ trách chức năng ngân sách thì cần thêm gì?

## 2. Khởi động, giao diện và kiến trúc

### 11. Chỉ cho thầy điểm bắt đầu chạy app. (Dễ)

**Trả lời trong 30 giây.** main() đợi khởi tạo kho và danh mục rồi gọi runApp.

**Trả lời sâu.** Điều này giúp các màn đầu tiên có thể đọc box đã mở. Nếu khởi tạo chưa xong, đoạn sau await chưa chạy.

**Chỉ trong repo.** [lib/main.dart · main() · 15–29](../../lib/main.dart#L15-L29)

**Câu vặn tiếp.** Nếu một bước khởi tạo ném lỗi, main có màn lỗi riêng ở đâu?

### 12. Vì sao người dùng cũ không thấy hướng dẫn? (Dễ)

**Trả lời trong 30 giây.** shouldShow xét cờ hoàn tất và xem sổ đã có giao dịch hay ví chưa.

**Trả lời sâu.** Khi chưa đặt cờ nhưng đã có dữ liệu, shouldShow trả false. Hoàn tất hướng dẫn ghi cờ vào settings.

**Chỉ trong repo.** [lib/services/onboarding_service.dart · OnboardingService.shouldShow, complete() · 8–23](../../lib/services/onboarding_service.dart#L8-L23)

**Câu vặn tiếp.** Nếu chỉ có ngân sách và chưa có ví/giao dịch thì sao?

### 13. Bốn tab chính là gì? (Dễ)

**Trả lời trong 30 giây.** Trang chủ, Biểu đồ, Báo cáo và Tôi.

**Trả lời sâu.** MainShell khai báo bốn widget theo thứ tự. Tài khoản là lựa chọn nằm trong Báo cáo. Nút + mở màn nhập riêng.

**Chỉ trong repo.** [lib/screens/main_shell.dart · _tabs · 37–42](../../lib/screens/main_shell.dart#L37-L42) · [lib/l10n/app_vi.arb · navHome đến navProfile · 4–7](../../lib/l10n/app_vi.arb#L4-L7) · [lib/screens/report_screen.dart · build() · 58–73](../../lib/screens/report_screen.dart#L58-L73) · [lib/screens/main_shell.dart · build() · 65–100](../../lib/screens/main_shell.dart#L65-L100) · [lib/widgets/common/center_fab_nav_bar.dart · _CenterAddButton.build() · 212–228](../../lib/widgets/common/center_fab_nav_bar.dart#L212-L228) · [lib/l10n/app_vi.arb · reportTabAccounts · 242](../../lib/l10n/app_vi.arb#L242)

**Câu vặn tiếp.** Mở dòng nào để chỉ tài khoản nằm trong Báo cáo?

### 14. Làm sao đổi tab mà còn giữ trạng thái? (Trung bình)

**Trả lời trong 30 giây.** MainShell đổi chỉ số selectedIndex và hiển thị IndexedStack.

**Trả lời sâu.** Các màn trong danh sách con vẫn nằm dưới cùng khung. Khi chọn lại tab hiện tại hàm trả về ngay, khi đổi có thể chạy hiệu ứng mờ dần.

**Chỉ trong repo.** [lib/screens/main_shell.dart · _onSelectTab(), build() · 50–77](../../lib/screens/main_shell.dart#L50-L77)

**Câu vặn tiếp.** Khi người dùng yêu cầu giảm chuyển động thì nhánh nào chạy?

### 15. Chỉ đoạn nào đưa tháng mới ra giao diện. (Trung bình)

**Trả lời trong 30 giây.** HomeController.setMonthYear cập nhật hai giá trị rồi gọi notifyListeners.

**Trả lời sâu.** HomeScreen nghe controller cùng các kho, dùng tháng đã chọn để tính tổng và nhóm ngày. Thay đổi tháng không cần sửa ngày của bất cứ giao dịch nào.

**Chỉ trong repo.** [lib/controllers/home_controller.dart · setMonthYear() · 27–32](../../lib/controllers/home_controller.dart#L27-L32) · [lib/screens/home_screen.dart · build() · 146–159](../../lib/screens/home_screen.dart#L146-L159)

**Câu vặn tiếp.** Tại sao sổ cũng đổi khi một bản ghi được sửa?

### 16. Tại sao nói dự án có repository ở danh mục? (Trung bình)

**Trả lời trong 30 giây.** CategoryRepository tập trung việc lấy, ghi và di chuyển danh mục cũ.

**Trả lời sâu.** CategoryService giữ repository và chuyển tiếp thao tác. Tuy vậy màn sửa ví gọi trực tiếp Hive, nên cần chỉ đúng phạm vi khi nêu mẫu thiết kế.

**Chỉ trong repo.** [lib/services/category_service.dart · CategoryService · 8–16](../../lib/services/category_service.dart#L8-L16) · [lib/repositories/category_repository.dart · initialize(), getAll() · 8–80](../../lib/repositories/category_repository.dart#L8-L80) · [lib/screens/add_account_screen.dart · _save() · 152–167](../../lib/screens/add_account_screen.dart#L152-L167) · [lib/services/category_service.dart · initialize(), save(), remove(), reorder() · 49–58](../../lib/services/category_service.dart#L49-L58)

**Câu vặn tiếp.** Đường dữ liệu nào đi thẳng từ UI đến Hive?

### 17. Đường /expense/add nhận tham số gì? (Trung bình)

**Trả lời trong 30 giây.** Có thể nhận Expense đang sửa, ID ví gợi ý và tùy chọn báo lưu thành công.

**Trả lời sâu.** AppRoutes ép kiểu `AddExpenseArgs?` (có thể vắng đối số) rồi truyền các trường vào AddExpenseScreen. Expense vắng mặt tương ứng luồng tạo mới ở form.

**Chỉ trong repo.** [lib/app_routes.dart · AddExpenseArgs · 20–28](../../lib/app_routes.dart#L20-L28) · [lib/app_routes.dart · onGenerateRoute() · 107–116](../../lib/app_routes.dart#L107-L116) · [lib/screens/add_expense_screen.dart · initState() · 59–100](../../lib/screens/add_expense_screen.dart#L59-L100) · [lib/screens/add_expense_screen.dart · _save() · 223–247](../../lib/screens/add_expense_screen.dart#L223-L247)

**Câu vặn tiếp.** Truyền sai kiểu đối số sẽ được xử lý ở đâu?

### 18. Nếu mở một tên route lạ thì sao? (Khó)

**Trả lời trong 30 giây.** Nhánh default tạo route tới MainShell.

**Trả lời sâu.** Các route được phân nhánh theo settings.name. Đây là điều hướng Flutter trong ứng dụng. Hành vi hồi đáp HTTP không xuất hiện ở hàm này.

**Chỉ trong repo.** [lib/app_routes.dart · onGenerateRoute() · 100–109](../../lib/app_routes.dart#L100-L109) · [lib/app_routes.dart · default · 190–201](../../lib/app_routes.dart#L190-L201)

**Câu vặn tiếp.** Tại sao nhánh default chưa chứng minh ứng dụng có phân quyền?

### 19. Tại sao bọc plugin sinh trắc học bằng một lớp giao diện? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Có thể thay nơi gọi thiết bị thật bằng đối tượng giả trong kiểm thử.

**Trả lời sâu.** BiometricAuthClient liệt kê các thao tác thiết bị phải có. _LocalAuthClient triển khai giao diện, dịch vụ giữ client thay được. Test mô phỏng hộp xác thực đang chờ.

**Chỉ trong repo.** [lib/services/biometric_auth_service.dart · BiometricAuthClient, _LocalAuthClient · 17–48](../../lib/services/biometric_auth_service.dart#L17-L48) · [lib/services/biometric_auth_service.dart · client và resetClient() · 64–68](../../lib/services/biometric_auth_service.dart#L64-L68) · [test/pin_lock_gate_biometric_lifecycle_test.dart · main(), testWidgets · 91–122](../../test/pin_lock_gate_biometric_lifecycle_test.dart#L91-L122)

**Câu vặn tiếp.** Test mô phỏng sự kiện nào khi hộp xác thực vẫn mở?

### 20. Đổi cỡ chữ vì sao ảnh hưởng toàn ứng dụng? (Khó)

**Trả lời trong 30 giây.** MyApp nghe DisplaySettingsService và đặt hệ số chữ qua MediaQuery.

**Trả lời sâu.** Hệ số hiệu lực bằng hệ số hệ thống nhân hệ số người dùng, kẹp từ 0,8 tới 2,0. Chỗ đặt ở gần gốc cây widget làm các màn con nhận cùng giá trị.

**Chỉ trong repo.** [lib/main.dart · MyApp.build() · 35–63](../../lib/main.dart#L35-L63) · [lib/services/display_settings_service.dart · effectiveTextScale() · 50–74](../../lib/services/display_settings_service.dart#L50-L74)

**Câu vặn tiếp.** Nếu hệ thống đặt cỡ rất lớn, giá trị cuối là bao nhiêu?

## 3. Dữ liệu và tương thích

### 21. TypeId và khóa bản ghi khác nhau thế nào? (Dễ)

**Trả lời trong 30 giây.** TypeId cho biết dùng adapter nào đọc đối tượng. Khóa bản ghi giúp Hive định vị một đối tượng trong box.

**Trả lời sâu.** Expense có typeId 0 nhưng vẫn có thể lưu rất nhiều giao dịch trong expense_box. Lệnh add cấp khóa cho từng dòng.

**Chỉ trong repo.** [lib/services/hive_service.dart · HiveService.init() · 9–23](../../lib/services/hive_service.dart#L9-L23) · [lib/services/hive_service.dart · addExpense() · 35–38](../../lib/services/hive_service.dart#L35-L38) · [lib/models/expense.dart · Expense · 5–14](../../lib/models/expense.dart#L5-L14) · [lib/models/expense.g.dart · ExpenseAdapter.typeId · 9–14](../../lib/models/expense.g.dart#L9-L14)

**Câu vặn tiếp.** Trường số 0 trong Expense có ý nghĩa gì?

### 22. Ví có hai loại định danh nào? (Dễ)

**Trả lời trong 30 giây.** Khóa của Hive và trường Account.id mà giao dịch tham chiếu.

**Trả lời sâu.** Màn tạo ví sinh id từ thời gian micro giây rồi dùng box.add. Dịch vụ tìm ví bằng cách dò trường id. Không nên dùng vị trí hiển thị trong danh sách làm tham chiếu nghiệp vụ.

**Chỉ trong repo.** [lib/screens/add_account_screen.dart · _save() · 138–166](../../lib/screens/add_account_screen.dart#L138-L166) · [lib/services/account_transaction_service.dart · _account() · 158–163](../../lib/services/account_transaction_service.dart#L158-L163) · [lib/models/expense.dart · Expense.accountId, transferToAccountId · 27–42](../../lib/models/expense.dart#L27-L42)

**Câu vặn tiếp.** Nếu ví đổi thứ tự thì giao dịch cũ trỏ theo gì?

### 23. Danh mục được lưu như thế nào? (Dễ)

**Trả lời trong 30 giây.** Một danh sách map ở khóa categories_v2 trong app_settings.

**Trả lời sâu.** CategoryModel.toMap đưa id, tên, loại, biểu tượng, màu, thứ tự và cờ mặc định vào dữ liệu. Repository sắp lại khi đọc.

**Chỉ trong repo.** [lib/models/category_model.dart · toMap() · 55–63](../../lib/models/category_model.dart#L55-L63) · [lib/repositories/category_repository.dart · initialize(), getAll() · 28–80](../../lib/repositories/category_repository.dart#L28-L80) · [lib/repositories/category_repository.dart · _write() · 208–209](../../lib/repositories/category_repository.dart#L208-L209) · [lib/repositories/category_repository.dart · storageKey · 5–9](../../lib/repositories/category_repository.dart#L5-L9) · [lib/services/hive_service.dart · settings · 26–30](../../lib/services/hive_service.dart#L26-L30)

**Câu vặn tiếp.** Nếu kho chưa có danh mục thì lấy từ đâu?

### 24. Tại sao bản ghi giao dịch có cả tên và ID ví? (Trung bình)

**Trả lời trong 30 giây.** [SUY LUẬN] ID giúp liên kết ví, tên cho phép hiển thị hoặc xuất thông tin đã lưu ở giao dịch.

**Trả lời sâu.** Luồng lưu lấy tên và mã tiền của ví theo ID. Bộ xuất ghi tên từ giao dịch. Đổi tên ví sau đó có thể khiến hai nơi mang tên khác nhau.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · _save() · 134–146](../../lib/services/account_transaction_service.dart#L134-L146) · [lib/services/excel_service.dart · buildXlsxBytes() · 156–172](../../lib/services/excel_service.dart#L156-L172) · [lib/services/transaction_search_service.dart · filter() · 69–76](../../lib/services/transaction_search_service.dart#L69-L76) · [lib/screens/add_account_screen.dart · _save(), ghi tên ví · 138–167](../../lib/screens/add_account_screen.dart#L138-L167)

**Câu vặn tiếp.** Muốn lọc theo ID thay cho tên phải sửa dịch vụ nào?

### 25. Khóa nào xác định ngân sách một tháng? (Trung bình)

**Trả lời trong 30 giây.** Dịch vụ tìm theo category, month và year.

**Trả lời sâu.** Ngân sách tổng dùng giá trị quy ước `__monthly__`. Tìm thấy thì sửa amountLimit, chưa có thì tạo Budget có ID riêng.

**Chỉ trong repo.** [lib/services/budget_service.dart · monthlyKey · 25](../../lib/services/budget_service.dart#L25) · [lib/services/budget_service.dart · findBudget() · 77–89](../../lib/services/budget_service.dart#L77-L89) · [lib/services/budget_service.dart · setBudget() · 137–157](../../lib/services/budget_service.dart#L137-L157)

**Câu vặn tiếp.** Có ràng buộc duy nhất của hệ quản trị dữ liệu tại đây không?

### 26. Nếu xóa danh mục đã dùng, giao dịch cũ đi đâu? (Trung bình)

**Trả lời trong 30 giây.** Vẫn ở expense_box với trường category và categoryId đã lưu.

**Trả lời sâu.** Repository chỉ bỏ danh mục khỏi danh sách hiện hành rồi đánh lại thứ tự. Đây là lựa chọn giữ lịch sử. Khi dựng dòng thu chi, màn hình thử tra ID rồi tên. Nếu không tìm được danh mục phù hợp thì dùng `item.title`.

**Chỉ trong repo.** [lib/repositories/category_repository.dart · remove() · 129–142](../../lib/repositories/category_repository.dart#L129-L142) · [lib/repositories/category_repository.dart · _updateReferences() · 171–193](../../lib/repositories/category_repository.dart#L171-L193) · [lib/widgets/home/transaction_tile.dart · TransactionTile.build() · 66–75](../../lib/widgets/home/transaction_tile.dart#L66-L75) · [lib/widgets/home/transaction_tile.dart · TransactionTile.build() · 31–40](../../lib/widgets/home/transaction_tile.dart#L31-L40) · [lib/services/category_service.dart · find() · 22–47](../../lib/services/category_service.dart#L22-L47)

**Câu vặn tiếp.** Khi đổi tên thay vì xóa, quy tắc cập nhật có khác không?

### 27. Ứng dụng đọc danh mục từ bản cũ thế nào? (Trung bình)

**Trả lời trong 30 giây.** CategoryModel.fromMap chuyển biểu tượng/màu kiểu số sang cách lưu mới, có giá trị mặc định.

**Trả lời sâu.** Nếu `categories_v2` đã là danh sách, hàm xử lý danh sách đó rồi kết thúc. Nếu không, repository đọc khóa `categories` cũ, đổi tên hai danh mục cũ đã biết và hợp nhất với danh mục mặc định trước khi ghi.

**Chỉ trong repo.** [lib/models/category_model.dart · fromMap() · 29–52](../../lib/models/category_model.dart#L29-L52) · [lib/repositories/category_repository.dart · initialize() · 8–66](../../lib/repositories/category_repository.dart#L8-L66)

**Câu vặn tiếp.** Nhóm biết cần ghi lại danh sách categories_v2 từ điều kiện nào?

### 28. Tất cả giao dịch cũ thiếu trường đều mở được không? (Khó)

**Trả lời trong 30 giây.** Chưa có bằng chứng cho mọi phiên bản cũ.

**Trả lời sâu.** ExpenseAdapter có giá trị thay thế cho các trường 7–14. Hai trường note và accountName lại được ép kiểu String trực tiếp. Cần mẫu sổ cũ thực tế để xác nhận theo từng phiên bản.

**Chỉ trong repo.** [lib/models/expense.g.dart · ExpenseAdapter.read() · 14–35](../../lib/models/expense.g.dart#L14-L35)

**Câu vặn tiếp.** Chỉ dòng ép kiểu mà nhóm muốn viết test hồi quy.

### 29. Sao lưu JSON có mang thiết lập giao diện không? (Khó)

**Trả lời trong 30 giây.** Phần data xuất gồm ví, danh mục, ngân sách và giao dịch.

**Trả lời sâu.** Hàm dựng map nhận đúng bốn tập. Các cờ theme, ngôn ngữ, khóa và bảng tỷ giá nằm ở settings riêng. Khi thuyết trình phải nêu rõ phạm vi sao lưu.

**Chỉ trong repo.** [lib/services/backup_service.dart · exportJsonString(), exportJsonBytesAsync() · 84–101](../../lib/services/backup_service.dart#L84-L101) · [lib/services/backup_codec.dart · toMap() · 14–31](../../lib/services/backup_codec.dart#L14-L31) · [lib/services/currency_service.dart · customRates · 46–62](../../lib/services/currency_service.dart#L46-L62) · [lib/services/theme_service.dart · themeModeKey · 11–16](../../lib/services/theme_service.dart#L11-L16) · [lib/services/locale_service.dart · languageCode · 8–25](../../lib/services/locale_service.dart#L8-L25) · [lib/services/pin_security_service.dart · setPin() · 93–98](../../lib/services/pin_security_service.dart#L93-L98)

**Câu vặn tiếp.** Sau khi khôi phục trên máy dùng tỷ giá khác, phần hiển thị nào có thể thay đổi?

### 30. Nếu nhập bản sao mới hơn schema hiện tại thì sao? (Khó)

**Trả lời trong 30 giây.** Bộ đọc từ chối và ném BackupValidationException.

**Trả lời sâu.** decodeJson kiểm tra schemaVersion là số nguyên dương rồi so với maxSupportedSchemaVersion. Chỉ tiếp tục tạo các tập dữ liệu khi kiểm tra đạt.

**Chỉ trong repo.** [lib/services/backup_codec.dart · decodeJson() · 72–109](../../lib/services/backup_codec.dart#L72-L109) · [lib/services/backup_service.dart · pickAndParseBackupFile(), restore() · 122–155](../../lib/services/backup_service.dart#L122-L155) · [lib/services/backup_service.dart · maxSupportedSchemaVersion · 74–77](../../lib/services/backup_service.dart#L74-L77) · [lib/screens/profile_screen.dart · _importBackup() · 112–167](../../lib/screens/profile_screen.dart#L112-L167)

**Câu vặn tiếp.** Việc này diễn ra trước hay sau khi xóa dữ liệu hiện tại?

## 4. Số dư, giao dịch và tiền tệ

### 31. Nếu ghi một khoản chi mà không chọn ví thì sao? (Dễ)

**Trả lời trong 30 giây.** Khoản chi vẫn lưu, các trường ví để rỗng.

**Trả lời sâu.** _save của dịch vụ chỉ tìm đối tượng Account khi accountId khác rỗng. _addEffect cũng chỉ thay đổi số dư nếu có ID. Khoản này vẫn tham gia tổng tháng khi đúng kỳ và không bị nhận diện là khoản đầu kỳ.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · _save() · 127–155](../../lib/services/account_transaction_service.dart#L127-L155) · [lib/services/account_transaction_service.dart · _addEffect() · 193–201](../../lib/services/account_transaction_service.dart#L193-L201) · [lib/screens/add_expense_screen.dart · _save() · 198–215](../../lib/screens/add_expense_screen.dart#L198-L215) · [lib/screens/add_expense_screen.dart · _save(), ví tùy chọn · 234–247](../../lib/screens/add_expense_screen.dart#L234-L247) · [lib/services/transaction_summary_service.dart · summarizeMonth() · 78–97](../../lib/services/transaction_summary_service.dart#L78-L97)

**Câu vặn tiếp.** Kiểm tra nào vẫn bắt buộc ở form?

### 32. Chi 120 từ ví còn 100 có giống chuyển 120 từ ví đó không? (Dễ)

**Trả lời trong 30 giây.** Hai luồng xử lý số dư âm khác nhau.

**Trả lời sâu.** Khoản chi có thể lưu và trả cờ overdrawn. Chuyển khoản mà số dư nguồn dự kiến âm sẽ ném lỗi trước bước ghi. Trang chủ mặc định cho phép hiện cảnh báo sau lưu. Mở form từ lịch sử ví lại tắt thông báo này. Khi chuyển thất bại vì thiếu tiền, biểu mẫu hiện lỗi và không đóng.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · transfer() · 94–103](../../lib/services/account_transaction_service.dart#L94-L103) · [lib/services/account_transaction_service.dart · _save() · 148–155](../../lib/services/account_transaction_service.dart#L148-L155) · [lib/screens/add_expense_screen.dart · _save() · 248–285](../../lib/screens/add_expense_screen.dart#L248-L285) · [lib/app_routes.dart · onGenerateRoute(), showSuccessSnackBar · 107–116](../../lib/app_routes.dart#L107-L116) · [lib/screens/account_transactions_screen.dart · _openAddExpense(), _openEditExpense() · 87–109](../../lib/screens/account_transactions_screen.dart#L87-L109)

**Câu vặn tiếp.** Lỗi chuyển tiền được bắt bởi loại ngoại lệ nào?

### 33. Chuyển khoản tạo bao nhiêu giao dịch? (Dễ)

**Trả lời trong 30 giây.** Một Expense có loại transfer, chứa cả hai đầu ví.

**Trả lời sâu.** Khi thêm mới, hàm chỉ gọi `add` một lần. Khi sửa, hàm chép vào đối tượng hiện có rồi gọi `save`. Số tiền nguồn và đích có hai trường riêng nên cùng một bản ghi mô tả được giao dịch khác loại tiền.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · transfer() · 78–102](../../lib/services/account_transaction_service.dart#L78-L102) · [lib/services/account_transaction_service.dart · _persist() · 233–238](../../lib/services/account_transaction_service.dart#L233-L238) · [lib/services/transaction_summary_service.dart · summarizeAccountMonth() · 146–153](../../lib/services/transaction_summary_service.dart#L146-L153)

**Câu vặn tiếp.** Làm sao màn lịch sử ví đích tìm được bản ghi này?

### 34. Giải thích công thức EUR sang USD. (Trung bình)

**Trả lời trong 30 giây.** Lấy amount nhân với tỷ lệ rateToUsd(EUR) chia rateToUsd(USD), rồi làm tròn đồng đích.

**Trả lời sâu.** Với giá trị mặc định 1,08 và 1, số 10 EUR thành 10,80 USD. Kiểm tra có tỷ giá riêng trước khi áp con số từ bảng tham chiếu.

**Chỉ trong repo.** [lib/utils/currency_data.dart · _rates · 34–42](../../lib/utils/currency_data.dart#L34-L42) · [lib/services/currency_service.dart · rateToUsd(), exchangeRate() · 94–106](../../lib/services/currency_service.dart#L94-L106) · [lib/services/currency_service.dart · convert() · 136–146](../../lib/services/currency_service.dart#L136-L146) · [lib/services/account_transaction_service.dart · transfer(), làm tròn số nguồn · 55–76](../../lib/services/account_transaction_service.dart#L55-L76)

**Câu vặn tiếp.** Nếu hai ví dùng cùng đồng thì có cần chia tỷ giá không?

### 35. Tại sao lưu lại transferToAmount? (Trung bình)

**Trả lời trong 30 giây.** Đó là số tiền ví nhận được đã tính tại lúc lưu khoản chuyển.

**Trả lời sâu.** Khi đảo hoặc áp lại tác động, dịch vụ dùng đúng số đích đã lưu. Nhờ đó thay đổi tỷ giá tham chiếu sau này không buộc tái tính số tiền nhận trong thao tác đảo của giao dịch cũ.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · transfer() · 64–92](../../lib/services/account_transaction_service.dart#L64-L92) · [lib/services/account_transaction_service.dart · _addEffect() · 178–192](../../lib/services/account_transaction_service.dart#L178-L192) · [lib/services/account_transaction_service.dart · _balanceChanges() · 165–171](../../lib/services/account_transaction_service.dart#L165-L171)

**Câu vặn tiếp.** Chỉ dòng cộng ví đích khi hoàn tác.

### 36. Tại sao sửa giao dịch phải đảo tác động cũ? (Trung bình)

**Trả lời trong 30 giây.** Để bỏ chênh lệch do bản trước đã được ghi vào số dư.

**Trả lời sâu.** Ví A bị trừ nhầm 100, sửa thành trừ ví B 80. Map thay đổi phải cho A +100 và B −80. Nếu chỉ áp bản mới thì A vẫn bị trừ nhầm.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · _balanceChanges(), _addEffect() · 165–201](../../lib/services/account_transaction_service.dart#L165-L201)

**Câu vặn tiếp.** Nếu chỉ đổi ghi chú thì map chênh lệch còn gì?

### 37. Hai lần lưu gần nhau được xử lý thế nào? (Trung bình)

**Trả lời trong 30 giây.** Với `save`, `transfer`, `delete` và `restore` của AccountTransactionService, _serialized xếp từng công việc nối sau Future trước.

**Trả lời sâu.** Mỗi lời gọi có Completer nhận kết quả hoặc lỗi riêng. Bắt lỗi trong phần xử lý cho phép hàng đợi tiếp tục phục vụ công việc sau. Phạm vi chỉ gồm các đường dùng _serialized.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · _serialized(), save() · 18–35](../../lib/services/account_transaction_service.dart#L18-L35) · [lib/services/backup_service.dart · restore() · 147–171](../../lib/services/backup_service.dart#L147-L171) · [lib/services/account_transaction_service.dart · transfer() · 37–45](../../lib/services/account_transaction_service.dart#L37-L45) · [lib/services/account_transaction_service.dart · delete(), restore() · 105–118](../../lib/services/account_transaction_service.dart#L105-L118)

**Câu vặn tiếp.** BackupService.restore có dùng chung hàng đợi này không?

### 38. Nếu ghi thành công ví đầu rồi lỗi ở ví thứ hai thì sao? (Khó)

**Trả lời trong 30 giây.** Dịch vụ thử ghi bù các số dư đã giữ trước khi báo lỗi ban đầu.

**Trả lời sâu.** _persist giữ oldBalances và bản cũ khi sửa. Trong catch, từng lần phục hồi có thể lỗi tiếp. Vì thế chính xác nhất là nói có cơ chế cố phục hồi nhiều bước.

**Chỉ trong repo.** [lib/services/account_transaction_service.dart · _persist() · 211–263](../../lib/services/account_transaction_service.dart#L211-L263)

**Câu vặn tiếp.** Cần test điều kiện nào để đánh giá độ bền khi dừng tiến trình?

### 39. Tại sao xóa xong lại cần snapshot để hoàn tác? (Khó)

**Trả lời trong 30 giây.** Sau khi xóa, màn cần một bản độc lập để dựng lại dữ liệu và tác động số dư.

**Trả lời sâu.** HomeScreen chụp dữ liệu trước khi xóa. restore sao chép lại, tính tác động của giao dịch mới và ghi. Khóa vật lý cấp lại có thể khác dù nội dung nghiệp vụ như cũ.

**Chỉ trong repo.** [lib/screens/home_screen.dart · _performDeleteWithUndo() · 60–87](../../lib/screens/home_screen.dart#L60-L87) · [lib/services/account_transaction_service.dart · snapshot(), restore() · 105–118](../../lib/services/account_transaction_service.dart#L105-L118) · [lib/services/account_transaction_service.dart · _persist() · 233–238](../../lib/services/account_transaction_service.dart#L233-L238) · [lib/services/account_transaction_service.dart · _persistDelete() · 267–299](../../lib/services/account_transaction_service.dart#L267-L299)

**Câu vặn tiếp.** Có nên so khóa Hive để kết luận hoàn tác sai không?

### 40. Tại sao không cho đổi tiền của ví đã dùng? (Khó)

**Trả lời trong 30 giây.** Màn sửa chặn đổi mã tiền khi có giao dịch tham chiếu ví đó.

**Trả lời sâu.** [SUY LUẬN] Nếu đổi tự do, số dư và lịch sử lưu mã tiền cũ sẽ cần quy tắc chuyển đổi rõ ràng. accountIsUsed xét cả ví nguồn lẫn ví nhận.

**Chỉ trong repo.** [lib/screens/add_account_screen.dart · _save() · 127–136](../../lib/screens/add_account_screen.dart#L127-L136) · [lib/services/account_transaction_service.dart · accountIsUsed() · 120–125](../../lib/services/account_transaction_service.dart#L120-L125)

**Câu vặn tiếp.** Trường hợp ví chỉ từng nhận tiền chuyển có bị chặn không?

## 5. Báo cáo, ngân sách, tìm kiếm

### 41. Vì sao chuyển 100.000 mà tổng chi vẫn như trước? (Dễ)

**Trả lời trong 30 giây.** summarizeMonth giữ dòng chuyển trong danh sách rồi bỏ qua bước cộng tiền.

**Trả lời sâu.** Dòng items.add đứng trước continue. Thu/chi mới được cộng sau bước loại chuyển và đầu kỳ. Đây là hai kết quả khác nhau của cùng lần duyệt.

**Chỉ trong repo.** [lib/services/transaction_summary_service.dart · summarizeMonth() · 78–99](../../lib/services/transaction_summary_service.dart#L78-L99)

**Câu vặn tiếp.** Chỉ đúng hai dòng thể hiện thứ tự đó.

### 42. Hai giao dịch khác giờ được gộp ngày như thế nào? (Dễ)

**Trả lời trong 30 giây.** Chìa khóa nhóm là ngày được tạo chỉ có năm, tháng, ngày.

**Trả lời sâu.** Sau khi gom nhóm, hàm sắp các ngày giảm dần rồi sắp từng danh sách theo thời điểm. Hàm tính tổng thu, chi theo đồng tiền đích. Tiêu đề ngày chỉ hiện từng tổng khi số tương ứng lớn hơn 0.

**Chỉ trong repo.** [lib/services/transaction_summary_service.dart · groupByDay() · 177–223](../../lib/services/transaction_summary_service.dart#L177-L223) · [lib/widgets/home/daily_section_header.dart · DailySectionHeader.build() · 76–102](../../lib/widgets/home/daily_section_header.dart#L76-L102)

**Câu vặn tiếp.** Khoản chuyển còn hiển thị trong nhóm ngày không?

### 43. Chi đúng bằng hạn mức được coi là gì? (Dễ)

**Trả lời trong 30 giây.** getBudgetStatus trả exceeded với hạn mức dương khi tỷ lệ lớn hơn hoặc bằng 1.

**Trả lời sâu.** Nếu limit không dương thì trả none trước. Nếu ratio chưa đạt 1 mới xét cảnh báo từ 0,8. Test có số 1000/1000 để kiểm tra ranh giới.

**Chỉ trong repo.** [lib/models/budget.dart · getBudgetStatus() · 35–43](../../lib/models/budget.dart#L35-L43) · [test/budget_service_test.dart · main(), test ngưỡng · 17–22](../../test/budget_service_test.dart#L17-L22)

**Câu vặn tiếp.** Nếu spent = 800 và limit = 1000 thì sao?

### 44. Nếu tổng hạn mức danh mục cao hơn hạn mức tháng? (Trung bình)

**Trả lời trong 30 giây.** Phần tổng hợp chọn giá trị lớn hơn. Khi lưu một hạn mức danh mục, code có thể nâng luôn bản ghi tháng.

**Trả lời sâu.** Ví dụ tổng tháng đặt 1 triệu nhưng các danh mục cộng 1,2 triệu thì dùng 1,2 triệu. Chú thích ưu tiên bản đặt tháng còn thiếu trường hợp này.

**Chỉ trong repo.** [lib/services/budget_service.dart · summarizeMonthly() · 94–119](../../lib/services/budget_service.dart#L94-L119) · [lib/services/budget_service.dart · setBudget(), removeBudget() · 159–197](../../lib/services/budget_service.dart#L159-L197)

**Câu vặn tiếp.** Nếu xóa một danh mục ngân sách thì bản ghi tháng có tự giảm không?

### 45. Tại sao biểu đồ của sáu danh mục chỉ có năm dòng chú giải? (Trung bình)

**Trả lời trong 30 giây.** Khi vượt năm nhóm, giữ bốn nhóm lớn rồi dồn phần sau.

**Trả lời sâu.** Nếu tổng đã sắp là 40,30,12,8,6,4 thì phần cuối bằng 10. Việc nhóm chú giải thực hiện sau khi đã tổng hợp theo danh mục.

**Chỉ trong repo.** [lib/services/chart_analytics_service.dart · maxLegend · 14](../../lib/services/chart_analytics_service.dart#L14) · [lib/services/chart_analytics_service.dart · groupByCategory(), legendEntries() · 134–155](../../lib/services/chart_analytics_service.dart#L134-L155) · [lib/widgets/chart/chart_content.dart · ChartContent.build() · 27–56](../../lib/widgets/chart/chart_content.dart#L27-L56) · [lib/widgets/chart/chart_content.dart · build(), chú giải và danh sách · 81–127](../../lib/widgets/chart/chart_content.dart#L81-L127)

**Câu vặn tiếp.** Đúng năm nhóm thì có dòng khác không?

### 46. Tuần của biểu đồ bắt đầu vào ngày nào? (Trung bình)

**Trả lời trong 30 giây.** Tuần bắt đầu từ thứ hai. Cuối tuần được tính từ ngày đầu cộng sáu ngày.

**Trả lời sâu.** `startOf` lùi `weekday − 1` ngày, ví dụ thứ tư lùi hai ngày về thứ hai. Hàm isoWeek dùng ngày thứ năm trong tuần để xác định năm đánh số tuần khi ở sát giao thừa.

**Chỉ trong repo.** [lib/services/chart_analytics_service.dart · startOf(), endOf() · 19–39](../../lib/services/chart_analytics_service.dart#L19-L39) · [lib/services/chart_analytics_service.dart · isoWeek(), periods() · 55–82](../../lib/services/chart_analytics_service.dart#L55-L82)

**Câu vặn tiếp.** Danh sách kỳ có thể tăng vô hạn theo lịch sử không?

### 47. Bộ tìm kiếm xét những trường chữ nào? (Trung bình)

**Trả lời trong 30 giây.** Tiêu đề, ghi chú và danh mục sau khi chuyển thành chữ thường.

**Trả lời sâu.** Chuỗi tìm được trim ở hai đầu, từ khóa rỗng cho qua nhánh nội dung. Các điều kiện ngày, ví, loại và số tiền nối bằng phép và. Trả kết quả mới nhất trước.

**Chỉ trong repo.** [lib/services/transaction_search_service.dart · filter() · 37–77](../../lib/services/transaction_search_service.dart#L37-L77)

**Câu vặn tiếp.** Bộ lọc tên ví có khớp ví nhận chuyển không?

### 48. Vì sao lịch sử một ví và kết quả lọc theo tên ví có thể khác nhau sau khi đổi tên? (Khó)

**Trả lời trong 30 giây.** Bộ lọc ví trong dịch vụ tìm kiếm so tên ví đã lưu trên giao dịch.

**Trả lời sâu.** Đổi tên ví hiện tại có thể làm tên mới khác tên đã ghi ở giao dịch trước. Màn lịch sử riêng lại chọn theo accountId hoặc, với khoản chuyển, transferToAccountId. Ngoài ra danh sách tên ví cho người dùng chọn chỉ thu thập `accountName`, dù bộ lọc dịch vụ có xét cả tên ví nhận.

**Chỉ trong repo.** [lib/services/transaction_search_service.dart · SearchFilterCriteria · 5–22](../../lib/services/transaction_search_service.dart#L5-L22) · [lib/services/transaction_search_service.dart · filter() · 69–76](../../lib/services/transaction_search_service.dart#L69-L76) · [lib/services/transaction_summary_service.dart · summarizeAccountMonth() · 146–153](../../lib/services/transaction_summary_service.dart#L146-L153) · [lib/screens/add_account_screen.dart · _save() · 152–167](../../lib/screens/add_account_screen.dart#L152-L167) · [lib/widgets/search/search_filter_sheet.dart · showSearchFilterSheet() · 24–30](../../lib/widgets/search/search_filter_sheet.dart#L24-L30) · [lib/screens/account_transactions_screen.dart · build() · 189–215](../../lib/screens/account_transactions_screen.dart#L189-L215)

**Câu vặn tiếp.** Nếu yêu cầu nhóm đổi cách lọc sang ID cần sửa input nào?

### 49. Có thể so trực tiếp số tiền lọc giữa VND và USD không? (Khó)

**Trả lời trong 30 giây.** Bộ lọc hiện tại so min/max với amount trên từng bản ghi.

**Trả lời sâu.** Một giá trị 100 có ý nghĩa khác nhau theo đồng tiền. Biểu đồ quy về tiền chính trước khi cộng còn bộ lọc tiền đọc số gốc. Cần nói rõ quy ước cho người dùng.

**Chỉ trong repo.** [lib/services/transaction_search_service.dart · filter() · 69–77](../../lib/services/transaction_search_service.dart#L69-L77) · [lib/services/chart_analytics_service.dart · groupByCategory() · 134–145](../../lib/services/chart_analytics_service.dart#L134-L145)

**Câu vặn tiếp.** Đoạn quy đổi nào có thể dùng lại nếu đề bài yêu cầu?

### 50. Nếu bản ghi lúc 23 giờ 59 phút 59 giây rưỡi của ngày cuối? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Có thể bị loại khi lọc ngày vì cận cuối dừng ở 23:59:59.

**Trả lời sâu.** Hàm dùng isAfter với mốc dựng đến giây. Một cách sửa là dùng điều kiện trước đầu ngày kế tiếp. Cần thêm hai trường hợp biên để giữ đúng ngày kết thúc.

**Chỉ trong repo.** [lib/services/transaction_search_service.dart · filter() · 52–66](../../lib/services/transaction_search_service.dart#L52-L66)

**Câu vặn tiếp.** Nên giữ hay loại giao dịch đúng 00 giờ ngày kế?

## 6. Tệp, khôi phục và an toàn dữ liệu

### 51. Xuất Excel lấy toàn bộ sổ hay kết quả đang lọc? (Dễ)

**Trả lời trong 30 giây.** Màn tìm kiếm lọc lại theo điều kiện hiện tại rồi chuyển kết quả cho ExcelService.

**Trả lời sâu.** Để demo, thêm ghi chú riêng vào một dòng rồi lọc theo ghi chú. _exportExcel truyền đúng danh sách do `filter` trả về. Nhãn tiêu đề được lấy theo ngôn ngữ.

**Chỉ trong repo.** [lib/screens/search_screen.dart · _exportExcel() · 58–78](../../lib/screens/search_screen.dart#L58-L78) · [lib/services/excel_service.dart · ExcelExportLabels.fromL10n() · 28–46](../../lib/services/excel_service.dart#L28-L46)

**Câu vặn tiếp.** Chỉ dòng chuyển results vào hàm xuất.

### 52. Tại sao một tệp ZIP lại mở được bằng Excel? (Dễ)

**Trả lời trong 30 giây.** XLSX do ứng dụng tạo là gói chứa những tệp XML và liên kết theo cấu trúc bảng tính.

**Trả lời sâu.** Bộ mã hóa ghi phần mô tả nội dung, workbook, sheet và liên kết rồi gọi ZipEncoder. Chỉ đổi tên một tệp ZIP tùy ý sẽ không tạo cấu trúc này.

**Chỉ trong repo.** [lib/services/excel_service.dart · _encodeXlsxIsolate() · 80–96](../../lib/services/excel_service.dart#L80-L96) · [lib/services/excel_service.dart · _encodeXlsxIsolate() · 117–145](../../lib/services/excel_service.dart#L117-L145)

**Câu vặn tiếp.** Tên sheet và nội dung ô có xử lý ký tự đặc biệt không?

### 53. Khi người dùng hủy chọn tệp nhập thì sao? (Dễ)

**Trả lời trong 30 giây.** pickAndParseBackupFile trả null trước bước khôi phục.

**Trả lời sâu.** Ứng dụng tách không có tệp với có tệp nhưng thiếu byte. Trường hợp sau ném ngoại lệ để giải thích vì sao không đọc được.

**Chỉ trong repo.** [lib/services/backup_service.dart · pickAndParseBackupFile() · 122–137](../../lib/services/backup_service.dart#L122-L137) · [lib/services/backup_codec.dart · decodeBytes(), decodeJson() · 50–109](../../lib/services/backup_codec.dart#L50-L109) · [lib/screens/profile_screen.dart · _importBackup() · 112–120](../../lib/screens/profile_screen.dart#L112-L120)

**Câu vặn tiếp.** Đuôi .json có đủ để chấp nhận một bản sao không?

### 54. Phân biệt gộp và thay thế trong một câu. (Trung bình)

**Trả lời trong 30 giây.** Gộp thêm mục còn thiếu theo quy tắc trùng. Thay thế nạp lại các kho nghiệp vụ từ bản sao.

**Trả lời sâu.** Thay thế ghi ảnh dự phòng trước khi áp dụng. RestoreResult trả số thêm theo loại và số bỏ trùng. Cả hai đường có nhánh thử phục hồi khi áp dụng dữ liệu gặp lỗi. Lỗi khi lưu bản dự phòng trước đó xảy ra ngoài khối bắt lỗi này.

**Chỉ trong repo.** [lib/services/backup_service.dart · RestoreResult · 51–67](../../lib/services/backup_service.dart#L51-L67) · [lib/services/backup_service.dart · restore(), _applyReplace() · 147–207](../../lib/services/backup_service.dart#L147-L207) · [lib/services/backup_service.dart · _applyMerge() · 221–299](../../lib/services/backup_service.dart#L221-L299) · [lib/services/backup_service.dart · _rollback() · 302–308](../../lib/services/backup_service.dart#L302-L308)

**Câu vặn tiếp.** Thiết lập giao diện có bị ghi đè toàn bộ khi thay thế không?

### 55. Nếu một tệp chứa hai giao dịch có nội dung giống nhau thì sao? (Trung bình)

**Trả lời trong 30 giây.** Merge đếm số lần xuất hiện theo dấu nhận dạng.

**Trả lời sâu.** Nếu sổ đã có một A và tệp có hai A, A đầu bị bỏ, A thứ hai được thêm. Dùng một tập chỉ chứa có/không sẽ không phân biệt được hai lần xuất hiện.

**Chỉ trong repo.** [lib/services/backup_codec.dart · expenseSignature() · 143–157](../../lib/services/backup_codec.dart#L143-L157) · [lib/services/backup_service.dart · _applyMerge() · 274–289](../../lib/services/backup_service.dart#L274-L289)

**Câu vặn tiếp.** Nếu chỉ đổi ghi chú thì có còn cùng dấu không?

### 56. Gộp danh mục và ngân sách so trùng giống nhau không? (Trung bình)

**Trả lời trong 30 giây.** Danh mục khớp ID hoặc tên chuẩn hóa trong loại. Ngân sách khớp bộ danh mục–tháng–năm.

**Trả lời sâu.** Danh mục mới được gán thứ tự theo số mục hiện có của cùng loại. Ngân sách trùng khóa được bỏ qua ngay. Việc bỏ trùng không đồng nghĩa cập nhật giá trị của bản hiện có.

**Chỉ trong repo.** [lib/services/backup_service.dart · _applyMerge() · 232–272](../../lib/services/backup_service.dart#L232-L272)

**Câu vặn tiếp.** Hai bản có cùng khóa ngân sách nhưng hạn mức khác thì kết quả nào được giữ?

### 57. PIN có được gửi vào tệp JSON không? (Trung bình)

**Trả lời trong 30 giây.** Bộ xuất chỉ lấy bốn nhóm dữ liệu nghiệp vụ.

**Trả lời sâu.** Các khóa xác minh nằm trong app_settings. Danh mục cũng ở settings nhưng được lấy riêng bằng CategoryService.all. Test chỉ kiểm tra chuỗi tên khóa băm không xuất hiện trong mẫu JSON. Phạm vi dữ liệu xuất được xác định rõ hơn trong `toMap`.

**Chỉ trong repo.** [lib/services/backup_service.dart · exportJsonString(), exportJsonBytesAsync() · 84–101](../../lib/services/backup_service.dart#L84-L101) · [test/backup_service_test.dart · main(), round-trip · 116–125](../../test/backup_service_test.dart#L116-L125) · [lib/services/backup_codec.dart · BackupCodec.toMap() · 14–31](../../lib/services/backup_codec.dart#L14-L31) · [lib/services/pin_security_service.dart · setPin() · 93–98](../../lib/services/pin_security_service.dart#L93-L98) · [lib/services/category_service.dart · all · 13–16](../../lib/services/category_service.dart#L13-L16)

**Câu vặn tiếp.** Có thể xuất cả settings thay cho bốn tập để tiện hơn không?

### 58. Tại sao kiểm tra tệp hợp lệ vẫn chưa chứng minh dữ liệu nhất quán? (Khó)

**Trả lời trong 30 giây.** Đúng kiểu từng trường và đúng quan hệ giữa nhiều bản ghi là hai yêu cầu khác nhau.

**Trả lời sâu.** Bộ đọc kiểm tra kiểu số, ngày và danh sách. Khi thay thế, code thêm các bản ghi vào từng box. Muốn xác nhận mọi giao dịch trỏ đúng ví cần có bước hoặc ca kiểm tra liên kết riêng.

**Chỉ trong repo.** [lib/services/backup_codec.dart · decodeJson() · 105–140](../../lib/services/backup_codec.dart#L105-L140) · [lib/services/backup_codec.dart · _requireFiniteDouble() · 225–231](../../lib/services/backup_codec.dart#L225-L231) · [lib/services/backup_service.dart · _applyReplace() · 175–198](../../lib/services/backup_service.dart#L175-L198) · [lib/services/backup_codec.dart · _expenseFromMap() · 326–358](../../lib/services/backup_codec.dart#L326-L358)

**Câu vặn tiếp.** Nếu muốn kiểm tra trước khi ghi thì đặt ở đâu trong luồng nhập?

### 59. Nếu khôi phục bị gián đoạn có bảo đảm trả nguyên trạng không? (Khó)

**Trả lời trong 30 giây.** Không bảo đảm. Nếu lỗi được bắt trong lúc áp dụng, code thử phục hồi rồi ném lại lỗi gốc.

**Trả lời sâu.** _rollback gọi _applyReplace(snapshot) rồi bắt lỗi nếu lần phục hồi cũng thất bại. Không có căn cứ bảo đảm nguyên tử qua mất nguồn từ đoạn code này. Cần kiểm thử lỗi ghi và mở lại kho.

**Chỉ trong repo.** [lib/services/backup_service.dart · restore() · 147–171](../../lib/services/backup_service.dart#L147-L171) · [lib/services/backup_service.dart · _rollback() · 302–308](../../lib/services/backup_service.dart#L302-L308)

**Câu vặn tiếp.** Trước chế độ nào bản dự phòng còn được lưu vào settings?

### 60. Nếu sổ có hàng trăm nghìn giao dịch, bước nhập nào đáng đo nhất? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Đo bộ nhớ khi đọc byte, dựng cấu trúc JSON và giữ ảnh dữ liệu cũ.

**Trả lời sâu.** FilePicker lấy dữ liệu tệp dưới dạng byte, decodeJson dựng các danh sách. Trước khi áp dụng, restore xuất ảnh của sổ hiện tại. [SUY LUẬN] Dung lượng bộ nhớ dùng đồng thời có thể vượt kích thước tệp. G-01 đo tính tổng, không đo nhập tệp.

**Chỉ trong repo.** [lib/services/backup_service.dart · pickAndParseBackupFile(), restore() · 122–155](../../lib/services/backup_service.dart#L122-L155) · [lib/services/backup_codec.dart · decodeJson() · 105–140](../../lib/services/backup_codec.dart#L105-L140) · [test/performance_benchmark_test.dart · main(), G-01 · 33–75](../../test/performance_benchmark_test.dart#L33-L75)

**Câu vặn tiếp.** Bài đo 10.000 giao dịch hiện có thật sự đo bước này không?

## 7. Xác thực, riêng tư và giới hạn triển khai

### 61. Điểm khác nhau giữa xác thực và phân quyền ở đồ án? (Dễ)

**Trả lời trong 30 giây.** Xác thực kiểm tra mở khóa trên thiết bị, còn phân quyền sẽ quyết định ai được làm thao tác nào với tài nguyên.

**Trả lời sâu.** Code hiện có PinLockGate trước màn chính. Các hàm nghiệp vụ nhận dữ liệu giao dịch, không nhận người dùng hay vai trò. Vì vậy chỉ mô tả một sổ cá nhân cục bộ.

**Chỉ trong repo.** [lib/main.dart · MyApp.build() · 65–66](../../lib/main.dart#L65-L66) · [lib/services/account_transaction_service.dart · save(), transfer() · 34–44](../../lib/services/account_transaction_service.dart#L34-L44) · [lib/screens/pin_lock_screen.dart · _PinLockGateState.build() · 388–426](../../lib/screens/pin_lock_screen.dart#L388-L426)

**Câu vặn tiếp.** Nếu thêm tài khoản gia đình cần thay đổi lớp nào ngoài UI?

### 62. PIN được lưu dưới dạng nào? (Dễ)

**Trả lời trong 30 giây.** Ứng dụng lưu salt ngẫu nhiên và giá trị băm dùng đối chiếu.

**Trả lời sâu.** setPin ghi hai mục vào settings và đặt lại trạng thái chờ. verify tính lại kết quả đối chiếu trước khi mở khóa. Mô tả chính xác là băm PIN. Mở box dữ liệu là bước riêng.

**Chỉ trong repo.** [lib/services/pin_security_service.dart · generateSecureSalt(), hashPin(), setPin() · 84–98](../../lib/services/pin_security_service.dart#L84-L98) · [lib/services/pin_security_service.dart · verify() · 194–204](../../lib/services/pin_security_service.dart#L194-L204) · [lib/services/hive_service.dart · init() · 9–23](../../lib/services/hive_service.dart#L9-L23)

**Câu vặn tiếp.** Chỉ đoạn nào tạo salt và đoạn nào mở box?

### 63. Nếu nhập sai PIN nhiều lần thì lúc nào bắt đầu chờ? (Dễ)

**Trả lời trong 30 giây.** Từ lần sai thứ 5 là 30 giây, lần thứ 6 là 60 giây và các lần sau là 5 phút.

**Trả lời sâu.** verify đọc thời gian khóa trước khi xử lý mã. Nếu còn thời gian, trả ngay trạng thái khóa. Khi đối chiếu đúng, hàm xóa bộ đếm và các mốc thời gian.

**Chỉ trong repo.** [lib/services/pin_security_service.dart · _backoffForAttempts(), verify() · 168–232](../../lib/services/pin_security_service.dart#L168-L232) · [lib/services/pin_security_service.dart · maxAttemptsBeforeLock · 45](../../lib/services/pin_security_service.dart#L45) · [lib/services/pin_security_service.dart · resetLockout() · 107–113](../../lib/services/pin_security_service.dart#L107-L113)

**Câu vặn tiếp.** Chỉ lời gọi ghi thời điểm hết khóa.

### 64. Nếu thiết bị không có sinh trắc học đã đăng ký? (Trung bình)

**Trả lời trong 30 giây.** Nếu không bị khóa tạm và thiết bị qua bước kiểm tra hỗ trợ, `authenticate` trả `notEnrolled` khi danh sách đăng ký trống.

**Trả lời sâu.** Nếu phần cứng hoặc hệ điều hành không hỗ trợ thì trả notSupported. Màn Tôi hỏi khả năng thiết bị để hiện tùy chọn. Màn nhập PIN gọi `isAvailable` trước khi tự bật xác thực. Nếu thiếu đăng ký, người dùng vẫn có thể nhập PIN khi hết thời gian khóa.

**Chỉ trong repo.** [lib/services/biometric_auth_service.dart · BiometricAuthStatus · 7–14](../../lib/services/biometric_auth_service.dart#L7-L14) · [lib/services/biometric_auth_service.dart · authenticate() · 105–146](../../lib/services/biometric_auth_service.dart#L105-L146) · [lib/screens/pin_lock_screen.dart · _PinEntryScreenState._key() · 219–241](../../lib/screens/pin_lock_screen.dart#L219-L241) · [lib/screens/profile_screen.dart · _loadBiometricSupport() · 39–43](../../lib/screens/profile_screen.dart#L39-L43) · [lib/screens/profile_screen.dart · build() · 478–498](../../lib/screens/profile_screen.dart#L478-L498) · [lib/services/biometric_auth_service.dart · isDeviceCapable(), isAvailable() · 83–103](../../lib/services/biometric_auth_service.dart#L83-L103) · [lib/screens/pin_lock_screen.dart · _initBiometric() · 129–141](../../lib/screens/pin_lock_screen.dart#L129-L141)

**Câu vặn tiếp.** Nếu PIN đang trong thời gian khóa thì hỏi sinh trắc học trước hay sau?

### 65. Nếu hệ thống phát sự kiện inactive khi đang quét, app xử lý ra sao? (Trung bình)

**Trả lời trong 30 giây.** Gate bỏ qua sự kiện vòng đời khi BiometricAuthService.isAuthenticating đang bật.

**Trả lời sâu.** Dịch vụ đặt cờ khi gọi hộp xác thực, xóa ở finally. Nếu không phân biệt sự kiện này, màn hình có thể tự khóa giữa thao tác hợp lệ. Test vòng đời mô phỏng tình huống đó.

**Chỉ trong repo.** [lib/services/biometric_auth_service.dart · authenticate() · 125–141](../../lib/services/biometric_auth_service.dart#L125-L141) · [lib/screens/pin_lock_screen.dart · didChangeAppLifecycleState() · 367–385](../../lib/screens/pin_lock_screen.dart#L367-L385) · [test/pin_lock_gate_biometric_lifecycle_test.dart · main(), testWidgets · 97–136](../../test/pin_lock_gate_biometric_lifecycle_test.dart#L97-L136)

**Câu vặn tiếp.** Sau khi hộp thoại đóng, vào nền lần nữa thì sao?

### 66. Cờ FLAG_SECURE có tác dụng ở nền tảng nào trong repo? (Trung bình)

**Trả lời trong 30 giây.** Phần gọi cờ cửa sổ chỉ chạy trên Android.

**Trả lời sâu.** Dart bỏ qua web và nền tảng khác, tính secure từ riêng tư hoặc có PIN, rồi chuyển sang Kotlin. Việc che nội dung khi đa nhiệm còn có nhánh ở widget Flutter.

**Chỉ trong repo.** [lib/services/privacy_service.dart · syncPlatformFlag() · 29–39](../../lib/services/privacy_service.dart#L29-L39) · [android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt · configureFlutterEngine() · 18–28](../../android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt#L18-L28) · [lib/screens/pin_lock_screen.dart · didChangeAppLifecycleState() · 367–385](../../lib/screens/pin_lock_screen.dart#L367-L385)

**Câu vặn tiếp.** Tắt riêng tư nhưng vẫn đặt PIN thì cờ Android được tính thế nào?

### 67. Cookie và CSRF token nằm ở đâu trong thao tác nhập chi? (Trung bình)

**Trả lời trong 30 giây.** Đường nhập chi dùng hàm Dart và Hive trên thiết bị. Chưa thấy phiên cookie máy chủ trong luồng này.

**Trả lời sâu.** Bắt đầu ở _save để chỉ dữ liệu đi thẳng đến AccountTransactionService. Một thiết kế tương lai có API web dùng cookie phải đánh giá CSRF theo kiến trúc mới.

**Chỉ trong repo.** [lib/screens/add_expense_screen.dart · _save() · 223–247](../../lib/screens/add_expense_screen.dart#L223-L247) · [lib/services/account_transaction_service.dart · _persist() · 225–238](../../lib/services/account_transaction_service.dart#L225-L238) · [lib/app_routes.dart · onGenerateRoute() · 107–116](../../lib/app_routes.dart#L107-L116)

**Câu vặn tiếp.** Có tên route /expense/add đã đủ kết luận đây là endpoint HTTP chưa?

### 68. Ghi chú có ký tự đặc biệt được đưa vào Excel ra sao? (Khó)

**Trả lời trong 30 giây.** Trình tạo ô đổi ký tự đặc biệt trước khi ghi văn bản XML.

**Trả lời sâu.** Ô chữ dùng kiểu inlineStr. Phần kiểm thử giải nén sheet và tìm biểu diễn ký tự đã được chuyển đổi. Kết luận giới hạn ở đường xuất XLSX. Kiểm thử XSS của app web là phạm vi khác.

**Chỉ trong repo.** [lib/services/excel_service.dart · _encodeXlsxIsolate(), cell() · 80–96](../../lib/services/excel_service.dart#L80-L96) · [test/performance_benchmark_test.dart · main(), G-04 · 127–136](../../test/performance_benchmark_test.dart#L127-L136) · [lib/services/excel_service.dart · buildXlsxBytes(), item.note · 156–172](../../lib/services/excel_service.dart#L156-L172) · [lib/services/excel_service.dart · _encodeXlsxIsolate(), cell() · 103–113](../../lib/services/excel_service.dart#L103-L113)

**Câu vặn tiếp.** Chỉ test kiểm tra dấu nhỏ hơn trong XML.

### 69. Nếu thiếu khóa phát hành Android thì build release có chứng minh đủ điều kiện nộp store không? (Khó)

**Trả lời trong 30 giây.** Chưa đủ. Cấu hình Gradle có nhánh dùng cấu hình ký debug khi không tồn tại `android/key.properties`. Điều kiện này không kiểm tra tính hợp lệ của nội dung tệp.

**Trả lời sâu.** Cần đối chiếu chữ ký của bản nộp và định danh ứng dụng với hồ sơ phát hành. Checklist còn yêu cầu kiểm thử các tính năng trên thiết bị thật.

**Chỉ trong repo.** [android/app/build.gradle.kts · signingConfigs, buildTypes · 41–61](../../android/app/build.gradle.kts#L41-L61) · [docs/RELEASE_CHECKLIST.md · kiểm tra phát hành · 30–46](../../docs/RELEASE_CHECKLIST.md#L30-L46) · [android/app/build.gradle.kts · hasReleaseKeystore · 11–16](../../android/app/build.gradle.kts#L11-L16)

**Câu vặn tiếp.** Chỉ đoạn chọn signingConfigs theo hasReleaseKeystore.

### 70. Có thể nói “ứng dụng đã phát hành iOS và web” không? (Khó)

**Trả lời trong 30 giây.** Có cấu hình và điểm vào, còn trạng thái phát hành cần bằng chứng triển khai.

**Trả lời sâu.** AppDelegate đăng ký plugin ở iOS, index.html nạp Flutter trên web. Hai tệp xác nhận cấu trúc dự án. [NHÓM CẦN BỔ SUNG] Mã bản phát hành, máy đã thử hoặc địa chỉ web thực tế.

**Chỉ trong repo.** [ios/Runner/AppDelegate.swift · application() · 4–12](../../ios/Runner/AppDelegate.swift#L4-L12) · [web/index.html · bootstrap · 32–36](../../web/index.html#L32-L36)

**Câu vặn tiếp.** Nếu thầy yêu cầu demo trên iOS, cần chuẩn bị bằng chứng nào?

## 8. Kiểm thử, tình huống biên và sửa tại chỗ

### 71. Chỉ một ca test kiểm tra quy tắc tài chính. (Dễ)

**Trả lời trong 30 giây.** Chuyển 300 từ ví 1.000 sang ví 200. Test kỳ vọng số dư thành 700 và 500. Cả hai hàm tổng thu, chi của BudgetService đều trả 0 cho khoản chuyển này.

**Trả lời sâu.** Ca này còn xóa giao dịch rồi kiểm tra hai số dư về giá trị cũ. Ca khác kiểm tra chuyển khác tiền. Cần đọc cả dữ liệu của ca mang tên “thiếu số dư”. Một lần gọi dùng hai ID giống nhau, lần khác dùng ví đích không tồn tại. `StateError` xuất hiện khi tìm ví nên ca này chưa chứng minh nhánh chặn số dư âm.

**Chỉ trong repo.** [test/account_transaction_service_test.dart · main(), nhóm transfer · 144–230](../../test/account_transaction_service_test.dart#L144-L230) · [lib/services/account_transaction_service.dart · transfer() · 45–58](../../lib/services/account_transaction_service.dart#L45-L58) · [lib/services/account_transaction_service.dart · _account() · 158–163](../../lib/services/account_transaction_service.dart#L158-L163) · [lib/services/account_transaction_service.dart · transfer(), số dư dự kiến · 94–103](../../lib/services/account_transaction_service.dart#L94-L103)

**Câu vặn tiếp.** Nếu chỉ so số giao dịch tăng thêm một thì bỏ sót điều gì?

### 72. Widget test khác test nghiệp vụ ở đâu? (Dễ)

**Trả lời trong 30 giây.** Widget test dựng một phần giao diện và mô phỏng thao tác, còn test dịch vụ gọi hàm trực tiếp.

**Trả lời sâu.** Ca Home dựng MainShell, nhấn nút + và kiểm tra thanh điều hướng biến mất rồi nhập và lưu. Ca nút + riêng kiểm tra trực tiếp kiểu màn vừa mở. Ca dịch vụ sửa giao dịch kiểm tra tác động ngược lên số dư. [SUY LUẬN] So hai mức giúp khoanh vùng nguyên nhân khi một ca lỗi.

**Chỉ trong repo.** [test/home_add_expense_flow_test.dart · main(), testWidgets · 40–80](../../test/home_add_expense_flow_test.dart#L40-L80) · [test/account_transaction_service_test.dart · main(), test sửa giao dịch · 121–143](../../test/account_transaction_service_test.dart#L121-L143) · [test/center_fab_nav_test.dart · main(), testWidgets() · 107–112](../../test/center_fab_nav_test.dart#L107-L112)

**Câu vặn tiếp.** Test nào chưa thay thế được thử thiết bị thật?

### 73. “100% pass” và độ bao phủ 100% khác nhau ra sao? (Dễ)

**Trả lời trong 30 giây.** Tỷ lệ đạt tính trên các ca đã chạy. Bao phủ dòng đo phần mã đã được thực thi khi chạy.

**Trả lời sâu.** Báo cáo cũ ghi kết quả đạt. README có lệnh thu coverage riêng. [NHÓM CẦN BỔ SUNG] Muốn trả lời bằng số hiện tại, cần kết quả chạy ở đúng commit và môi trường.

**Chỉ trong repo.** [BAO_CAO_DO_AN_MONEY_CHECKER.md · mục 2.2 · 57–71](../../BAO_CAO_DO_AN_MONEY_CHECKER.md#L57-L71) · [README.md · Chạy test và phân tích · 99–105](../../README.md#L99-L105)

**Câu vặn tiếp.** 30 tệp test có tương đương 30 ca test không?

### 74. Thầy yêu cầu chỉ con số chứng minh khả năng chịu tải, trả lời thế nào? (Trung bình)

**Trả lời trong 30 giây.** Có ca tạo 10.000 giao dịch và kỳ vọng từng nhóm tính toán dưới 500 ms.

**Trả lời sâu.** Những con số này mô tả dữ liệu và ngưỡng của test. Chưa phải số đo chạy trên máy hội đồng hay số người dùng đồng thời. Cần chạy lặp trên thiết bị đích rồi báo thời gian thực.

**Chỉ trong repo.** [test/performance_benchmark_test.dart · main(), G-01 · 33–110](../../test/performance_benchmark_test.dart#L33-L110)

**Câu vặn tiếp.** Bài đo có tính thời gian đọc dữ liệu từ đĩa hay chỉ xử lý danh sách?

### 75. Nếu tăng số bản ghi gấp mười, tìm kiếm có thể chậm ở đâu? (Trung bình)

**Trả lời trong 30 giây.** Dịch vụ duyệt toàn bộ danh sách và sắp xếp phần khớp.

**Trả lời sâu.** [SUY LUẬN] Với N đầu vào và K kết quả, phần duyệt tăng gần tuyến tính theo N nếu độ dài chuỗi tương tự, còn bước sắp xếp phụ thuộc K. Đo thời gian gõ lọc và bộ nhớ trước khi đổi thiết kế.

**Chỉ trong repo.** [lib/services/transaction_search_service.dart · filter() · 37–77](../../lib/services/transaction_search_service.dart#L37-L77)

**Câu vặn tiếp.** Bộ lọc rất hẹp nhưng dữ liệu rất nhiều thì bước nào vẫn tốn công?

### 76. Nếu thầy yêu cầu đổi ngưỡng cảnh báo thành 90%? (Trung bình)

**Trả lời trong 30 giây.** [SUY LUẬN] Đổi hằng kBudgetWarningRatio và cập nhật các kỳ vọng theo mốc mới.

**Trả lời sâu.** Giữ đúng thứ tự xét chạm trần trước cảnh báo. Dùng ví dụ 89%, 90%, 100% để đối chiếu. Rà cả câu chữ tài liệu và test đang ghi 80%.

**Chỉ trong repo.** [lib/models/budget.dart · getBudgetStatus() · 35–43](../../lib/models/budget.dart#L35-L43) · [test/budget_service_test.dart · main(), test ngưỡng · 17–22](../../test/budget_service_test.dart#L17-L22) · [README.md · Biểu đồ và ngân sách · 10](../../README.md#L10)

**Câu vặn tiếp.** Có nên sửa trực tiếp màu vàng để thay ngưỡng không?

### 77. Nếu thầy yêu cầu thêm một cột vào tệp Excel, nhóm cần sửa những chỗ nào? (Trung bình)

**Trả lời trong 30 giây.** [SUY LUẬN] Xác định nguồn dữ liệu, thêm tiêu đề và giá trị ở đúng thứ tự khi dựng từng dòng.

**Trả lời sâu.** Phải xét cả nhãn mặc định tiếng Việt lẫn nhãn theo ngôn ngữ. Mã tạo ô số theo chỉ số 7 và 8, tính từ 0. Phải rà vị trí cột và kiểm tra XML đầu ra với nhãn Việt/Anh. Thay mỗi nhãn sẽ tạo tiêu đề không khớp nội dung.

**Chỉ trong repo.** [lib/services/excel_service.dart · ExcelExportLabels.fromL10n(), defaultVi · 11–65](../../lib/services/excel_service.dart#L11-L65) · [lib/services/excel_service.dart · _encodeXlsxIsolate() · 94–116](../../lib/services/excel_service.dart#L94-L116) · [lib/services/excel_service.dart · buildXlsxBytes() · 152–181](../../lib/services/excel_service.dart#L152-L181) · [test/performance_benchmark_test.dart · main(), G-04 · 127–136](../../test/performance_benchmark_test.dart#L127-L136) · [test/localization_en_test.dart · main(), nhãn Excel · 100–138](../../test/localization_en_test.dart#L100-L138)

**Câu vặn tiếp.** Test nào đọc trực tiếp sheet XML?

### 78. Nếu thầy yêu cầu thêm một ngôn ngữ, cần đọc những file nào? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Bắt đầu từ ARB mẫu, bộ sinh dịch, danh sách lựa chọn ngôn ngữ và nhãn trên giao diện.

**Trả lời sâu.** Ngoài việc thêm bản dịch cần nối mã ngôn ngữ vào LocaleService và bộ chọn ở Tôi. Một số chuỗi viết trực tiếp trong onboarding phải chuyển thành khóa dịch nếu muốn phủ toàn bộ.

**Chỉ trong repo.** [l10n.yaml · cấu hình · 1–3](../../l10n.yaml#L1-L3) · [lib/services/locale_service.dart · LocaleService · 8–53](../../lib/services/locale_service.dart#L8-L53) · [lib/screens/profile_screen.dart · _pickLanguage() · 273–306](../../lib/screens/profile_screen.dart#L273-L306) · [lib/screens/onboarding_screen.dart · build() · 82–98](../../lib/screens/onboarding_screen.dart#L82-L98) · [lib/l10n/app_vi.arb · navHome · 4](../../lib/l10n/app_vi.arb#L4) · [lib/l10n/app_localizations.dart · AppLocalizations.supportedLocales · 96–99](../../lib/l10n/app_localizations.dart#L96-L99) · [lib/main.dart · MyApp.build() · 44–50](../../lib/main.dart#L44-L50)

**Câu vặn tiếp.** Làm sao kiểm tra đã dịch cả màn khởi đầu?

### 79. Một bảng màu đạt kiểm tra tương phản có chứng minh toàn ứng dụng đạt chuẩn không? (Khó)

**Trả lời trong 30 giây.** Chỉ xác nhận các cặp màu và điều kiện test đã kiểm tra sau khi chạy đạt.

**Trả lời sâu.** verifyTheme tính tỷ lệ cho các cặp màu chọn trước ở hai theme. Bố cục chữ lớn, trình đọc màn và thao tác thực tế còn cần đánh giá theo màn và thiết bị.

**Chỉ trong repo.** [test/app_theme_contrast_test.dart · main(), verifyTheme() · 33–100](../../test/app_theme_contrast_test.dart#L33-L100) · [test/overflow_accessibility_test.dart · main(), testWidgets · 102–148](../../test/overflow_accessibility_test.dart#L102-L148)

**Câu vặn tiếp.** Test nào liên quan chữ lớn trên màn hình hẹp?

### 80. Nếu phải ưu tiên một cải tiến trước buổi bảo vệ thì chọn thế nào? (Khó)

**Trả lời trong 30 giây.** [SUY LUẬN] Chọn một hành vi có thể đo hoặc lặp lại trên dữ liệu nhỏ, chẳng hạn thống nhất cách tính bản ghi số tiền đầu kỳ.

**Trả lời sâu.** Trang chủ loại bản đầu kỳ khi tổng hợp tháng. totalIncome dùng ở báo cáo có điều kiện khác. Tạo một bản đầu kỳ đánh dấu thu và một khoản thu thật, chốt kết quả mong muốn rồi thêm test chung.

**Chỉ trong repo.** [lib/services/transaction_summary_service.dart · isInitialBalance(), summarizeMonth() · 47–93](../../lib/services/transaction_summary_service.dart#L47-L93) · [lib/services/transaction_summary_service.dart · totalIncome() · 104–116](../../lib/services/transaction_summary_service.dart#L104-L116) · [lib/services/budget_service.dart · totalIncome() · 34–38](../../lib/services/budget_service.dart#L34-L38) · [lib/screens/report_screen.dart · build() · 71–89](../../lib/screens/report_screen.dart#L71-L89)

**Câu vặn tiếp.** Vì sao cần thống nhất yêu cầu trước khi thay điều kiện trong code?
