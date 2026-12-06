# Auth & Session (Phase 1)

## Mục đích
Splash khôi phục phiên, onboarding lần đầu, đăng ký, đăng nhập, xác thực email, quên/đặt lại mật khẩu, đăng xuất. Duyệt nội dung **không** cần đăng nhập.

## Màn hình & route
| Route | Screen | Ghi chú |
|---|---|---|
| `/splash` | `SplashScreen` | Initial route. Lỗi mạng khi khôi phục phiên → ErrorStateView + "Thử lại" |
| `/onboarding` | `OnboardingScreen` | 3 slide, "Bỏ qua"/"Bắt đầu"; chỉ hiện lần đầu (`shared_preferences: onboarding.done`) |
| `/login` | `LoginScreen` | Thành công → `/profile` (hoặc `/verify-email` nếu chưa xác thực) |
| `/register` | `RegisterScreen` | Thành công → `/verify-email` |
| `/verify-email` | `VerifyEmailScreen` | Nhập mã 6 số, "Gửi lại mã", "Để sau" |
| `/forgot-password` | `ForgotPasswordScreen` | → `/reset-password?email=` |
| `/reset-password` | `ResetPasswordScreen` | Mã + mật khẩu mới → `/login` |

Thông báo "cần đăng nhập" trên tab Profile và Create dùng widget `SignInPrompt` (`features/auth/presentation/sign_in_prompt.dart`).

### Redirect (`app/router/app_router.dart`)
1. Phiên đang khôi phục hoặc lỗi → `/splash`.
2. Chưa onboarding → `/onboarding`.
3. Đã đăng nhập mà vào `/login`/`/register` → `/profile` hoặc `/verify-email`.
4. Chưa đăng nhập vào `/profile/edit` → `/login`; `/verify-email` khi chưa đăng nhập/đã xác thực → nơi phù hợp.

Router chỉ refresh khi **trạng thái phiên** đổi (`_sessionKey`: loading / error / guest / `<id>:<emailVerified>`), không refresh khi chỉ sửa hồ sơ. Trước đây mọi lần `setMe()` đều refresh router, làm dựng lại stack trang ⇒ màn "Chỉnh sửa hồ sơ" không đóng sau khi lưu (bug do test E2E phát hiện).

**Lưu ý:** go_router chỉ đánh giá redirect theo vị trí gốc, không theo route được `push`. Vì vậy Login/Register tự `context.go(afterSignInRoute(ref))` sau khi thành công, không dựa vào redirect.

## State management
| Provider | Kiểu | Vai trò |
|---|---|---|
| `authControllerProvider` | `AsyncNotifier<Me?>` | `loading` = đang khôi phục; `data(null)` = khách; `data(me)` = đã đăng nhập; `error` = không khôi phục được (offline) |
| `currentUserProvider` | `Provider<Me?>` | Tiện ích đọc user hiện tại |
| `onboardingDoneProvider` | `Notifier<bool>` | Cờ onboarding |
| `authRepositoryProvider` | `Provider` | Gọi API auth, lưu token |
| `tokenStoreProvider` | `Provider<TokenStore>` | Token trong Keychain/Keystore + cache bộ nhớ |

Khôi phục phiên: có token → `GET /users/me`. 401/403 → xoá token, coi như khách. Lỗi mạng → `AsyncError` (splash cho thử lại).
`AuthController` lắng nghe `TokenStore.changes`: khi `ApiClient` refresh thất bại và xoá token, UI tự về trạng thái khách.

## Networking & token
- `ApiClient` gắn `Authorization: Bearer` cho mọi request trừ `skipAuth` (login/register/refresh/forgot/reset/logout).
- Nhận `401 TOKEN_EXPIRED` → gọi `/auth/refresh` **một lần duy nhất** cho mọi request đồng thời (single-flight), lưu cặp token mới, thử lại request.
- Refresh bị từ chối (401/403) → xoá token → đăng xuất. Lỗi mạng khi refresh → giữ phiên.
- Đăng xuất: gọi `/auth/logout` (best effort) rồi **luôn** xoá token cục bộ.
- Cài mới trên iOS: Keychain còn token của lần cài trước → `TokenStore.clearIfFreshInstall()` xoá khi chưa có cờ `app.installed` trong `shared_preferences`.

## API sử dụng
`POST /auth/register|login|logout|email/verify|email/resend|password/forgot|password/reset`, `POST /auth/refresh` (trong ApiClient), `GET /users/me`. Contract: `backend/docs/auth.md`.

## Validation (client, chỉ để UX)
`core/utils/validators.dart` — email; mật khẩu 8–128 có chữ + số (giống backend); tên 2–60; mã 6 số. Lỗi server hiển thị bằng `friendlyError()` (`core/network/error_messages.dart`) theo `ApiException.code`.

## Security
- Token chỉ lưu trong `flutter_secure_storage`; không log token.
- Mật khẩu không bao giờ lưu cục bộ. Autofill hints dùng cho trình quản lý mật khẩu của OS.
- Mọi kiểm tra quyền thực hiện ở backend; redirect chỉ là UX.

## Test
- `test/app/app_shell_test.dart`: onboarding lần đầu → Explore; đăng nhập sai hiện lỗi, đúng → Profile; khôi phục phiên khi mở app; đăng xuất xoá token.
- `test/core/network/api_client_test.dart`: refresh 1 lần cho 2 request đồng thời + retry; refresh bị từ chối → xoá phiên; `skipAuth` không gắn token.
- `test/core/utils/validators_test.dart`.
- E2E `integration_test/app_e2e_test.dart` (xem [testing.md](testing.md)): đăng ký → xác thực bằng mã thật → sửa hồ sơ → đăng xuất/đăng nhập → quên/đặt lại mật khẩu.
- Đã chạy thật trên Android emulator với backend thật: onboarding → đăng ký → nhận mã qua Mailpit → xác thực → Profile; tắt hẳn app rồi mở lại vẫn giữ phiên.

## Giới hạn / chưa hoàn thành
- Chưa có đổi mật khẩu khi đang đăng nhập, xoá tài khoản, đăng nhập Google/Apple.
- Chưa có deep link từ email (dùng mã 6 số thay thế).
- Chưa kiểm thử thủ công trên iOS simulator (đã build iOS thành công).

## Đăng nhập bằng Google / Apple (05/12/2026)
- Nút "Tiếp tục với Google / Apple" trên màn Đăng nhập và Đăng ký (`SocialSignInButtons`). Chỉ hiện khi đã cấu hình; huỷ giữa chừng thì không có gì xảy ra.
- Nút Google theo hướng dẫn thương hiệu của Google: nền trắng, viền `#747775`, chữ `#1F1F1F`, chữ "G" 4 màu vẽ từ path SVG chính thức (`google_logo.dart`, không thêm asset).
- `SocialSignIn` (`features/auth/data/social_sign_in.dart`) bọc plugin `google_sign_in` và `sign_in_with_apple`, lấy ID token rồi gửi `POST /auth/social`. Backend xác minh token (xem `backend-rust/docs/social-login.md`).
- "Quên mật khẩu" đã có từ Phase 1; tài khoản tạo bằng Google/Apple dùng chính luồng này để đặt mật khẩu.

### Cấu hình (`--dart-define`)
| Biến | Dùng cho |
|---|---|
| `GOOGLE_SERVER_CLIENT_ID` | OAuth **Web** client id. Bật nút Google |
| `GOOGLE_IOS_CLIENT_ID` | OAuth **iOS** client id |
| `APPLE_SIGN_IN=true` | Bật nút Apple (chỉ iOS) |

Việc cần làm một lần:
1. **Google Cloud Console → Credentials:** tạo 3 OAuth client:
   - **Web:** dùng làm `GOOGLE_SERVER_CLIENT_ID`.
   - **Android:** package `com.xuanlong.localgo` + SHA-1 của khoá ký, lấy bằng `keytool -list -v -keystore …`. Mỗi client Android chỉ nhận 1 SHA-1 ⇒ cần **2 client**: release `F7:97:34:04:DF:01:56:C2:55:DE:6F:19:CA:5A:01:A4:0E:AE:CA:D6` và debug (máy dev hiện tại, `~/.android/debug.keystore`) `71:5B:2F:4D:45:D1:7D:D6:51:FE:E0:5F:B8:D4:CE:A2:D9:78:69:84`; sau này thêm SHA-1 của Play App Signing.
   - Triệu chứng thiếu client debug (06/12/2026): chọn tài khoản xong thì quay lại màn đăng nhập, logcat có `This android application is not registered to use OAuth2.0` và `[16] Account reauth failed`.
   - **iOS:** bundle `com.xuanlong.localgo`.
   - Sau đó điền cả 3 id vào `GOOGLE_CLIENT_IDS` của backend.
2. **iOS + Google:** thêm vào `ios/Runner/Info.plist` khoá `GIDClientID` (iOS client id) và một `CFBundleURLTypes` có scheme là *reversed client id* (`com.googleusercontent.apps.xxxx`).
3. **Apple:** cần tài khoản Apple Developer trả phí. Trong Xcode chọn Runner → Signing & Capabilities → + **Sign in with Apple**, rồi đặt `APPLE_CLIENT_IDS=com.xuanlong.localgo` ở backend. Mình không bật sẵn capability vì team cá nhân miễn phí không hỗ trợ, sẽ làm hỏng bản build lên máy thật.
4. Theo quy định App Store, app trên iOS có đăng nhập Google thì phải có cả Sign in with Apple, và phải có chức năng xoá tài khoản.

### Test
`test/features/auth/google_logo_test.dart` (2): parse path SVG, vẽ logo. `test/features/auth/social_sign_in_test.dart` (4): ẩn khi chưa cấu hình, Google thành công → vào hồ sơ, huỷ Apple → ở lại, JSON gửi lên. E2E không thể chạy với Google/Apple thật nếu chưa có client id.
