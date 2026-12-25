# 14. Độ phủ đọc mã nguồn

**[ĐÃ XÁC MINH]** Bảng dưới đây đối chiếu **173 tệp** tại mốc Git `8b5390c` với các liên kết dẫn nguồn của chương 00–13. Có 96 tệp Dart trong `lib/`, 2 tệp bản dịch ARB, 30 tệp Dart trong `test/` và 45 tệp mã nền tảng hoặc cấu hình. **145 tệp** có dẫn chứng trực tiếp ở ít nhất một chương trước, gồm đủ 98 tệp trong `lib/` và 30 tệp trong `test/`. 28 tệp còn lại chỉ được dẫn tại đây, chủ yếu là cấu hình nền tảng.

**Cách dùng.** Tìm tên tệp bằng Ctrl+F, bấm đường dẫn ở cột đầu để mở dòng tiêu biểu. Bấm số chương ở cột cuối để đọc phần giải thích. Số dòng trong cột thứ hai chỉ điểm bắt đầu tra cứu. Các chương thường dẫn sâu hơn vào thân hàm.

| Chương | Nội dung | Chương | Nội dung |
|---|---|---|---|
| [00](00-tong-quan.md) | Tổng quan | [07](07-bao-mat.md) | Bảo mật |
| [01](01-cong-nghe.md) | Công nghệ | [08](08-thuat-toan.md) | Thuật toán |
| [02](02-cau-truc.md) | Cấu trúc | [09](09-cai-dat-demo.md) | Cài đặt và demo |
| [03](03-kien-truc.md) | Kiến trúc | [10](10-danh-gia.md) | Đánh giá |
| [04](04-luong-chuc-nang.md) | Luồng chức năng | [11](11-hoi-dap.md) | Hỏi đáp |
| [05](05-database.md) | Dữ liệu | [12](12-sua-tai-cho.md) | Sửa tại chỗ |
| [06](06-api.md) | API | [13](13-hoc-nhanh.md) | Học nhanh |

## Cách ghi nhận

- **[ĐÃ XÁC MINH]** Dùng danh sách `git ls-files` cho `lib/`, `test/`, `android/`, `ios/`, `web/` và các cấu hình ở gốc. Giữ mã sinh được đưa vào Git như [ExpenseAdapter, dòng 9](../../lib/models/expense.g.dart#L9) và [AppLocalizations, dòng 64](../../lib/l10n/app_localizations.dart#L64). Loại thư viện tải về, đầu ra build, ảnh, báo cáo và tài liệu. Không tính mã đăng ký plugin sinh riêng trên máy. Ví dụ iOS có [quy tắc bỏ qua GeneratedPluginRegistrant, dòng 28](../../ios/.gitignore#L28).
- **[ĐÃ XÁC MINH]** Bảng ghi nhận 8 tệp đã đối chiếu từ đầu đến cuối và 165 tệp đã đọc một phần, kể cả mẫu cấu hình ký. Khi rà lại tài liệu, các đoạn liên quan được kiểm tra thêm theo từng nhận định. “Đã đọc một phần” ghi nhận tối thiểu phần khai báo, cấu hình hoặc logic được dẫn. Chưa xác nhận các dòng còn lại của nhóm này. Riêng mẫu cấu hình ký chỉ xem hướng dẫn và tên trường, không sao chép giá trị.
- **[ĐÃ XÁC MINH]** Cột chương tính theo đường dẫn có số dòng, mỗi chương tính một lần dù có nhiều trích dẫn. “Chỉ chương 14” nghĩa là chưa có liên kết trực tiếp ở chương 00–13. Cột này không tính các chỗ chỉ nhắc tên tệp bằng chữ.
- **[NHÓM CẦN BỔ SUNG]** Độ phủ ở đây đo việc đọc và trích dẫn. Chưa có tỷ lệ câu lệnh được chạy khi kiểm thử. Khi đổi phiên bản, đối chiếu lại mốc Git, tên hàm và số dòng trước buổi bảo vệ.

## 1. Điểm vào, điều hướng và bộ điều khiển (4)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/app_routes.dart`](../../lib/app_routes.dart#L82) | `AppRoutes` · 82 | Đã đọc toàn tệp | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/controllers/chart_controller.dart`](../../lib/controllers/chart_controller.dart#L6) | `ChartController` · 6 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) |
| [`lib/controllers/home_controller.dart`](../../lib/controllers/home_controller.dart#L4) | `HomeController` · 4 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [11](11-hoi-dap.md) |
| [`lib/main.dart`](../../lib/main.dart#L15) | `main()` · 15 | Đã đọc toàn tệp | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |

## 2. Dữ liệu có sẵn và bản dịch (12)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/data/accounts/account_icon_catalog.dart`](../../lib/data/accounts/account_icon_catalog.dart#L3) | `AccountIconDefinition` · 3 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/data/categories/category_colors.dart`](../../lib/data/categories/category_colors.dart#L3) | `CategoryColor` · 3 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/data/categories/category_group_icons.dart`](../../lib/data/categories/category_group_icons.dart#L4) | `categoryIconGroups` · 4 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/data/categories/category_groups.dart`](../../lib/data/categories/category_groups.dart#L3) | `CategoryGroups` · 3 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/data/categories/category_icons.dart`](../../lib/data/categories/category_icons.dart#L4) | `CategoryIcons` · 4 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/data/categories/default_categories.dart`](../../lib/data/categories/default_categories.dart#L6) | `DefaultCategories` · 6 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) |
| [`lib/l10n/app_en.arb`](../../lib/l10n/app_en.arb#L4) | `navHome` · 4 | Đã đọc một phần | [02](02-cau-truc.md) · [12](12-sua-tai-cho.md) |
| [`lib/l10n/app_localizations.dart`](../../lib/l10n/app_localizations.dart#L64) | `AppLocalizations` · 64 | Đã đọc một phần | [01](01-cong-nghe.md) · [11](11-hoi-dap.md) |
| [`lib/l10n/app_localizations_en.dart`](../../lib/l10n/app_localizations_en.dart#L8) | `AppLocalizationsEn` · 8 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/l10n/app_localizations_vi.dart`](../../lib/l10n/app_localizations_vi.dart#L8) | `AppLocalizationsVi` · 8 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/l10n/app_vi.arb`](../../lib/l10n/app_vi.arb#L4) | `navHome` · 4 | Đã đọc một phần | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/l10n/l10n_ext.dart`](../../lib/l10n/l10n_ext.dart#L8) | `AppL10nExt` · 8 | Đã đọc một phần | [02](02-cau-truc.md) |

## 3. Mô hình và kho danh mục (8)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/models/account.dart`](../../lib/models/account.dart#L6) | `Account` · 6 | Đã đọc toàn tệp | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [05](05-database.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/models/account.g.dart`](../../lib/models/account.g.dart#L9) | `AccountAdapter` · 9 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/models/budget.dart`](../../lib/models/budget.dart#L7) | `Budget` · 7 | Đã đọc toàn tệp | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/models/budget.g.dart`](../../lib/models/budget.g.dart#L9) | `BudgetAdapter` · 9 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/models/category_model.dart`](../../lib/models/category_model.dart#L4) | `CategoryType` · 4 | Đã đọc toàn tệp | [05](05-database.md) · [11](11-hoi-dap.md) |
| [`lib/models/expense.dart`](../../lib/models/expense.dart#L6) | `Expense` · 6 | Đã đọc toàn tệp | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [05](05-database.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/models/expense.g.dart`](../../lib/models/expense.g.dart#L9) | `ExpenseAdapter` · 9 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [05](05-database.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`lib/repositories/category_repository.dart`](../../lib/repositories/category_repository.dart#L5) | `CategoryRepository` · 5 | Đã đọc toàn tệp | [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |

## 4. Màn hình (19)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/screens/about_privacy_screen.dart`](../../lib/screens/about_privacy_screen.dart#L4) | `AboutPrivacyScreen` · 4 | Đã đọc một phần | [04](04-luong-chuc-nang.md) |
| [`lib/screens/account_screen.dart`](../../lib/screens/account_screen.dart#L15) | `AccountScreen` · 15 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) |
| [`lib/screens/account_transactions_screen.dart`](../../lib/screens/account_transactions_screen.dart#L24) | `AccountTransactionsScreen` · 24 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/screens/add_account_screen.dart`](../../lib/screens/add_account_screen.dart#L24) | `AddAccountScreen` · 24 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/screens/add_category_screen.dart`](../../lib/screens/add_category_screen.dart#L11) | `AddCategoryScreen` · 11 | Đã đọc một phần | [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [12](12-sua-tai-cho.md) |
| [`lib/screens/add_expense_screen.dart`](../../lib/screens/add_expense_screen.dart#L24) | `AddExpenseScreen` · 24 | Đã đọc một phần | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/screens/budget_manage_screen.dart`](../../lib/screens/budget_manage_screen.dart#L14) | `BudgetManageScreen` · 14 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) |
| [`lib/screens/budget_settings_screen.dart`](../../lib/screens/budget_settings_screen.dart#L13) | `BudgetSettingsScreen` · 13 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [06](06-api.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) |
| [`lib/screens/category_settings_screen.dart`](../../lib/screens/category_settings_screen.dart#L11) | `CategorySettingsScreen` · 11 | Đã đọc một phần | [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) |
| [`lib/screens/chart_screen.dart`](../../lib/screens/chart_screen.dart#L15) | `ChartScreen` · 15 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`lib/screens/currency_picker_screen.dart`](../../lib/screens/currency_picker_screen.dart#L6) | `CurrencyPickerScreen` · 6 | Đã đọc một phần | [06](06-api.md) |
| [`lib/screens/home_screen.dart`](../../lib/screens/home_screen.dart#L24) | `HomeScreen` · 24 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`lib/screens/main_shell.dart`](../../lib/screens/main_shell.dart#L16) | `MainShell` · 16 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/screens/manage_accounts_screen.dart`](../../lib/screens/manage_accounts_screen.dart#L15) | `ManageAccountsScreen` · 15 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) |
| [`lib/screens/onboarding_screen.dart`](../../lib/screens/onboarding_screen.dart#L9) | `OnboardingGate` · 9 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [04](04-luong-chuc-nang.md) · [11](11-hoi-dap.md) |
| [`lib/screens/pin_lock_screen.dart`](../../lib/screens/pin_lock_screen.dart#L12) | `PinManagementScreen` · 12 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`lib/screens/profile_screen.dart`](../../lib/screens/profile_screen.dart#L22) | `ProfileScreen` · 22 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`lib/screens/report_screen.dart`](../../lib/screens/report_screen.dart#L16) | `ReportScreen` · 16 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/screens/search_screen.dart`](../../lib/screens/search_screen.dart#L19) | `SearchScreen` · 19 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |

## 5. Dịch vụ nghiệp vụ và thiết bị (19)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/services/account_summary_service.dart`](../../lib/services/account_summary_service.dart#L23) | `AccountSummaryService` · 23 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`lib/services/account_transaction_service.dart`](../../lib/services/account_transaction_service.dart#L15) | `AccountTransactionService` · 15 | Đã đọc một phần | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/backup_codec.dart`](../../lib/services/backup_codec.dart#L11) | `BackupCodec` · 11 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/backup_service.dart`](../../lib/services/backup_service.dart#L71) | `BackupService` · 71 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/biometric_auth_service.dart`](../../lib/services/biometric_auth_service.dart#L54) | `BiometricAuthService` · 54 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`lib/services/budget_service.dart`](../../lib/services/budget_service.dart#L22) | `BudgetService` · 22 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/category_service.dart`](../../lib/services/category_service.dart#L8) | `CategoryService` · 8 | Đã đọc một phần | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [11](11-hoi-dap.md) |
| [`lib/services/chart_analytics_service.dart`](../../lib/services/chart_analytics_service.dart#L11) | `ChartAnalyticsService` · 11 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/services/currency_service.dart`](../../lib/services/currency_service.dart#L12) | `CurrencyService` · 12 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [11](11-hoi-dap.md) |
| [`lib/services/display_settings_service.dart`](../../lib/services/display_settings_service.dart#L47) | `DisplaySettingsService` · 47 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/services/excel_service.dart`](../../lib/services/excel_service.dart#L148) | `ExcelService` · 148 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/services/hive_service.dart`](../../lib/services/hive_service.dart#L6) | `HiveService` · 6 | Đã đọc toàn tệp | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/locale_service.dart`](../../lib/services/locale_service.dart#L8) | `LocaleService` · 8 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [11](11-hoi-dap.md) |
| [`lib/services/onboarding_service.dart`](../../lib/services/onboarding_service.dart#L5) | `OnboardingService` · 5 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`lib/services/pin_security_service.dart`](../../lib/services/pin_security_service.dart#L30) | `PinSecurityService` · 30 | Đã đọc một phần | [01](01-cong-nghe.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/privacy_service.dart`](../../lib/services/privacy_service.dart#L10) | `PrivacyService` · 10 | Đã đọc một phần | [01](01-cong-nghe.md) · [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [07](07-bao-mat.md) · [11](11-hoi-dap.md) |
| [`lib/services/theme_service.dart`](../../lib/services/theme_service.dart#L8) | `ThemeService` · 8 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [05](05-database.md) · [06](06-api.md) · [11](11-hoi-dap.md) |
| [`lib/services/transaction_search_service.dart`](../../lib/services/transaction_search_service.dart#L34) | `TransactionSearchService` · 34 | Đã đọc một phần | [00](00-tong-quan.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`lib/services/transaction_summary_service.dart`](../../lib/services/transaction_summary_service.dart#L41) | `TransactionSummaryService` · 41 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |

## 6. Giao diện chung và hàm tiện ích (8)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/theme/app_colors.dart`](../../lib/theme/app_colors.dart#L6) | `AppColors` · 6 | Đã đọc một phần | [02](02-cau-truc.md) · [12](12-sua-tai-cho.md) |
| [`lib/theme/app_theme.dart`](../../lib/theme/app_theme.dart#L8) | `AppTheme` · 8 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [12](12-sua-tai-cho.md) |
| [`lib/utils/category_style.dart`](../../lib/utils/category_style.dart#L4) | `CategoryStyle` · 4 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) |
| [`lib/utils/currency_data.dart`](../../lib/utils/currency_data.dart#L1) | `CurrencyInfo` · 1 | Đã đọc một phần | [08](08-thuat-toan.md) · [11](11-hoi-dap.md) |
| [`lib/utils/error_logger.dart`](../../lib/utils/error_logger.dart#L4) | `ErrorLogger` · 4 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [07](07-bao-mat.md) |
| [`lib/utils/motion_utils.dart`](../../lib/utils/motion_utils.dart#L5) | `MotionUtils` · 5 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/utils/number_input_helper.dart`](../../lib/utils/number_input_helper.dart#L7) | `formatEditableAmount()` · 7 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [08](08-thuat-toan.md) · [12](12-sua-tai-cho.md) |
| [`lib/utils/ui_helpers.dart`](../../lib/utils/ui_helpers.dart#L10) | `fmtMoney()` · 10 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) |

## 7. Thành phần giao diện (28)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`lib/widgets/account/account_month_bar.dart`](../../lib/widgets/account/account_month_bar.dart#L14) | `AccountMonthBar` · 14 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/account/account_picker_sheet.dart`](../../lib/widgets/account/account_picker_sheet.dart#L11) | `showAccountPickerSheet()` · 11 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) |
| [`lib/widgets/account/account_selection_card.dart`](../../lib/widgets/account/account_selection_card.dart#L8) | `AccountSelectionCard` · 8 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/budget_keypad_sheet.dart`](../../lib/widgets/budget_keypad_sheet.dart#L6) | `showBudgetKeypad()` · 6 | Đã đọc một phần | [00](00-tong-quan.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) |
| [`lib/widgets/budget_widgets.dart`](../../lib/widgets/budget_widgets.dart#L12) | `BudgetRing` · 12 | Đã đọc một phần | [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) |
| [`lib/widgets/category/category_color_picker.dart`](../../lib/widgets/category/category_color_picker.dart#L4) | `CategoryColorPicker` · 4 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/category/category_grid.dart`](../../lib/widgets/category/category_grid.dart#L9) | `CategoryGrid` · 9 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/category/category_icon.dart`](../../lib/widgets/category/category_icon.dart#L5) | `CategoryIcon` · 5 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/category/category_icon_picker.dart`](../../lib/widgets/category/category_icon_picker.dart#L6) | `CategoryIconPicker` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/chart/chart_content.dart`](../../lib/widgets/chart/chart_content.dart#L14) | `ChartContent` · 14 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [08](08-thuat-toan.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/widgets/chart/chart_range_dialog.dart`](../../lib/widgets/chart/chart_range_dialog.dart#L6) | `showChartRangeDialog()` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/common/amount_text.dart`](../../lib/widgets/common/amount_text.dart#L6) | `AmountText` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/common/center_fab_nav_bar.dart`](../../lib/widgets/common/center_fab_nav_bar.dart#L7) | `CenterFabNavItem` · 7 | Đã đọc một phần | [00](00-tong-quan.md) · [03](03-kien-truc.md) · [04](04-luong-chuc-nang.md) · [11](11-hoi-dap.md) |
| [`lib/widgets/common/confirm_dialog.dart`](../../lib/widgets/common/confirm_dialog.dart#L6) | `showConfirmDialog()` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/common/empty_state.dart`](../../lib/widgets/common/empty_state.dart#L4) | `EmptyState` · 4 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/common/pin_pad.dart`](../../lib/widgets/common/pin_pad.dart#L6) | `PinPad` · 6 | Đã đọc một phần | [02](02-cau-truc.md) · [07](07-bao-mat.md) |
| [`lib/widgets/common/responsive_center.dart`](../../lib/widgets/common/responsive_center.dart#L5) | `ResponsiveCenter` · 5 | Đã đọc một phần | [12](12-sua-tai-cho.md) |
| [`lib/widgets/expense/expense_entry_panel.dart`](../../lib/widgets/expense/expense_entry_panel.dart#L9) | `ExpenseEntryPanel` · 9 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/expense/expense_keypad.dart`](../../lib/widgets/expense/expense_keypad.dart#L7) | `ExpenseKeypad` · 7 | Đã đọc một phần | [02](02-cau-truc.md) · [12](12-sua-tai-cho.md) |
| [`lib/widgets/expense/expense_type_tab_bar.dart`](../../lib/widgets/expense/expense_type_tab_bar.dart#L9) | `ExpenseTypeTabBar` · 9 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/expense/transfer_accounts_view.dart`](../../lib/widgets/expense/transfer_accounts_view.dart#L7) | `TransferAccountsView` · 7 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/home/daily_section_header.dart`](../../lib/widgets/home/daily_section_header.dart#L9) | `DailySectionHeader` · 9 | Đã đọc một phần | [02](02-cau-truc.md) · [08](08-thuat-toan.md) · [11](11-hoi-dap.md) |
| [`lib/widgets/home/month_summary_header.dart`](../../lib/widgets/home/month_summary_header.dart#L12) | `MonthSummaryHeader` · 12 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/home/transaction_tile.dart`](../../lib/widgets/home/transaction_tile.dart#L16) | `TransactionTile` · 16 | Đã đọc một phần | [07](07-bao-mat.md) · [11](11-hoi-dap.md) |
| [`lib/widgets/month_picker_dialog.dart`](../../lib/widgets/month_picker_dialog.dart#L6) | `showMonthPickerDialog()` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/search/search_filter_sheet.dart`](../../lib/widgets/search/search_filter_sheet.dart#L12) | `showSearchFilterSheet()` · 12 | Đã đọc một phần | [04](04-luong-chuc-nang.md) · [06](06-api.md) · [08](08-thuat-toan.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`lib/widgets/settings/display_settings_sheet.dart`](../../lib/widgets/settings/display_settings_sheet.dart#L6) | `textScaleLabel()` · 6 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`lib/widgets/settings/exchange_rates_sheet.dart`](../../lib/widgets/settings/exchange_rates_sheet.dart#L9) | `showExchangeRatesSheet()` · 9 | Đã đọc một phần | [04](04-luong-chuc-nang.md) |

## 8. Kiểm thử Dart (30)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`test/about_privacy_screen_test.dart`](../../test/about_privacy_screen_test.dart#L6) | `main()` · 6 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/account_summary_service_test.dart`](../../test/account_summary_service_test.dart#L10) | `main()` · 10 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/account_transaction_service_test.dart`](../../test/account_transaction_service_test.dart#L12) | `main()` · 12 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`test/account_transactions_screen_test.dart`](../../test/account_transactions_screen_test.dart#L20) | `main()` · 20 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/animation_motion_test.dart`](../../test/animation_motion_test.dart#L12) | `main()` · 12 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/app_theme_contrast_test.dart`](../../test/app_theme_contrast_test.dart#L32) | `main()` · 32 | Đã đọc một phần | [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`test/backup_service_test.dart`](../../test/backup_service_test.dart#L16) | `main()` · 16 | Đã đọc một phần | [09](09-cai-dat-demo.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`test/biometric_auth_service_test.dart`](../../test/biometric_auth_service_test.dart#L43) | `main()` · 43 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/budget_service_test.dart`](../../test/budget_service_test.dart#L12) | `main()` · 12 | Đã đọc một phần | [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`test/category_repository_test.dart`](../../test/category_repository_test.dart#L13) | `main()` · 13 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/category_service_find_test.dart`](../../test/category_service_find_test.dart#L12) | `main()` · 12 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/center_fab_nav_test.dart`](../../test/center_fab_nav_test.dart#L17) | `main()` · 17 | Đã đọc một phần | [01](01-cong-nghe.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`test/chart_analytics_service_test.dart`](../../test/chart_analytics_service_test.dart#L10) | `main()` · 10 | Đã đọc một phần | [12](12-sua-tai-cho.md) |
| [`test/currency_service_test.dart`](../../test/currency_service_test.dart#L8) | `main()` · 8 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/delete_undo_banner_test.dart`](../../test/delete_undo_banner_test.dart#L15) | `main()` · 15 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/display_settings_test.dart`](../../test/display_settings_test.dart#L17) | `main()` · 17 | Đã đọc một phần | [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`test/home_add_expense_flow_test.dart`](../../test/home_add_expense_flow_test.dart#L15) | `main()` · 15 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`test/locale_service_test.dart`](../../test/locale_service_test.dart#L9) | `main()` · 9 | Đã đọc một phần | [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`test/localization_en_test.dart`](../../test/localization_en_test.dart#L20) | `main()` · 20 | Đã đọc một phần | [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`test/number_input_helper_test.dart`](../../test/number_input_helper_test.dart#L4) | `main()` · 4 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/onboarding_and_ux_test.dart`](../../test/onboarding_and_ux_test.dart#L19) | `main()` · 19 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/overflow_accessibility_test.dart`](../../test/overflow_accessibility_test.dart#L16) | `main()` · 16 | Đã đọc một phần | [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`test/performance_benchmark_test.dart`](../../test/performance_benchmark_test.dart#L16) | `main()` · 16 | Đã đọc một phần | [01](01-cong-nghe.md) · [10](10-danh-gia.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) · [13](13-hoc-nhanh.md) |
| [`test/pin_lock_gate_biometric_lifecycle_test.dart`](../../test/pin_lock_gate_biometric_lifecycle_test.dart#L43) | `main()` · 43 | Đã đọc một phần | [10](10-danh-gia.md) · [11](11-hoi-dap.md) |
| [`test/pin_security_service_test.dart`](../../test/pin_security_service_test.dart#L8) | `main()` · 8 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/report_budget_ring_test.dart`](../../test/report_budget_ring_test.dart#L18) | `main()` · 18 | Đã đọc một phần | [10](10-danh-gia.md) |
| [`test/responsive_layout_test.dart`](../../test/responsive_layout_test.dart#L17) | `main()` · 17 | Đã đọc một phần | [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`test/transaction_search_service_test.dart`](../../test/transaction_search_service_test.dart#L5) | `main()` · 5 | Đã đọc một phần | [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`test/transaction_summary_service_test.dart`](../../test/transaction_summary_service_test.dart#L11) | `main()` · 11 | Đã đọc một phần | [10](10-danh-gia.md) · [12](12-sua-tai-cho.md) |
| [`test/widget_test.dart`](../../test/widget_test.dart#L4) | `main()` · 4 | Đã đọc một phần | [10](10-danh-gia.md) |

## 9. Android (17)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`android/.gitignore`](../../android/.gitignore#L1) | `gradle-wrapper.jar` · 1 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/build.gradle.kts`](../../android/app/build.gradle.kts#L18) | `android` · 18 | Đã đọc một phần | [01](01-cong-nghe.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`android/app/src/debug/AndroidManifest.xml`](../../android/app/src/debug/AndroidManifest.xml#L6) | `INTERNET` · 6 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/AndroidManifest.xml`](../../android/app/src/main/AndroidManifest.xml#L2) | `USE_BIOMETRIC` · 2 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt`](../../android/app/src/main/kotlin/com/example/money_checker/MainActivity.kt#L14) | `MainActivity.configureFlutterEngine()` · 14 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [06](06-api.md) · [07](07-bao-mat.md) · [11](11-hoi-dap.md) |
| [`android/app/src/main/res/drawable-v21/launch_background.xml`](../../android/app/src/main/res/drawable-v21/launch_background.xml#L3) | `layer-list` · 3 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/res/drawable/launch_background.xml`](../../android/app/src/main/res/drawable/launch_background.xml#L3) | `layer-list` · 3 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`](../../android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml#L2) | `adaptive-icon` · 2 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/res/values-night/styles.xml`](../../android/app/src/main/res/values-night/styles.xml#L4) | `LaunchTheme` · 4 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/res/values/colors.xml`](../../android/app/src/main/res/values/colors.xml#L3) | `ic_launcher_background` · 3 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/main/res/values/styles.xml`](../../android/app/src/main/res/values/styles.xml#L4) | `LaunchTheme` · 4 | Đã đọc một phần | Chỉ chương 14 |
| [`android/app/src/profile/AndroidManifest.xml`](../../android/app/src/profile/AndroidManifest.xml#L6) | `INTERNET` · 6 | Đã đọc một phần | Chỉ chương 14 |
| [`android/build.gradle.kts`](../../android/build.gradle.kts#L1) | `allprojects` · 1 | Đã đọc một phần | Chỉ chương 14 |
| [`android/gradle.properties`](../../android/gradle.properties#L2) | `android.useAndroidX` · 2 | Đã đọc một phần | Chỉ chương 14 |
| [`android/gradle/wrapper/gradle-wrapper.properties`](../../android/gradle/wrapper/gradle-wrapper.properties#L5) | `distributionUrl` · 5 | Đã đọc một phần | [01](01-cong-nghe.md) |
| [`android/key.properties.example`](../../android/key.properties.example#L1) | `android/key.properties` · 1 | Đã đọc hướng dẫn, chưa đọc giá trị | Chỉ chương 14 |
| [`android/settings.gradle.kts`](../../android/settings.gradle.kts#L20) | `plugins` · 20 | Đã đọc một phần | [01](01-cong-nghe.md) · [09](09-cai-dat-demo.md) |

## 10. iOS (20)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`ios/.gitignore`](../../ios/.gitignore#L28) | `GeneratedPluginRegistrant` · 28 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Flutter/AppFrameworkInfo.plist`](../../ios/Flutter/AppFrameworkInfo.plist#L23) | `MinimumOSVersion` · 23 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Flutter/Debug.xcconfig`](../../ios/Flutter/Debug.xcconfig#L1) | `include` · 1 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Flutter/Release.xcconfig`](../../ios/Flutter/Release.xcconfig#L1) | `include` · 1 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcodeproj/project.pbxproj`](../../ios/Runner.xcodeproj/project.pbxproj#L349) | `IPHONEOS_DEPLOYMENT_TARGET` · 349 | Đã đọc một phần | [01](01-cong-nghe.md) · [09](09-cai-dat-demo.md) |
| [`ios/Runner.xcodeproj/project.xcworkspace/contents.xcworkspacedata`](../../ios/Runner.xcodeproj/project.xcworkspace/contents.xcworkspacedata#L4) | `FileRef` · 4 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist`](../../ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist#L5) | `IDEDidComputeMac32BitWarning` · 5 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings`](../../ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings#L5) | `PreviewsEnabled` · 5 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme`](../../ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme#L2) | `Scheme` · 2 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcworkspace/contents.xcworkspacedata`](../../ios/Runner.xcworkspace/contents.xcworkspacedata#L4) | `FileRef` · 4 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist`](../../ios/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist#L5) | `IDEDidComputeMac32BitWarning` · 5 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings`](../../ios/Runner.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings#L5) | `PreviewsEnabled` · 5 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner/AppDelegate.swift`](../../ios/Runner/AppDelegate.swift#L6) | `AppDelegate.application()` · 6 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json`](../../ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json#L2) | `images` · 2 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json`](../../ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json#L2) | `images` · 2 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner/Base.lproj/LaunchScreen.storyboard`](../../ios/Runner/Base.lproj/LaunchScreen.storyboard#L11) | `viewController` · 11 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner/Base.lproj/Main.storyboard`](../../ios/Runner/Base.lproj/Main.storyboard#L11) | `viewController` · 11 | Đã đọc một phần | Chỉ chương 14 |
| [`ios/Runner/Info.plist`](../../ios/Runner/Info.plist#L48) | `NSFaceIDUsageDescription` · 48 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`ios/Runner/Runner-Bridging-Header.h`](../../ios/Runner/Runner-Bridging-Header.h#L1) | `import` · 1 | Đã đọc một phần | [02](02-cau-truc.md) |
| [`ios/RunnerTests/RunnerTests.swift`](../../ios/RunnerTests/RunnerTests.swift#L7) | `RunnerTests.testExample()` · 7 | Đã đọc một phần | [10](10-danh-gia.md) |

## 11. Web (2)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`web/index.html`](../../web/index.html#L36) | `script` · 36 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [07](07-bao-mat.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) |
| [`web/manifest.json`](../../web/manifest.json#L4) | `start_url` · 4 | Đã đọc một phần | [01](01-cong-nghe.md) |

## 12. Cấu hình gốc (6)

| Tệp | Điểm mở và dòng | Tình trạng | Chương có dẫn chứng |
|---|---|---|---|
| [`.gitignore`](../../.gitignore#L29) | `.dart_tool/` · 29 | Đã đọc một phần | [01](01-cong-nghe.md) · [11](11-hoi-dap.md) |
| [`.metadata`](../../.metadata#L7) | `revision` · 7 | Đã đọc một phần | Chỉ chương 14 |
| [`analysis_options.yaml`](../../analysis_options.yaml#L16) | `include` · 16 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) |
| [`l10n.yaml`](../../l10n.yaml#L2) | `template-arb-file` · 2 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [12](12-sua-tai-cho.md) |
| [`pubspec.lock`](../../pubspec.lock#L925) | `sdks` · 925 | Đã đọc một phần | [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
| [`pubspec.yaml`](../../pubspec.yaml#L21) | `dependencies` · 21 | Đã đọc một phần | [00](00-tong-quan.md) · [01](01-cong-nghe.md) · [02](02-cau-truc.md) · [04](04-luong-chuc-nang.md) · [09](09-cai-dat-demo.md) · [11](11-hoi-dap.md) · [13](13-hoc-nhanh.md) |
