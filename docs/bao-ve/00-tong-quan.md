# Sổ thu chi (Money Checker) — Tổng quan bảo vệ

**[ĐÃ XÁC MINH]** Sổ thu chi là ứng dụng Flutter giúp một cá nhân ghi lại tiền vào, tiền ra và tiền chuyển giữa các ví. Flutter là bộ công cụ dùng để xây dựng giao diện. Ứng dụng lưu sổ trên thiết bị bằng Hive. Khi khởi động, `main()` mở kho dữ liệu và chuẩn bị danh mục trước khi hiện giao diện. [A](#nguon-a) · [D](#nguon-d) · [F](#nguon-f)

**Cách đọc chương này.** [ĐÃ XÁC MINH] chỉ nội dung đã đối chiếu với mã nguồn hoặc lịch sử Git. [SUY LUẬN] chỉ cách diễn giải mục tiêu hay kết quả tính từ dữ liệu minh họa. [NHÓM CẦN BỔ SUNG] chỉ thông tin cần nhóm xác nhận. Các chữ cái cuối đoạn dẫn đến file, tên hàm hoặc lớp và số dòng ở cuối chương. Mốc Git khi đọc là `8b5390c`. Chương này dựa trên việc đọc mã nguồn, chưa chạy ứng dụng hay kiểm thử.

## 1. Bài toán và mục tiêu

**[SUY LUẬN]** Một người có 500.000 đồng tiền mặt, trả 50.000 đồng cho bữa ăn rồi chuyển 100.000 đồng sang ví khác của mình. Tiền mặt giảm 150.000 đồng, nhưng người đó chỉ chi tiêu 50.000 đồng. Bài toán của đồ án là ghi đủ cả hai việc để người dùng vừa biết **tiền còn ở đâu**, vừa biết **mình đã tiêu bao nhiêu**. Code thể hiện sự phân biệt này ở hai nơi. Hàm cập nhật số dư xử lý cả hai ví khi chuyển, còn hàm tổng hợp tháng trên Trang chủ giữ giao dịch chuyển trong danh sách và bỏ qua nó khi cộng thu, chi. [E](#nguon-e) · [F](#nguon-f)

| Câu hỏi của người dùng | Mục tiêu có thể trình diễn | Căn cứ |
|---|---|---|
| Hôm nay tôi trả tiền gì, từ ví nào? | [ĐÃ XÁC MINH] Ghi số tiền, ngày, danh mục, ghi chú và ví đã chọn. Xem lại sổ theo ngày trong tháng. | [D](#nguon-d) · [E](#nguon-e) |
| Tiền còn ở từng ví thay đổi ra sao? | [ĐÃ XÁC MINH] Ghi nhận khoản chuyển với ví nguồn, ví nhận và số tiền mỗi bên. Khi hai ví dùng đồng tiền khác nhau, ứng dụng kiểm tra tỷ giá trước khi quy đổi. | [D](#nguon-d) · [F](#nguon-f) |
| Tôi chi nhiều nhất vào đâu, đã gần hết ngân sách chưa? | [ĐÃ XÁC MINH] Biểu đồ xếp tổng theo danh mục từ cao xuống thấp. Màn ngân sách đối chiếu chi tiêu với hạn mức. Với hạn mức dương, từ 80% đến dưới 100% là mức cảnh báo. Đúng 100% đã vào trạng thái `exceeded` (đạt hoặc vượt trần theo điều kiện trong code). | [G](#nguon-g) |
| Cuối tháng tôi muốn xem lại hoặc giữ một bản sổ thì sao? | [ĐÃ XÁC MINH] Xuất kết quả tìm kiếm ra bảng tính Excel. Chức năng sao lưu tạo tệp JSON, tức văn bản có cấu trúc, chứa ví, danh mục, ngân sách và giao dịch để nhập lại. | [H](#nguon-h) · [I](#nguon-i) |

## 2. Ai dùng và dùng chức năng nào?

**[SUY LUẬN]** Tác nhân chính là **người giữ sổ cá nhân trên thiết bị**. Trong các luồng đã khảo sát, điều kiện làm thay đổi màn hình là đã qua hướng dẫn hay chưa, đã đặt PIN hay chưa và thiết bị có hỗ trợ sinh trắc học hay không. Bảng dưới mô tả cùng một người ở từng tình huống. Trong code, `Account` có tên ví, loại tiền và số dư. Khi giảng viên hỏi “tài khoản nào?”, nhóm nên nói rõ đang chỉ **ví tài chính** hay **quyền mở ứng dụng**. [B](#nguon-b) · [C](#nguon-c) · [D](#nguon-d) · [J](#nguon-j)

| Tình huống | Chức năng và nơi thao tác | Căn cứ |
|---|---|---|
| Người mới mở sổ | [ĐÃ XÁC MINH] Xem hoặc bỏ qua hướng dẫn, chọn đồng tiền chính. Nếu đã hoàn tất hướng dẫn hoặc đã có giao dịch hay ví, ứng dụng bỏ qua bước giới thiệu. | [C](#nguon-c) |
| Người dùng hằng ngày | [ĐÃ XÁC MINH] Bốn thẻ điều hướng ở dưới màn hình mang tên **Trang chủ, Biểu đồ, Báo cáo, Tôi**. Nút **+** ở giữa mở màn nhập giao dịch. Tại Trang chủ có thể xem sổ theo ngày, xóa giao dịch và hoàn tác. Ở lịch sử từng ví, vuốt xóa cần xác nhận và không có thanh hoàn tác. | [B](#nguon-b) · [D](#nguon-d) · [E](#nguon-e) |
| Người quản lý ví và ngân sách | [ĐÃ XÁC MINH] Mở **Báo cáo → Tài khoản** để xem phần ví, tạo hoặc chỉnh ví ở màn lưu tài khoản. Phần phân tích của Báo cáo lấy tổng thu, tổng chi và ngân sách tháng. Trong quản lý ngân sách có thể nhập hạn mức mới hoặc xóa hết các chữ số rồi bấm dấu ✓ để xóa bản ghi hạn mức đang chọn. | [B](#nguon-b) · [D](#nguon-d) · [G](#nguon-g) |
| Người rà soát hay sao lưu sổ | [ĐÃ XÁC MINH] Trong **Tôi → Tìm kiếm**, lọc theo nội dung, khoảng ngày, danh mục, ví, loại thu chi hoặc khoảng tiền rồi xuất kết quả. Trong **Tôi** còn có sao lưu và khôi phục. Khi khôi phục, ứng dụng có hai cách xử lý là gộp và thay thế. | [H](#nguon-h) · [I](#nguon-i) |
| Người tùy chỉnh sổ | [ĐÃ XÁC MINH] Trong **Tôi** có quản lý danh mục, giao diện, cỡ chữ, cỡ biểu tượng, tiếng Việt/Anh, đồng tiền chính và tỷ giá. Danh mục có thao tác lưu, xóa và sắp thứ tự. | [H](#nguon-h) · [J](#nguon-j) |
| Người đã bật khóa | [ĐÃ XÁC MINH] PIN là mã số mở ứng dụng. Khi đã có PIN, ứng dụng khởi đầu ở trạng thái khóa. Tùy chọn sinh trắc học (xác minh bằng đặc điểm cơ thể theo khả năng thiết bị) chỉ hiện khi đã có PIN và ứng dụng ghi nhận thiết bị hỗ trợ. | [C](#nguon-c) · [J](#nguon-j) |

## 3. Bài giới thiệu trong khoảng hai phút

**[SUY LUẬN]** Đây là lời nói gợi ý. Hai số dư ban đầu và các khoản tiền dưới đây là ví dụ để tập trình bày. Phần xử lý tương ứng đã được đối chiếu với code. [A](#nguon-a) · [B](#nguon-b) · [D](#nguon-d) · [E](#nguon-e) · [F](#nguon-f) · [G](#nguon-g) · [H](#nguon-h) · [I](#nguon-i)

> Thưa thầy cô, nhóm em xây dựng Sổ thu chi để trả lời hai câu hỏi thường gặp vào cuối tháng. Em đã tiêu bao nhiêu, và tiền của em hiện còn ở ví nào? Hai con số này dễ bị nhầm khi một người dùng cả tiền mặt lẫn ví điện tử.
>
> Ví dụ, đầu ngày em có 500.000 đồng tiền mặt và một ví điện tử đang trống. Em mua bữa trưa hết 50.000 đồng rồi chuyển 100.000 đồng từ tiền mặt sang ví điện tử. Trên ứng dụng, em ghi bữa trưa là khoản chi và chọn chuyển khoản cho lần thứ hai. Lúc này ví tiền mặt còn 350.000 đồng, ví điện tử có 100.000 đồng. Cả hai lần đều có trong sổ, nhưng khi em xem tổng chi tháng trên Trang chủ, hai thao tác ấy chỉ làm tổng chi tăng 50.000 đồng.
>
> Nếu thầy cô muốn xem số tiền ấy được tính như thế nào, nhóm em có thể mở đoạn xử lý chuyển khoản. Ở đó, ứng dụng kiểm tra hai ví, kiểm tra số dư, rồi ghi số tiền đi và đến. Khi lên Biểu đồ, em có thể xem khoản ăn uống cùng các khoản khác trong tháng. Ở Báo cáo, em đối chiếu tổng chi với ngân sách đã đặt.
>
> Nhóm em dùng Flutter để xây dựng giao diện và Hive để lưu dữ liệu ngay trên thiết bị. Khi muốn xem riêng một số giao dịch, em có thể lọc rồi xuất bảng Excel. Khi muốn giữ lại sổ để khôi phục, em dùng chức năng sao lưu.

**[ĐÃ XÁC MINH] Ba điểm mở code khi giảng viên hỏi tiếp.** “Bấm lưu thì đi đâu?” mở `_AddExpenseScreenState._save()`. “Hai ví đổi số dư ở đâu?” mở `AccountTransactionService._addEffect()`. “Tại sao vẫn thấy khoản chuyển trên Trang chủ mà tổng chi không tăng?” mở `TransactionSummaryService.summarizeMonth()` và chỉ hai dòng 80–81 theo thứ tự. [D](#nguon-d) · [F](#nguon-f) · [E](#nguon-e)

## 4. Những chỗ dễ trình bày sai khi dùng tài liệu cũ

| [ĐÃ XÁC MINH] Nguồn mô tả | Hành vi trong mã hiện tại |
|---|---|
| Báo cáo tổng mục 2.1 và báo cáo TV5 từng ghi dự án chưa có mô hình ví. Báo cáo tổng còn ghi ngân sách cố định, tìm kiếm và Excel chưa hoàn thành. [K](#nguon-k) | Có lớp `Account`, hàm chuyển tiền, màn sửa hạn mức và hàm xuất chính kết quả đang lọc. Khi demo có thể chỉ từng điểm này. [D](#nguon-d) · [F](#nguon-f) · [G](#nguon-g) · [H](#nguon-h) |
| README mô tả thanh điều hướng là `NavigationBar`. Báo cáo tổng đề xuất chuyển sang `IndexedStack`. [K](#nguon-k) | Màn chính đã dùng `IndexedStack` (giữ các màn con khi đổi thẻ) và thanh `CenterFabNavBar` của dự án. [B](#nguon-b) |
| Chú thích trên `BudgetService.summarizeMonthly()` dòng 94–96 nói ưu tiên hạn mức tháng đã đặt. [G](#nguon-g) | Dòng 116 lấy **số lớn hơn** giữa hạn mức tháng và tổng các hạn mức danh mục dương trong tháng. Ví dụ, đặt hạn mức tháng 1 triệu và các danh mục cộng lại 1,2 triệu thì hàm trả hạn mức 1,2 triệu. [G](#nguon-g) |
| README ghi 24 tệp test. [README.md · Cấu trúc thư mục · 42](../../README.md#L42) | [ĐÃ XÁC MINH] `git ls-files test` liệt kê 30 tệp Dart tại mốc này. Xem [danh sách kiểm thử ở mục 8](14-do-phu.md). Số tệp chưa cho biết bao nhiêu ca đã đạt. |

## 5. Đóng góp ghi nhận trong Git

**[ĐÃ XÁC MINH]** Tại commit (mốc lưu trong lịch sử mã nguồn) `8b5390c`, lệnh chỉ đọc `git shortlog -sn 8b5390c` nhóm các commit theo tác giả. `git rev-list --count 8b5390c` cho tổng 68 commit trong lịch sử dẫn đến mốc này.

| Tác giả hiển thị trong Git | Số commit |
|---|---:|
| Bruh-Fly | 66 |
| Nguyễn Thái Dương | 1 |
| TuanDu | 1 |
| **Tổng** | **68** |

**[NHÓM CẦN BỔ SUNG]** Nhóm xác nhận họ tên tương ứng, phần việc từng thành viên và người phụ trách demo theo bảng phân công thực tế. Nếu trình bày kết quả khảo sát nhu cầu hay số người dùng thử, cần bổ sung biên bản hoặc số liệu của nhóm.

## Dẫn chứng để mở code

Đường dẫn tính từ gốc repo. Các tệp cấu hình, bản dịch và báo cáo được ghi theo khóa hoặc tên mục vì những tệp đó không khai báo hàm hay lớp.

<a id="nguon-a"></a>

**A. Sản phẩm và nơi lưu dữ liệu**

- `name, description` — [pubspec.yaml, dòng 1–2](../../pubspec.yaml#L1-L2)
- `main()` — [lib/main.dart, dòng 15–28](../../lib/main.dart#L15-L28)
- `HiveService.init()` — [lib/services/hive_service.dart, dòng 7–23](../../lib/services/hive_service.dart#L7-L23)

<a id="nguon-b"></a>

**B. Màn hình chính**

- `_MainShellState._tabs và build()` — [lib/screens/main_shell.dart, dòng 37–99](../../lib/screens/main_shell.dart#L37-L99)
- `navHome, navChart, navReport, navProfile` — [lib/l10n/app_vi.arb, dòng 4–7](../../lib/l10n/app_vi.arb#L4-L7)
- `_CenterAddButton.build()` — [lib/widgets/common/center_fab_nav_bar.dart, dòng 199–228](../../lib/widgets/common/center_fab_nav_bar.dart#L199-L228)
- `_ReportScreenState.build()` — [lib/screens/report_screen.dart, dòng 52–89](../../lib/screens/report_screen.dart#L52-L89)

- [lib/l10n/app_vi.arb · reportTabAnalytics, reportTabAccounts · 241–242](../../lib/l10n/app_vi.arb#L241-L242)
- [lib/screens/account_screen.dart · AccountScreen.build() · 46–65](../../lib/screens/account_screen.dart#L46-L65)

<a id="nguon-c"></a>

**C. Lần đầu sử dụng**

- `MyApp.build()` — [lib/main.dart, dòng 65–66](../../lib/main.dart#L65-L66)
- `OnboardingService.shouldShow và complete()` — [lib/services/onboarding_service.dart, dòng 10–23](../../lib/services/onboarding_service.dart#L10-L23)
- `_OnboardingScreenState._selectCurrency() và build()` — [lib/screens/onboarding_screen.dart, dòng 56–86](../../lib/screens/onboarding_screen.dart#L56-L86)

- [lib/screens/onboarding_screen.dart · _OnboardingGateState._finish(), build() · 17–31](../../lib/screens/onboarding_screen.dart#L17-L31)

<a id="nguon-d"></a>

**D. Ví và sổ giao dịch**

- `Account` — [lib/models/account.dart, dòng 6–30](../../lib/models/account.dart#L6-L30)
- `Expense, isTransfer và isExpense` — [lib/models/expense.dart, dòng 19–71](../../lib/models/expense.dart#L19-L71)
- `_AddAccountScreenState._save()` — [lib/screens/add_account_screen.dart, dòng 138–167](../../lib/screens/add_account_screen.dart#L138-L167)
- `_AddExpenseScreenState._save()` — [lib/screens/add_expense_screen.dart, dòng 198–247](../../lib/screens/add_expense_screen.dart#L198-L247)

<a id="nguon-e"></a>

**E. Xem lại và sửa sổ**

- `_HomeScreenState._performDeleteWithUndo()` — [lib/screens/home_screen.dart, dòng 60–85](../../lib/screens/home_screen.dart#L60-L85)

- [lib/screens/home_screen.dart · _deleteExpense() · 113–122](../../lib/screens/home_screen.dart#L113-L122)
- [lib/screens/home_screen.dart · build(), onDismissed và onDelete · 222–239](../../lib/screens/home_screen.dart#L222-L239)
- `_HomeScreenState.build()` — [lib/screens/home_screen.dart, dòng 154–159](../../lib/screens/home_screen.dart#L154-L159)
- `AccountTransactionService.delete() và restore()` — [lib/services/account_transaction_service.dart, dòng 105–118](../../lib/services/account_transaction_service.dart#L105-L118)
- `TransactionSummaryService.summarizeMonth()` — [lib/services/transaction_summary_service.dart, dòng 67–101](../../lib/services/transaction_summary_service.dart#L67-L101)

- [lib/screens/account_transactions_screen.dart · _confirmAndDelete() · 111–136](../../lib/screens/account_transactions_screen.dart#L111-L136)
- [lib/screens/account_transactions_screen.dart · build(), confirmDismiss · 289–294](../../lib/screens/account_transactions_screen.dart#L289-L294)
- [README.md · Vuốt xóa và hoàn tác · 8](../../README.md#L8)

<a id="nguon-f"></a>

**F. Tiền đi từ ví nào đến ví nào**

- `AccountTransactionService.transfer()` — [lib/services/account_transaction_service.dart, dòng 37–102](../../lib/services/account_transaction_service.dart#L37-L102)
- `_balanceChanges() và _addEffect()` — [lib/services/account_transaction_service.dart, dòng 165–201](../../lib/services/account_transaction_service.dart#L165-L201)
- `_persist()` — [lib/services/account_transaction_service.dart, dòng 211–238](../../lib/services/account_transaction_service.dart#L211-L238)

- [lib/services/account_transaction_service.dart · _save(), _account() · 127–163](../../lib/services/account_transaction_service.dart#L127-L163)

<a id="nguon-g"></a>

**G. Biểu đồ và hạn mức**

- `_ChartScreenState.build()` — [lib/screens/chart_screen.dart, dòng 163–188](../../lib/screens/chart_screen.dart#L163-L188)
- `ChartAnalyticsService.filter() và groupByCategory()` — [lib/services/chart_analytics_service.dart, dòng 110–146](../../lib/services/chart_analytics_service.dart#L110-L146)
- `_BudgetManageScreenState._edit()` — [lib/screens/budget_manage_screen.dart, dòng 37–46](../../lib/screens/budget_manage_screen.dart#L37-L46)
- `BudgetService.summarizeMonthly() và summarizeCategory()` — [lib/services/budget_service.dart, dòng 94–133](../../lib/services/budget_service.dart#L94-L133)
- `kBudgetWarningRatio và getBudgetStatus()` — [lib/models/budget.dart, dòng 35–43](../../lib/models/budget.dart#L35-L43)

- [lib/widgets/budget_keypad_sheet.dart · _KeypadState.build(), xác nhận · 142–151](../../lib/widgets/budget_keypad_sheet.dart#L142-L151)
- [lib/services/budget_service.dart · setBudget(), removeBudget() · 137–197](../../lib/services/budget_service.dart#L137-L197)

<a id="nguon-h"></a>

**H. Tìm kiếm và xuất bảng tính**

- `_ProfileScreenState.build()` — [lib/screens/profile_screen.dart, dòng 376–390](../../lib/screens/profile_screen.dart#L376-L390)
- `TransactionSearchService.filter()` — [lib/services/transaction_search_service.dart, dòng 37–77](../../lib/services/transaction_search_service.dart#L37-L77)
- `_SearchScreenState._exportExcel()` — [lib/screens/search_screen.dart, dòng 58–75](../../lib/screens/search_screen.dart#L58-L75)
- `ExcelService.exportAndShare()` — [lib/services/excel_service.dart, dòng 184–194](../../lib/services/excel_service.dart#L184-L194)

<a id="nguon-i"></a>

**I. Sao lưu**

- `_ProfileScreenState.build()` — [lib/screens/profile_screen.dart, dòng 450–470](../../lib/screens/profile_screen.dart#L450-L470)
- `BackupService.exportJsonBytesAsync() và exportAndShare()` — [lib/services/backup_service.dart, dòng 92–119](../../lib/services/backup_service.dart#L92-L119)
- `BackupService.restore()` — [lib/services/backup_service.dart, dòng 147–171](../../lib/services/backup_service.dart#L147-L171)

- [lib/services/backup_codec.dart · BackupCodec.toMap() · 14–31](../../lib/services/backup_codec.dart#L14-L31)
- [lib/screens/profile_screen.dart · _importBackup() · 112–180](../../lib/screens/profile_screen.dart#L112-L180)

<a id="nguon-j"></a>

**J. Khóa ứng dụng và tùy chỉnh**

- `_PinLockGateState` — [lib/screens/pin_lock_screen.dart, dòng 349–350](../../lib/screens/pin_lock_screen.dart#L349-L350)
- `_PinLockGateState.build()` — [lib/screens/pin_lock_screen.dart, dòng 388–425](../../lib/screens/pin_lock_screen.dart#L388-L425)
- `_ProfileScreenState._pickLanguage()` — [lib/screens/profile_screen.dart, dòng 273–306](../../lib/screens/profile_screen.dart#L273-L306)
- `_ProfileScreenState.build()` — [lib/screens/profile_screen.dart, dòng 392–442](../../lib/screens/profile_screen.dart#L392-L442)
- `_ProfileScreenState.build()` — [lib/screens/profile_screen.dart, dòng 478–515](../../lib/screens/profile_screen.dart#L478-L515)
- `CategoryService.save(), remove() và reorder()` — [lib/services/category_service.dart, dòng 49–54](../../lib/services/category_service.dart#L49-L54)

- [lib/services/biometric_auth_service.dart · isDeviceCapable() · 83–92](../../lib/services/biometric_auth_service.dart#L83-L92)
- [lib/screens/profile_screen.dart · _loadBiometricSupport() · 39–45](../../lib/screens/profile_screen.dart#L39-L45)

<a id="nguon-k"></a>

**K. Đối chiếu mô tả cũ**

- `mục 2.1, các hàng 5–9` — [BAO_CAO_DO_AN_MONEY_CHECKER.md, dòng 51–55](../../BAO_CAO_DO_AN_MONEY_CHECKER.md#L51-L55)
- `Giới hạn tích hợp hiện tại` — [BAO_CAO_TV5_MONEY_CHECKER.md, dòng 30–34](../../BAO_CAO_TV5_MONEY_CHECKER.md#L30-L34)
- `Công nghệ sử dụng` — [README.md, dòng 16–21](../../README.md#L16-L21)
