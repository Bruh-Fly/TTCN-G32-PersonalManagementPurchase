# Tám bài toán có thể tính tay khi bảo vệ

Mỗi mục gồm **[ĐÃ XÁC MINH]** cho quy tắc trong code và **[SUY LUẬN]** cho bộ dữ liệu giả cùng kết quả tính tay. Các số tiền dưới đây dùng để luyện giải thích.

## 1. Sửa khoản chi đã ghi ở nhầm ví

**[ĐÃ XÁC MINH]** _balanceChanges áp tác động cũ với hệ số −1 rồi áp tác động mới với hệ số +1. Một khoản chi có tác động âm lên ví. Map kết quả giữ chênh lệch cho từng ID. Chênh 0 bị bỏ. _persist lưu ví trước rồi lưu giao dịch. [lib/services/account_transaction_service.dart · _balanceChanges(), _addEffect() · 165–201](../../lib/services/account_transaction_service.dart#L165-L201) · [lib/services/account_transaction_service.dart · _persist() · 211–239](../../lib/services/account_transaction_service.dart#L211-L239)

**[SUY LUẬN]** Trước khi sửa, ví A đang còn 900.000 đồng sau khi bị trừ nhầm 100.000. Ví B còn 500.000. Người dùng sửa thành chi 80.000 từ B.

1. Đảo chi cũ nên A tăng lại 100.000, thành 1.000.000.
2. Áp chi mới nên B giảm 80.000, thành 420.000.
3. Tổng hai ví từ 1.400.000 lên 1.420.000. Chênh 20.000 đúng bằng mức giảm của khoản chi.
4. Nếu chỉ trừ tiếp 80.000 từ B, ví A sẽ còn sai. Dòng cần chỉ khi giải thích là hai lần gọi _addEffect ở dòng 167–168.

## 2. Chuyển hai đồng tiền

**[ĐÃ XÁC MINH]** Tỷ giá tham chiếu đo một đơn vị tiền bằng bao nhiêu USD. exchangeRate chia tỷ giá đồng nguồn cho tỷ giá đồng đích, convert nhân tiền rồi làm tròn theo đồng đích. `transfer` làm tròn số nguồn trước bước quy đổi, lưu cả hai số và kiểm tra số dư dự kiến trước khi ghi. [lib/utils/currency_data.dart · _rates, defaultDecimalDigits() · 18–43](../../lib/utils/currency_data.dart#L18-L43) · [lib/services/currency_service.dart · exchangeRate(), round(), convert() · 95–145](../../lib/services/currency_service.dart#L95-L145) · [lib/services/account_transaction_service.dart · transfer() · 55–102](../../lib/services/account_transaction_service.dart#L55-L102) · [lib/services/transaction_summary_service.dart · summarizeMonth() · 78–93](../../lib/services/transaction_summary_service.dart#L78-L93)

**[SUY LUẬN]** Với tỷ giá mặc định, 1 EUR = 1,08 USD. Ví EUR có 20, ví USD có 3. Chuyển 10 EUR.

1. Số nguồn sau làm tròn là 10 EUR.
2. Tỷ giá EUR → USD bằng 1,08 / 1. Ví đích nhận 10,80 USD.
3. Sau chuyển, ví nguồn còn 10 EUR, ví đích 13,80 USD. Sổ giữ amount = 10 và transferToAmount = 10,8.
4. Nếu ban đầu nguồn chỉ có 9 EUR, nhánh kiểm tra số dư dừng trước _persist. Khi tổng thu/chi trên Trang chủ, bản chuyển bị bỏ qua ở bước cộng. [lib/services/transaction_summary_service.dart · summarizeMonth() · 78–99](../../lib/services/transaction_summary_service.dart#L78-L99)

## 3. Nhóm theo ngày và tính tổng tháng

**[ĐÃ XÁC MINH]** summarizeMonth lọc tháng/năm, đưa mục vào danh sách rồi bỏ khoản chuyển và số tiền ban đầu khi cộng tổng. groupByDay tạo khóa từ năm/tháng/ngày, sắp ngày mới trước, trong ngày sắp thời điểm giảm dần và cộng theo đồng hiển thị. [lib/services/transaction_summary_service.dart · isInitialBalance(), summarizeMonth() · 47–101](../../lib/services/transaction_summary_service.dart#L47-L101) · [lib/services/transaction_summary_service.dart · groupByDay() · 177–223](../../lib/services/transaction_summary_service.dart#L177-L223) · [lib/widgets/home/daily_section_header.dart · DailySectionHeader.build() · 76–102](../../lib/widgets/home/daily_section_header.dart#L76-L102)

**[SUY LUẬN]** Ngày 4 có thu 300.000 lúc 8 giờ và chi 40.000 lúc 18 giờ. Ngày 5 chỉ chuyển 100.000. Chọn tháng chứa cả hai ngày sẽ có ba dòng thuộc hai nhóm. Nhóm ngày 5 đứng trước với tổng thu và chi bằng 0 trong dữ liệu. Tiêu đề chỉ vẽ khoản dương, nên đừng chờ thấy hai nhãn số 0. Nhóm ngày 4 hiện khoản chi trước khoản thu. Tổng tháng là thu 300.000 và chi 40.000. Đếm số dòng rồi cộng mọi amount sẽ cho kết quả sai.

## 4. Hạn mức hiệu lực và ngưỡng cảnh báo

**[ĐÃ XÁC MINH]** Với cùng tháng, summarizeMonthly lấy số lớn hơn giữa hạn mức tháng dương (nếu thiếu hoặc không dương thì tính 0) và tổng hạn mức danh mục dương. Lưu hạn mức danh mục có thể tự nâng bản ghi tháng. removeBudget chỉ xóa bản ghi tìm được. Với hạn mức dương, getBudgetStatus xét mốc 100% trước mốc 80%. [lib/services/budget_service.dart · summarizeMonthly() · 97–119](../../lib/services/budget_service.dart#L97-L119) · [lib/services/budget_service.dart · setBudget(), removeBudget() · 137–197](../../lib/services/budget_service.dart#L137-L197) · [lib/models/budget.dart · getBudgetStatus() · 35–43](../../lib/models/budget.dart#L35-L43)

**[SUY LUẬN]** Hạn mức tháng ban đầu 1.000.000. Đặt ăn uống 700.000 và đi lại 500.000. Tổng danh mục là 1.200.000 nên hạn mức tháng tăng lên 1.200.000. Chi 960.000 đạt 80%, chi 1.200.000 đạt trạng thái chạm/vượt trần. Xóa hạn mức đi lại làm tổng danh mục còn 700.000. Nếu bản ghi tháng vẫn là 1.200.000 thì mức hiệu lực vẫn bằng 1.200.000. Muốn giải thích kết quả cuối phải đọc cả hàm ghi và hàm tổng hợp.

## 5. Chuyển danh sách giao dịch thành biểu đồ

**[ĐÃ XÁC MINH]** filter chọn ngày và loại thu/chi, bỏ bản chuyển. groupByCategory quy đổi tiền trước khi cộng và sắp giảm dần. legendEntries giữ nguyên nếu có tối đa 5 nhóm. Khi vượt 5, giữ 4 nhóm đầu rồi cộng phần còn lại thành “khác”. Kỳ tuần bắt đầu thứ hai. `periods` lùi đến kỳ đầu hoặc đủ 60 mục. Chế độ khoảng tự chọn trả danh sách kỳ rỗng. Phần danh sách chi tiết vẫn dùng toàn bộ nhóm đã sắp xếp. [lib/services/chart_analytics_service.dart · maxLegend, maxPeriods, startOf() · 14–34](../../lib/services/chart_analytics_service.dart#L14-L34) · [lib/services/chart_analytics_service.dart · periods() · 62–82](../../lib/services/chart_analytics_service.dart#L62-L82) · [lib/services/chart_analytics_service.dart · filter(), groupByCategory(), legendEntries() · 110–155](../../lib/services/chart_analytics_service.dart#L110-L155) · [lib/widgets/chart/chart_content.dart · ChartContent.build() · 27–56](../../lib/widgets/chart/chart_content.dart#L27-L56) · [lib/widgets/chart/chart_content.dart · ChartContent.build(), chú giải và danh sách · 81–127](../../lib/widgets/chart/chart_content.dart#L81-L127)

**[SUY LUẬN]** Sáu danh mục đã quy về cùng đơn vị có tổng lần lượt 40, 30, 12, 8, 6, 4. Tổng là 100. Bốn mục đầu lần lượt chiếm 40%, 30%, 12%, 8%. Mục “khác” bằng 6 + 4 = 10%. Với đúng 5 danh mục, mục cuối vẫn có tên riêng.

## 6. Gộp bản sao mà vẫn giữ các giao dịch giống nhau

**[ĐÃ XÁC MINH]** Ví dùng tập ID, danh mục so cả ID và cặp loại–tên chuẩn hóa, ngân sách dùng bộ danh mục–tháng–năm. Với giao dịch, expenseSignature ghép các trường gồm thời điểm UTC, số tiền, loại, tiêu đề, tên và ID danh mục, ID hai ví, tiền nhận, mã tiền và ghi chú. Hai trường tên ví không nằm trong chuỗi. Đây là phép ghép nội dung, không phải bằng chứng xác thực tệp. _applyMerge đếm số lần mỗi chuỗi xuất hiện trong sổ và số lần đã gặp trong bản sao. [lib/services/backup_codec.dart · expenseSignature() · 143–157](../../lib/services/backup_codec.dart#L143-L157) · [lib/services/backup_service.dart · _applyMerge() · 221–299](../../lib/services/backup_service.dart#L221-L299)

**[SUY LUẬN]** Sổ có một giao dịch mang dấu A. Bản sao gồm A, A, B.

1. A lần thứ nhất có thứ tự 1, bằng số A trong sổ nên bỏ.
2. A lần thứ hai có thứ tự 2, lớn hơn 1 nên thêm.
3. B lần thứ nhất lớn hơn số B ban đầu là 0 nên thêm. Sổ thành A, A, B.
4. Nhập lại cùng tệp sẽ bỏ ba dòng trên. Cách này bảo toàn số lần xuất hiện. Khi ghi chú hoặc trường khác của dấu nhận dạng thay đổi, kết quả đối chiếu cũng có thể thay đổi.

## 7. Chuẩn hóa chuỗi tiền trên bàn phím

**[ĐÃ XÁC MINH]** `parseEditableAmount` được dùng khi nhập số dư ví hoặc cận lọc. Màn giao dịch dùng `applyKeypadInput` khi gõ và `double.tryParse` khi lưu. Hàm `parseEditableAmount` bỏ khoảng trắng ở hai đầu và dấu cách thông thường bên trong, tách dấu âm, xét số lần xuất hiện dấu chấm và phẩy. Nếu có cả hai, dấu xuất hiện sau làm dấu thập phân. Với một dấu và ba chữ số sau dấu, chuỗi phần nguyên không rỗng và khác đúng chuỗi “0” được hiểu là nhóm nghìn. Giá trị không hữu hạn trả null. applyKeypadInput xử lý phím theo số chữ số thập phân tối đa. [lib/utils/number_input_helper.dart · parseEditableAmount() · 27–72](../../lib/utils/number_input_helper.dart#L27-L72) · [lib/utils/number_input_helper.dart · applyKeypadInput() · 75–115](../../lib/utils/number_input_helper.dart#L75-L115) · [lib/screens/add_account_screen.dart · _save() · 117–123](../../lib/screens/add_account_screen.dart#L117-L123) · [lib/widgets/search/search_filter_sheet.dart · showSearchFilterSheet() · 191–206](../../lib/widgets/search/search_filter_sheet.dart#L191-L206) · [lib/screens/add_expense_screen.dart · _onKeypadPressed(), _save() · 179–202](../../lib/screens/add_expense_screen.dart#L179-L202)

**[SUY LUẬN]** “1.250,50” thành 1250.5. “1.250” thành 1250 theo quy ước ở trên, còn “0.125” thành 0.125. Với maxDecimals = 2 và chuỗi “1.2”, nhấn “000” chỉ thêm một số 0 để thành “1.20”. Cần phân biệt chuỗi người dùng còn đang nhập với số đã lưu.

## 8. Tính tài sản ròng

**[ĐÃ XÁC MINH]** summarize nhóm ví theo loại trước khi xét includeInTotal. Với ví nợ, dùng độ lớn của số dư. Tất cả quy đổi về đồng chính rồi tính tài sản ròng bằng tài sản trừ nợ. groupTotal cộng số dư các ví được truyền vào nên có mục đích khác với con số tài sản ròng. [lib/services/account_summary_service.dart · AccountPortfolioSummary.netWorth, AccountSummaryService.summarize(), groupTotal() · 19–69](../../lib/services/account_summary_service.dart#L19-L69) · [lib/screens/account_screen.dart · AccountScreen.build() · 19–43](../../lib/screens/account_screen.dart#L19-L43)

**[SUY LUẬN]** Ba ví cùng VND gồm tiền mặt 2 triệu, thẻ nợ −500.000 và ví tiết kiệm 3 triệu bị loại khỏi tổng. Giao diện vẫn có thể liệt kê cả ba theo nhóm. Tài sản dùng để tính là 2 triệu, nợ là 500.000 và tài sản ròng là 1,5 triệu.

**[NHÓM CẦN BỔ SUNG]** Nhóm có thể đối chiếu các phép tính trên với ảnh chụp từ thiết bị demo. Đây là kết quả suy ra từ mã nguồn, chưa phải biên bản chạy thử.
