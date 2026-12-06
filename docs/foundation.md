# Mobile Foundation (Phase 0)

## Mục đích
Khung ứng dụng Flutter cho LocalGo: kiến trúc feature-first, design system, điều hướng 5 tab, API client tập trung. Chưa có nghiệp vụ sản phẩm và chưa gọi endpoint nghiệp vụ nào.

## Phạm vi đã triển khai
| Thành phần | File |
|---|---|
| Entry | `lib/main.dart` (`ProviderScope`) |
| App root | `lib/app/app.dart` (`MaterialApp.router`, light theme; dark theme đã chuẩn bị) |
| Router | `lib/app/router/app_router.dart`, `app_routes.dart` |
| Bottom navigation | `lib/app/shell/main_shell.dart` |
| Config | `lib/core/config/app_config.dart` |
| Networking | `lib/core/network/api_client.dart`, `api_exception.dart` |
| Design tokens | `lib/core/theme/app_tokens.dart` |
| Theme | `lib/core/theme/app_theme.dart` |
| State views | `lib/core/widgets/state_views.dart` (`EmptyStateView`, `ErrorStateView`), `skeleton.dart`, `app_network_image.dart` |
| Danh sách phân trang dùng chung (Phase 2) | `lib/core/utils/paged.dart` (`PagedState`, `PagedNotifier`), `lib/core/widgets/paged_list_view.dart` |
| Widget dùng chung (Phase 2) | `core/widgets/avatar.dart`, `core/widgets/star_rating.dart`; model `core/models/tag.dart`, `core/models/user_summary.dart`; `core/network/media_repository.dart`; `core/utils/format.dart` |
| Token storage | `lib/core/storage/token_store.dart` |
| Validators | `lib/core/utils/validators.dart` |
| Model dùng chung | `lib/core/models/media_ref.dart` |
| Tab screens | `lib/features/{explore,map,create,saved,profile}/presentation/*_screen.dart` |

Dependencies (lý do): `flutter_riverpod` (state + DI), `go_router` (routing khai báo, deep link, tab giữ stack), `dio` (interceptor auth/refresh, timeout, multipart, adapter để test).
Thêm ở Phase 1: `flutter_secure_storage` (token trong Keychain/Keystore), `shared_preferences` (cờ onboarding + cờ cài mới), `image_picker` (chọn avatar), `url_launcher` (gọi điện / mở website).

## Màn hình & route
| Tab | Route | Screen | Hiện trạng |
|---|---|---|---|
| Khám phá | `/explore` | `ExploreScreen` | Danh sách địa điểm thật — xem [places.md](places.md) |
| Bản đồ | `/map` | `MapScreen` | Empty state, chưa có map SDK, chưa xin quyền vị trí |
| Tạo | `/create` | `CreateScreen` | Mời đăng nhập / placeholder viết review (Phase 2) |
| Đã lưu | `/saved` | `SavedScreen` | Empty state |
| Cá nhân | `/profile` | `ProfileScreen` | Hồ sơ — xem [profile.md](profile.md) |

Dùng `StatefulShellRoute.indexedStack`: mỗi tab giữ stack riêng; chạm lại tab đang mở → về root của tab. Initial route là `/splash` (xem [auth.md](auth.md)). Không có dữ liệu giả trên UI.

## State management
Riverpod (không codegen). Provider hiện có:
- `appConfigProvider` → `AppConfig`
- `apiClientProvider` → `ApiClient`
- `appRouterProvider` → `GoRouter`

## Networking
- Base URL: `--dart-define=API_BASE_URL=...`; mặc định `http://10.0.2.2:3000/api/v1` (Android emulator) / `http://localhost:3000/api/v1` (iOS simulator). Thiết bị thật: truyền IP LAN của máy dev.
- `ApiClient.get/post/patch/postNoContent/delete/upload` nhận `decode` để parse `data`; `getPage` trả `Paged<T>(items, nextCursor)`. Timeout: connect 10s, receive 20s.
- Tự gắn access token và refresh khi `TOKEN_EXPIRED` — xem [auth.md](auth.md).
- URL media tương đối → `mediaUrlProvider` (`core/widgets/app_network_image.dart`).
- Lỗi hiển thị cho người dùng: `friendlyError()` (`core/network/error_messages.dart`).
- Lỗi → `ApiException`:
  | Trường hợp | `code` |
  |---|---|
  | Backend trả error envelope | `code` từ backend (vd. `VALIDATION_ERROR`) |
  | Timeout | `TIMEOUT` |
  | Không kết nối được | `NETWORK_ERROR` |
  | Huỷ request | `CANCELLED` |
  | Response không đúng envelope | `INVALID_RESPONSE` |

## Cấu hình nền tảng
- Android: `INTERNET` permission ở manifest main (release). Cleartext HTTP **chỉ** bật trong `src/debug/AndroidManifest.xml`.
- iOS: `NSAllowsLocalNetworking` (cho phép HTTP tới localhost/mạng LAN khi dev; host công khai vẫn bắt buộc HTTPS).
- App id: `com.xuanlong.localgo`; tên hiển thị: `LocalGo`.

## Design system
- Màu (bảng "biển & hoàng hôn", 06/12/2026): primary xanh biển `#0A7EA4` (tương phản 4,6:1 với chữ trắng), secondary cam hoàng hôn `#F26B3A`, `sunrise` vàng đèn lồng `#F5B83D` (chỉ trang trí, không dùng làm màu chữ), `deepSea` `#0B4F6C`, nền cát ấm `#FBF8F3`, chữ navy `#1B2A33`; rating `#FFB400`, sponsored `#7A5AF8` (chỉ cho nhãn tài trợ).
- Thương hiệu — `core/widgets/brand.dart` (vẽ bằng `CustomPainter`, không thêm asset/thư viện):
  - `LocalGoLogo` / `LocalGoWordmark`: ghim bản đồ, trong đầu ghim là hoàng hôn trên **Khuê Văn Các** (Hà Nội: 4 trụ gạch, lan can, gác gỗ với cửa sổ tròn "mặt trời" có nan, 2 tầng mái cong đầu đao, hồ lô trên nóc), **Ngọ Môn** (Huế: tường thành 5 cửa — 3 cửa giữa, 2 cửa cánh — và Lầu Ngũ Phụng 2 tầng hàng cột, mái cong), **Bitexco** (TP.HCM: tháp búp sen nhọn, sân đỗ trực thăng tầng 52, sọc kính) và dòng sông. Dùng ở splash, onboarding (slide đầu), đầu các form đăng nhập/đăng ký.
  - `TravelLoader` / `CenteredTravelLoader`: người đeo balo đi bộ trên đường (chu kỳ 0,9 s); tắt chuyển động khi bật "giảm chuyển động" (`disableAnimations`); Semantics "Đang tải". Thay mọi spinner toàn vùng (màn hình, sheet, cuối danh sách). Spinner nhỏ trong nút và trên ảnh đại diện khi tải lên giữ `CircularProgressIndicator` (quá nhỏ để vẽ người).
  - Biểu tượng app + ảnh khởi động sinh từ cùng painter: `flutter test tool/generate_app_icons_test.dart` → Android `mipmap-*/ic_launcher.png` (legacy, bo góc), adaptive icon (`mipmap-anydpi-v26/ic_launcher.xml`: nền đại dương + ghim trắng trong vùng an toàn, có lớp monochrome), `drawable-xxxhdpi/launch_logo.png`; iOS `AppIcon.appiconset` (vuông, không trong suốt) và `LaunchImage`. Màn khởi động native nền cát `#FBF8F3`.
- Spacing scale 4pt: `xs 4 · sm 8 · md 12 · lg 16 · xl 24 · xxl 32 · xxxl 48`.
- Radius: `sm 8 · md 12 · lg 16 (card/ảnh) · xl 24 (bottom sheet) · pill`.
- Theme cấu hình sẵn: AppBar, Card, Chip, NavigationBar, FilledButton, Input, Divider.

## Test
- `test/core/widgets/brand_test.dart` (5): logo + wordmark, mọi kiểu logo vẽ được, skyline nằm trong khung, loader chạy/đọc nhãn/hiện lời nhắn, đứng yên khi giảm chuyển động. Lần chạy 06/12/2026: `flutter test` 127/127 pass; đã cài lên emulator (onboarding, đăng nhập, biểu tượng trên màn hình chính).
| File | Nội dung |
|---|---|
| `test/core/network/api_client_test.dart` | Unwrap `{data}`, error envelope + details + requestId, network error, response sai envelope, `getPage`, refresh token (xem auth.md) |
| `test/app/app_shell_test.dart` | Onboarding → Explore, danh sách/rỗng, đăng nhập, khôi phục phiên, đăng xuất |
| Test theo feature | Xem [auth.md](auth.md), [places.md](places.md), [profile.md](profile.md) |

Widget test dùng `test/helpers/fakes.dart` (TokenStore/repository giả, `usePhoneScreen` 360×800dp). Không gọi network thật.

## Giới hạn / chưa hoàn thành
- Chưa có map SDK, location permission (Phase 3).
- Dark theme đã định nghĩa nhưng chưa bật (`themeMode: light`), chưa QA.
- Chuỗi UI tiếng Việt hard-code, chưa dùng l10n.
- Chưa cấu hình flavor (dev/staging/prod), icon và splash native.

## Bản release & bộ nhớ (05/12/2026)
- Build release **bắt buộc** `--dart-define=API_BASE_URL=https://…`; thiếu hoặc dùng `http` thì app dừng khi khởi động.
- Ký bản phát hành: tạo `android/key.properties` (`storeFile`, `storePassword`, `keyAlias`, `keyPassword`; không commit). Không có file này thì dùng khoá debug, không đăng store được.
- Tắt sao lưu Android để token không rời thiết bị.
- `AppNetworkImage` tải bản ảnh vừa với kích thước hiển thị (`?w=400|1080`) và giải mã không quá bề rộng màn hình; cache ảnh trong RAM tối đa 64 MB.
