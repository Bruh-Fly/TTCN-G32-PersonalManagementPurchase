# 15 yêu cầu sửa nhỏ để tập bảo vệ

**[ĐÃ XÁC MINH]** Các liên kết dưới đây trỏ tới vị trí triển khai hiện tại. **[SUY LUẬN]** Yêu cầu, cách sửa và phép thử là bài tập giả định. Đây chỉ là hướng dẫn. Chưa sửa code, đổi cấu hình hoặc chạy kiểm thử.

## 1. Dời cảnh báo ngân sách từ 80% lên 90%

**Vị trí hiện tại.** [lib/models/budget.dart · getBudgetStatus() · 35–43](../../lib/models/budget.dart#L35-L43) · [test/budget_service_test.dart · main(), test ngưỡng · 17–22](../../test/budget_service_test.dart#L17-L22) · [README.md · Biểu đồ và ngân sách · 10](../../README.md#L10) · [lib/services/budget_service.dart · BudgetSummary.status · 13–16](../../lib/services/budget_service.dart#L13-L16)

**Cách làm.** Đổi kBudgetWarningRatio sang 0.9. Rà các câu chữ và test mô tả ngưỡng. Giữ điều kiện chạm trần ở 1.0.

**Cách kiểm tra.** Với hạn mức 1.000, thử chi 899, 900, 1.000, mong đợi normal, warning, exceeded.

## 2. Đổi nhãn Trang chủ thành Sổ giao dịch

**Vị trí hiện tại.** [lib/l10n/app_vi.arb · navHome · 4](../../lib/l10n/app_vi.arb#L4) · [lib/screens/main_shell.dart · build() · 80–85](../../lib/screens/main_shell.dart#L80-L85) · [l10n.yaml · cấu hình sinh bản dịch · 1–3](../../l10n.yaml#L1-L3) · [lib/l10n/app_en.arb · navHome · 4](../../lib/l10n/app_en.arb#L4) · [lib/screens/main_shell.dart · _tabs · 37–42](../../lib/screens/main_shell.dart#L37-L42) · [README.md · Cài đặt, gen-l10n · 61–64](../../README.md#L61-L64) · [test/locale_service_test.dart · main(), testWidgets() · 38–64](../../test/locale_service_test.dart#L38-L64)

**Cách làm.** Sửa giá trị khóa navHome trong ARB tiếng Việt. Nếu đề chỉ đổi nhãn Việt, giữ bản Anh. Sinh lại lớp bản dịch theo quy trình của dự án khi thực sự được phép. Cập nhật kỳ vọng “Trang chủ” ở ca kiểm tra bản dịch.

**Cách kiểm tra.** Chọn tiếng Việt để thấy nhãn mới. Chọn tiếng Anh để kiểm tra nhãn bản Anh. Tab vẫn mở HomeScreen.

## 3. Chỉ cho phép nhập tối đa tám chữ số phần nguyên ở màn giao dịch

**Vị trí hiện tại.** [lib/screens/add_expense_screen.dart · gọi applyKeypadInput() · 180–191](../../lib/screens/add_expense_screen.dart#L180-L191) · [lib/utils/number_input_helper.dart · applyKeypadInput() · 75–114](../../lib/utils/number_input_helper.dart#L75-L114) · [lib/widgets/expense/expense_keypad.dart · ExpenseKeypad.build() · 54–59](../../lib/widgets/expense/expense_keypad.dart#L54-L59)

**Cách làm.** Truyền `maxIntegerDigits: 8` tại lời gọi applyKeypadInput của màn giao dịch. Kiểm tra cả nhánh một số và phím 000.

**Cách kiểm tra.** Nhập 8 chữ số rồi bấm số thứ 9. Từ 6 chữ số bấm 000 cũng không được vượt giới hạn. Kiểm tra phần lẻ USD riêng.

## 4. Cho xem tối đa bảy dòng chú giải biểu đồ

**Vị trí hiện tại.** [lib/services/chart_analytics_service.dart · maxLegend · 14–15](../../lib/services/chart_analytics_service.dart#L14-L15) · [lib/services/chart_analytics_service.dart · legendEntries() · 148–155](../../lib/services/chart_analytics_service.dart#L148-L155) · [test/chart_analytics_service_test.dart · main(), test nhóm danh mục · 64–96](../../test/chart_analytics_service_test.dart#L64-L96) · [lib/widgets/chart/chart_content.dart · ChartContent.build() · 27–56](../../lib/widgets/chart/chart_content.dart#L27-L56) · [lib/widgets/chart/chart_content.dart · build(), chú giải và danh sách · 81–127](../../lib/widgets/chart/chart_content.dart#L81-L127)

**Cách làm.** Đổi maxLegend thành 7. Hàm hiện dùng maxLegend − 1 nhóm chính khi vượt. Giữ dòng gộp phần còn lại. `legend` cũng cấp dữ liệu cho các lát biểu đồ. Ca test hiện có sáu nhóm và mong có “Khác”. Đổi kỳ vọng cho sáu nhóm và bổ sung bộ tám nhóm để kiểm tra gộp.

**Cách kiểm tra.** Bảy nhóm hiện đủ bảy. Tám nhóm hiện sáu nhóm lớn và một mục khác bằng tổng hai nhóm còn lại.

## 5. Chỉ hiển thị tối đa 24 kỳ trong bộ chọn biểu đồ

**Vị trí hiện tại.** [lib/services/chart_analytics_service.dart · maxPeriods · 15](../../lib/services/chart_analytics_service.dart#L15) · [lib/services/chart_analytics_service.dart · periods() · 62–82](../../lib/services/chart_analytics_service.dart#L62-L82) · [lib/screens/chart_screen.dart · build(), _buildPeriodTabs() · 172–194](../../lib/screens/chart_screen.dart#L172-L194)

**Cách làm.** Đổi maxPeriods thành 24 và dùng tiếp điều kiện dừng của periods. Kiểm tra giới hạn theo từng chế độ tuần, tháng, năm.

**Cách kiểm tra.** Có lịch sử trên 24 kỳ thì thấy tối đa 24 kỳ mới nhất. Chế độ khoảng tùy chọn vẫn trả danh sách kỳ trống.

## 6. Kéo dài thông báo sau khi lưu khoản thu/chi lên ba giây

**Vị trí hiện tại.** [lib/screens/add_expense_screen.dart · _save() · 248–272](../../lib/screens/add_expense_screen.dart#L248-L272) · [lib/screens/account_transactions_screen.dart · _openAddExpense(), _openEditExpense() · 87–109](../../lib/screens/account_transactions_screen.dart#L87-L109) · [lib/app_routes.dart · onGenerateRoute() · 107–116](../../lib/app_routes.dart#L107-L116)

**Cách làm.** Trong hai nhánh báo thành công và chi âm của _save, đổi thời lượng thành 3 giây nếu đề yêu cầu cả hai. Không đổi bộ hẹn giờ khóa PIN.

**Cách kiểm tra.** Mở bằng nút + ở thanh chính để có thông báo. Lưu một khoản thu hợp lệ và một khoản chi khiến ví âm. Kiểm tra nội dung như cũ, thời gian hiện mới. Đối chứng ở lịch sử ví, nơi `showSuccessSnackBar` là false.

## 7. Giới hạn tên danh mục ở 40 ký tự hiển thị

**Vị trí hiện tại.** [lib/screens/add_category_screen.dart · _save() · 50–85](../../lib/screens/add_category_screen.dart#L50-L85) · [lib/screens/add_category_screen.dart · build(), trường tên · 146–162](../../lib/screens/add_category_screen.dart#L146-L162) · [lib/repositories/category_repository.dart · save() · 83–99](../../lib/repositories/category_repository.dart#L83-L99)

**Cách làm.** Đặt giới hạn trên trường nhập tên và kiểm tra lại trong `CategoryRepository.save()` để đường gọi trực tiếp cũng có quy tắc. Chọn cùng cách đếm ký tự người dùng nhìn thấy ở hai nơi.

**Cách kiểm tra.** Tên 40 ký tự được lưu, 41 bị chặn. Thử tên tiếng Việt có dấu, tên trống và tên trùng.

## 8. Sửa bộ lọc ngày để bao gồm phần lẻ giây cuối ngày

**Vị trí hiện tại.** [lib/services/transaction_search_service.dart · TransactionSearchService.filter() · 52–66](../../lib/services/transaction_search_service.dart#L52-L66) · [test/transaction_search_service_test.dart · main(), test lọc hiện có, chưa thử phần lẻ giây · 36–58](../../test/transaction_search_service_test.dart#L36-L58)

**Cách làm.** Thay cận cuối 23:59:59 bằng đầu ngày kế tiếp và kiểm tra ngày bản ghi nhỏ hơn mốc đó. Dựng ngày theo năm/tháng/ngày của người dùng.

**Cách kiểm tra.** Chọn đúng một ngày. Dòng 23:59:59.500 còn trong kết quả, dòng 00:00:00 ngày sau bị loại.

## 9. Bổ sung tìm theo tên ví trong ô từ khóa

**Vị trí hiện tại.** [lib/services/transaction_search_service.dart · TransactionSearchService.filter() · 41–51](../../lib/services/transaction_search_service.dart#L41-L51) · [lib/services/transaction_search_service.dart · filter() · 69–77](../../lib/services/transaction_search_service.dart#L69-L77) · [lib/widgets/search/search_filter_sheet.dart · showSearchFilterSheet() · 17–30](../../lib/widgets/search/search_filter_sheet.dart#L17-L30) · [test/transaction_search_service_test.dart · main(), lọc theo tên ví · 24–61](../../test/transaction_search_service_test.dart#L24-L61)

**Cách làm.** Bổ sung accountName và transferToAccountName vào danh sách chuỗi đem so với query. Giữ bộ lọc riêng theo ví cho so khớp chính xác. Nếu yêu cầu gồm cả danh sách chọn ví nhận, bổ sung tên đích vào tập tên trong `showSearchFilterSheet`.

**Cách kiểm tra.** Tìm một phần tên ví nguồn và ví đích, kiểm tra kết quả mới nhất trước. Giao dịch không có ví vẫn tìm được theo ghi chú.

## 10. Báo lỗi khi tiền tối thiểu lớn hơn tối đa

**Vị trí hiện tại.** [lib/widgets/search/search_filter_sheet.dart · showSearchFilterSheet(), nút áp dụng · 191–206](../../lib/widgets/search/search_filter_sheet.dart#L191-L206) · [lib/services/transaction_search_service.dart · SearchFilterCriteria · 5–22](../../lib/services/transaction_search_service.dart#L5-L22) · [lib/services/transaction_search_service.dart · filter() · 73–77](../../lib/services/transaction_search_service.dart#L73-L77) · [lib/l10n/app_vi.arb · minAmount, maxAmount · 238–239](../../lib/l10n/app_vi.arb#L238-L239) · [lib/l10n/app_en.arb · minAmount, maxAmount · 238–239](../../lib/l10n/app_en.arb#L238-L239) · [lib/utils/number_input_helper.dart · parseEditableAmount() · 27–72](../../lib/utils/number_input_helper.dart#L27-L72)

**Cách làm.** Tại nút Áp dụng, phân tích hai ô một lần. Nếu hai số đều tồn tại và min lớn hơn max, giữ hộp lọc và hiện thông báo. Chỉ trả SearchFilterCriteria khi hợp lệ. Thêm khóa bản dịch cần thiết.

**Cách kiểm tra.** Thử min 100/max 20, sau đó hai cận bằng nhau, rồi để trống một cận.

## 11. Thu hẹp nội dung bốn tab trên tablet xuống 760 đơn vị

**Vị trí hiện tại.** [lib/screens/main_shell.dart · _MainShellState.build() · 65–76](../../lib/screens/main_shell.dart#L65-L76) · [lib/widgets/common/responsive_center.dart · ResponsiveCenter.build() · 5–18](../../lib/widgets/common/responsive_center.dart#L5-L18) · [test/responsive_layout_test.dart · main(), testWidgets · 77–89](../../test/responsive_layout_test.dart#L77-L89)

**Cách làm.** Đổi maxWidth mà MainShell truyền cho ResponsiveCenter từ 840 thành 760. Giữ tham số mặc định của widget dùng chung để không tác động màn khác.

**Cách kiểm tra.** Tablet rộng hiển thị vùng nội dung tối đa 760 và canh giữa. Điện thoại 320 không xuất hiện cuộn ngang mới.

## 12. Đổi định dạng ngày ở cột Excel thành năm-tháng-ngày

**Vị trí hiện tại.** [lib/services/excel_service.dart · ExcelService._dateFormat, buildXlsxBytes() · 148–160](../../lib/services/excel_service.dart#L148-L160) · [test/performance_benchmark_test.dart · main(), G-04 · 114–136](../../test/performance_benchmark_test.dart#L114-L136)

**Cách làm.** Đổi mẫu DateFormat của ExcelService sang yyyy-MM-dd. Giới hạn thay đổi ở trình xuất để trình bày trên màn hình vẫn theo cài đặt hiện tại. G-04 mới xét địa chỉ ô và ký tự đặc biệt. Bổ sung kiểm tra nội dung ngày của ô A2.

**Cách kiểm tra.** Xuất giao dịch ngày 5/3/2026, đọc ô tương ứng và kiểm tra chuỗi 2026-03-05.

## 13. Tăng mức chữ tối đa lên 2,2

**Vị trí hiện tại.** [lib/services/display_settings_service.dart · effectiveTextScale() · 50–74](../../lib/services/display_settings_service.dart#L50-L74) · [lib/main.dart · MyApp.build() · 54–63](../../lib/main.dart#L54-L63) · [test/overflow_accessibility_test.dart · main(), testWidgets · 102–148](../../test/overflow_accessibility_test.dart#L102-L148) · [test/display_settings_test.dart · main(), giới hạn hệ số · 54–62](../../test/display_settings_test.dart#L54-L62)

**Cách làm.** Đổi maxEffectiveTextScale, giữ phép nhân giữa mức hệ thống và mức trong ứng dụng. Trong `display_settings_test.dart`, đổi mong đợi cho 1,8 × 1,3 từ 2,0 sang 2,2. Rà soát màn hình hẹp.

**Cách kiểm tra.** Khi tích hệ số vượt 2,2, kết quả đúng 2,2. Mức hệ thống bình thường vẫn hiển thị như trước.

## 14. Đổi màu chính của giao diện sáng

**Vị trí hiện tại.** [lib/theme/app_theme.dart · AppTheme.light(), dark() · 13–50](../../lib/theme/app_theme.dart#L13-L50) · [test/app_theme_contrast_test.dart · main(), verifyTheme() · 33–100](../../test/app_theme_contrast_test.dart#L33-L100) · [lib/theme/app_colors.dart · AppColors.light, dark · 33–60](../../lib/theme/app_colors.dart#L33-L60)

**Cách làm.** Chỉnh giá trị primary của ColorScheme.light, rà onPrimary và các màu riêng ở AppColors nếu phần tử cụ thể dùng màu thương hiệu trực tiếp. Giữ phạm vi đúng theo đề bài.

**Cách kiểm tra.** Mở cả hai theme. Kiểm tra nút dùng màu chính, văn bản trên nền đó và độ tương phản. Theme tối giữ các giá trị riêng.

## 15. Loại khoản đầu kỳ khỏi tổng thu tháng của Báo cáo

**Vị trí hiện tại.** [lib/services/transaction_summary_service.dart · isInitialBalance(), summarizeMonth() · 47–93](../../lib/services/transaction_summary_service.dart#L47-L93) · [lib/services/transaction_summary_service.dart · totalIncome() · 104–116](../../lib/services/transaction_summary_service.dart#L104-L116) · [lib/services/budget_service.dart · totalIncome() · 34–38](../../lib/services/budget_service.dart#L34-L38) · [lib/screens/report_screen.dart · build() · 74–84](../../lib/screens/report_screen.dart#L74-L84) · [test/transaction_summary_service_test.dart · main(), tổng theo tháng · 65–88](../../test/transaction_summary_service_test.dart#L65-L88) · [lib/screens/add_account_screen.dart · _save() · 138–167](../../lib/screens/add_account_screen.dart#L138-L167)

**Cách làm.** Khi đề bài yêu cầu loại khoản đầu kỳ khỏi thu tháng của Báo cáo, dùng lại isInitialBalance trong điều kiện totalIncome. Rà tổng chi và biểu đồ theo phạm vi nghiệp vụ mà giảng viên giao.

**Cách kiểm tra.** Trong ca kiểm thử, tạo hai Expense cùng tháng và cùng đồng tiền, đều là thu. Dòng đầu 500.000 có `transactionType` bằng `initial_balance`, dòng sau là thu thường 100.000. Chỉ tạo ví có số dư 500.000 sẽ không tạo dòng thử này. Thu tháng của Trang chủ và Báo cáo phải cùng bằng 100.000.
