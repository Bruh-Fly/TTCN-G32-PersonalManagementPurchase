# Sổ thu chi (`money_checker`)

Ứng dụng Flutter quản lý thu chi, ví/tài khoản, ngân sách và thống kê cá nhân hoạt động hoàn toàn ngoại tuyến (offline-first). Phiên bản hiện tại: `1.0.0+1`.

## Tính năng chính

- **Ghi chép thu / chi / chuyển khoản** với bàn phím số tích hợp, kiểm tra hợp lệ tại chỗ (inline validation), hỗ trợ đa tiền tệ và tỷ giá quy đổi tham khảo tùy chỉnh.
- **Nhóm giao dịch theo ngày** kèm tổng thu/chi mỗi ngày, vuốt xóa có **Hoàn tác (Undo)** bảo toàn số dư ví, bộ chọn tháng thống nhất `◀ Tháng / Năm ▶`.
- **Quản lý nhiều ví / tài khoản** và chuyển tiền liên ví (tự động quy đổi khi khác loại tiền).
- **Biểu đồ & Ngân sách tháng / danh mục** (`fl_chart`), cảnh báo khi đạt ngưỡng 80% hoặc vượt hạn mức.
- **Tìm kiếm & Lọc giao dịch**, hỗ trợ **Xuất báo cáo Excel (`.xlsx`)** chạy trên background isolate (`compute`).
- **Sao lưu & Khôi phục JSON** có `schemaVersion`, hỗ trợ chế độ Gộp (bỏ trùng) hoặc Thay thế (tự động tạo bản sao lưu dự phòng trước khi ghi).
- **Giao diện & Bản địa hóa**: Material 3 hỗ trợ Sáng / Tối / Theo hệ thống đạt tương phản WCAG AA, chuyển ngôn ngữ Tiếng Việt / English (`vi` / `en`), bố cục responsive cho điện thoại, xoay ngang và tablet.
- **Bảo mật**: Khóa PIN 4 số băm SHA-256 kèm salt `Random.secure()` + giới hạn 5 lần thử (exponential backoff), mở khóa sinh trắc học (`local_auth`), chế độ riêng tư che màn đa nhiệm và `FLAG_SECURE` trên Android.

## Công nghệ sử dụng

- **Framework & Ngôn ngữ**: Flutter (`3.38.x`, stable), Dart (`^3.10.7`)
- **Lưu trữ cục bộ**: `hive` (`^2.2.3`), `hive_flutter` (`^1.1.0`), `hive_generator` + `build_runner`
- **Quản lý trạng thái & Điều hướng**: `ChangeNotifier` / `ValueNotifier` + `ListenableBuilder`, Named Routes (`onGenerateRoute`) và `NavigationBar` + `IndexedStack` (Flutter SDK)
- **Giao diện & Chuyển động**: Material 3, `fl_chart` (`^0.66.0`), `animations` (`^2.2.0`)
- **Bản địa hóa**: `flutter_localizations` (Flutter SDK), `intl` (`^0.20.2`), tệp ARB (`l10n.yaml`)
- **Bảo mật & Tệp**: `local_auth` (`^3.0.2`), `crypto` (`^3.0.6`), `file_picker` (`^11.0.3`), `share_plus` (`^10.1.4`), `archive` (`^3.6.1`)

## Cấu trúc thư mục

```text
.
├── lib/
│   ├── main.dart            # Điểm khởi chạy ứng dụng (Hive, Theme, Locale, PinLockGate, OnboardingGate)
│   ├── app_routes.dart      # Định tuyến Named Routes và class arguments có kiểu
│   ├── controllers/         # State giao diện (HomeController, ChartController)
│   ├── data/                # Dữ liệu mặc định (danh mục, màu sắc, icon tài khoản/danh mục)
│   ├── l10n/                # Tệp bản địa hóa app_vi.arb, app_en.arb và mã sinh tự động
│   ├── models/              # Hive models (Expense, Account, Budget, CategoryModel)
│   ├── repositories/        # Truy xuất dữ liệu danh mục
│   ├── screens/             # Các màn hình chính và màn hình chi tiết
│   ├── services/            # Nghiệp vụ (giao dịch, ngân sách, tiền tệ, sao lưu, Excel, PIN, sinh trắc học, riêng tư)
│   ├── theme/               # AppTheme Light/Dark và AppColors ThemeExtension
│   ├── utils/               # Tiện ích định dạng, tỷ giá, chuyển động, ghi log lỗi
│   └── widgets/             # Thành phần giao diện tái sử dụng theo nhóm tính năng
├── test/                    # 24 tệp unit test và widget test
├── android/                 # Cấu hình Android (MainActivity FlutterFragmentActivity + FLAG_SECURE, Gradle)
├── ios/                     # Cấu hình iOS (Info.plist có NSFaceIDUsageDescription)
├── docs/                    # Tài liệu hướng dẫn phát hành (RELEASE_CHECKLIST.md)
├── l10n.yaml                # Cấu hình sinh AppLocalizations từ ARB
├── PRIVACY_POLICY.md        # Chính sách quyền riêng tư
└── pubspec.yaml             # Khai báo phiên bản và thư viện phụ thuộc
```

## Yêu cầu hệ thống

- Flutter `3.38.x` (stable) / Dart `^3.10.7`
- Android SDK: `minSdk 24`, `targetSdk 36`, `compileSdk 36` (JDK 17)
- iOS: Deployment Target `13.0+` (cần macOS + Xcode để build iOS)

## Cài đặt

```bash
git clone https://github.com/Bruh-Fly/SoThuChi.git
cd SoThuChi
flutter pub get
flutter gen-l10n
```

Nếu bạn chỉnh sửa các model Hive trong `lib/models/`, chạy lại code generation:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Cấu hình

Ứng dụng hoạt động hoàn toàn ngoại tuyến nên **không cần tệp `.env` hay API key**.

Khi ký bản phát hành Android (`release`), sao chép tệp mẫu `android/key.properties.example` thành `android/key.properties` (tệp này đã được chặn trong `.gitignore`, tuyệt đối không commit khóa lên Git) và khai báo 4 khóa sau:

- `storePassword`: mật khẩu tệp keystore
- `keyPassword`: mật khẩu khóa ký
- `keyAlias`: tên alias của khóa (ví dụ `upload`)
- `storeFile`: đường dẫn tới tệp keystore `.jks`

Chi tiết cách tự tạo keystore bằng `keytool`, đổi `applicationId` trước khi đưa lên Google Play và checklist phát hành xem tại [docs/RELEASE_CHECKLIST.md](docs/RELEASE_CHECKLIST.md).

## Cách chạy và build

Chạy trên thiết bị / máy ảo đang kết nối:

```bash
flutter run
```

Build bản cài đặt Android để kiểm thử:

```bash
flutter build apk --debug
```

Build bản phát hành Android (Google Play / APK tách ABI):

```bash
flutter build appbundle --release
flutter build apk --release --split-per-abi
```

## Chạy test và phân tích mã nguồn

```bash
flutter analyze
flutter test
flutter test --coverage
```

## Tài liệu liên quan

- Chính sách quyền riêng tư: [PRIVACY_POLICY.md](PRIVACY_POLICY.md)
- Checklist phát hành cửa hàng ứng dụng: [docs/RELEASE_CHECKLIST.md](docs/RELEASE_CHECKLIST.md)
