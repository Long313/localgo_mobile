# Thông báo, push & quảng cáo

## 1. Thông báo
### Màn hình & route
| Route | Màn hình | Ghi chú |
|---|---|---|
| `/notifications` | `NotificationsScreen` | Root-level, cần đăng nhập (redirect → `/login`). Danh sách phân trang (`PagedListView`), chưa đọc có nền nhạt + chấm; chạm ⇒ đánh dấu đọc + mở màn liên quan; nút "Đánh dấu tất cả đã đọc"; banner "Bật thông báo đẩy" |

Lối vào: chuông `NotificationBell` trên AppBar tab **Khám phá** (badge số chưa đọc, ẩn khi chưa đăng nhập).

Điều hướng (`AppNotification.routeFor`, dùng chung cho push): like/bình luận/phản hồi → `/reviews/:id`; follow → `/users/:actorId`; xác minh → `/business`; quảng bá → `/business/places/:placeId/promotions`.

### State — `features/notifications/application/`
| Provider | |
|---|---|
| `notificationsProvider` | `NotificationsController extends PagedNotifier` (autoDispose) |
| `unreadCountProvider` | `FutureProvider<int>`, 0 khi chưa đăng nhập; làm mới khi app resume, có push, đọc thông báo |
| `pushMessagingProvider` | `PushMessaging` (Firebase hoặc `DisabledPushMessaging`), override trong `main()` |
| `pushRegistrationProvider` | Được `LocalGoApp` watch: đăng nhập + đã cho phép ⇒ `PUT /devices`; token đổi ⇒ đăng ký lại; đăng xuất ⇒ `deleteToken()` (token cũ chết, server tự dọn); push lúc đang mở app ⇒ làm mới badge/danh sách |
| `pushPermissionProvider` | Đã cho phép chưa (không hỏi) |

Quyền thông báo chỉ được hỏi khi người dùng bấm **"Bật thông báo"** (đúng quy tắc xin quyền lúc cần); từ chối ⇒ SnackBar hướng dẫn bật trong Cài đặt.

### Firebase (push)
- Package: `firebase_core`, `firebase_messaging` (lý do thêm: gửi push Android + iOS qua một dịch vụ, giống dự án PTMatch).
- Cấu hình bằng `--dart-define` (định danh app công khai, không phải secret): `FIREBASE_API_KEY`, `FIREBASE_PROJECT_ID`, `FIREBASE_SENDER_ID`, `FIREBASE_ANDROID_APP_ID`, `FIREBASE_IOS_APP_ID`. Thiếu ⇒ push tắt, banner không hiện, hộp thư vẫn chạy. Không dùng `google-services.json` / plugin Gradle.
- Dùng token FCM cổ điển (`getToken`, bị đánh dấu deprecated ở firebase_messaging 17) vì backend gửi theo `message.token` của HTTP v1.
- iOS: `Runner.entitlements` có `aps-environment=development`; `Info.plist` có `UIBackgroundModes=remote-notification`. Cần khoá APNs (.p8) tải lên Firebase. Simulator không nhận push.

## 2. Quảng cáo bên thứ ba (AdMob) — `core/ads/ads.dart`
- Package `google_mobile_ads` (native ad dạng template, không cần code native).
- Vị trí: **Bảng tin** (tab Khám phá → Bảng tin) sau review thứ 4 rồi mỗi 8 review (template medium); **kết quả tìm kiếm** sau kết quả thứ 3 rồi mỗi 10 (template small). Không đặt trong review / viết review / "Đang theo dõi".
- Mỗi quảng cáo có nhãn **"Quảng cáo"** (`AdLabel`); chưa tải xong hoặc lỗi ⇒ không chiếm chỗ. Chèn qua `PagedListView.afterItem`.
- Cấu hình: `ADS_ENABLED` (mặc định bật trên Android/iOS), `ADMOB_FEED_UNIT_ID`, `ADMOB_SEARCH_UNIT_ID` (mặc định: unit **test** của Google). App ID: Android `-PADMOB_APP_ID=` (mặc định test, `manifestPlaceholders`), iOS `GADApplicationIdentifier` trong `Info.plist` (đang là test). Có `SKAdNetworkItems` của Google.
- Test widget dùng `AdsConfig.disabled` (mặc định của provider) nên không gọi SDK.

## Test
- `test/features/notifications/notifications_test.dart` (14): parse + route; màn hình loading / empty / error + thử lại / dữ liệu (chạm ⇒ đọc + mở review) / đánh dấu tất cả; banner push: không hiện khi không cấu hình, chỉ hỏi khi bấm rồi đăng ký thiết bị, bị từ chối ⇒ hướng dẫn; chuông ẩn khi chưa đăng nhập, hiện số và mở hộp thư; `PushRegistration` đăng ký khi đã cho phép, đăng ký lại khi token đổi, push đến ⇒ badge cập nhật, đăng xuất ⇒ xoá token, không bao giờ tự hỏi quyền.
- `test/core/ads/ads_test.dart` (4): vị trí chèn, `formatVnd`, slot tắt không chiếm chỗ, nhãn "Quảng cáo".
- Lần chạy gần nhất (06/12/2026): `flutter analyze` sạch, `flutter test` **120/120 pass**, `flutter build apk --debug` OK.
- **Chưa chạy**: E2E trên emulator, chạy thật (Docker/PostgreSQL tắt), build iOS (ổ đĩa còn ~2,7 GB), push thật (chưa có project Firebase), quảng cáo thật (chưa có tài khoản AdMob).

## Chưa hoàn thành
- Chưa có màn cài đặt loại thông báo; chưa hiện thông báo dạng banner trong app khi đang mở (chỉ cập nhật badge).
- Chưa có form đồng ý (UMP) cho người dùng EEA/UK; chưa hỏi App Tracking Transparency trên iOS (quảng cáo không cá nhân hoá).
- ID AdMob thật và Firebase project thật chưa được cấu hình.
