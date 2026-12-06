# Profile (Phase 1)

## Mục đích
Xem và chỉnh sửa hồ sơ của chính mình; đổi ảnh đại diện; đăng xuất.

## Màn hình & route
| Route | Screen | Nội dung |
|---|---|---|
| `/profile` | `ProfileScreen` | Khách: `SignInPrompt` (Đăng nhập / Tạo tài khoản). Đã đăng nhập: avatar, tên, thành phố, giới thiệu, thẻ "Email chưa được xác thực" (mở `/verify-email`), email (chỉ mình thấy), Đăng xuất |
| `/profile` (+Phase 2) | | Mục "Trang cá nhân công khai" → `/users/:id` (thống kê, review, người theo dõi) |
| `/profile/edit` | `EditProfileScreen` | Đổi ảnh đại diện, tên hiển thị, thành phố, giới thiệu; nút "Lưu" |

Tab Create hiện cũng dùng `SignInPrompt` khi chưa đăng nhập.

## State
Không có provider riêng: dữ liệu là `currentUserProvider`. Sau khi lưu, `AuthController.setMe(me)` cập nhật user cho toàn app. `profileRepositoryProvider` gọi API.

## Luồng đổi avatar
1. Kiểm tra email đã xác thực (backend yêu cầu khi upload) — nếu chưa, hiện snackbar.
2. `image_picker` mở thư viện ảnh (**chỉ xin quyền lúc này**), resize ≤ 1024px, JPEG quality 85.
3. `POST /media/images` (multipart, qua `MediaRepository` dùng chung) → `mediaId`. Server xoá EXIF/GPS.
4. `PATCH /users/me/profile { avatarMediaId }` → cập nhật UI.

## API sử dụng
`GET /users/me`, `PATCH /users/me/profile`, `POST /media/images`. Contract: `backend/docs/users-media.md`.

## Validation
Tên 2–60; thành phố ≤ 100; giới thiệu ≤ 500 (bộ đếm ký tự). Chuỗi rỗng được backend lưu thành `null`.

## Nền tảng
iOS: `NSPhotoLibraryUsageDescription` trong `Info.plist`. Android: dùng Photo Picker hệ thống, không cần quyền đọc bộ nhớ.

## Test
`test/app/app_shell_test.dart` (Profile khách / đã đăng nhập / đăng xuất). Upload avatar được kiểm ở backend e2e; **chưa** kiểm thủ công trên emulator (cần thao tác chọn ảnh trong thư viện).

## Giới hạn / chưa hoàn thành
- Chưa có collection, cài đặt, thông báo, quyền riêng tư. (Review, follower/following, hồ sơ công khai: xem [reviews-social.md](reviews-social.md).)
- Chưa crop ảnh đại diện.

## Xoá tài khoản (05/12/2026)
- Cá nhân → "Xoá tài khoản" → `/profile/delete` (`DeleteAccountScreen`). Màn hình nói rõ dữ liệu nào bị xoá và dữ liệu nào được giữ.
- Xác nhận: tài khoản có mật khẩu nhập mật khẩu (server kiểm tra); tài khoản Google/Apple gõ lại email (`Me.hasPassword`).
- Thành công: xoá token, `go(/profile)` (reset stack của tab, nếu không tab Cá nhân sẽ trắng), báo "Đã xoá tài khoản".
- Test: `test/features/profile/delete_account_screen_test.dart` (3) và E2E bước 26 (cũng là bước dọn tài khoản thử). E2E đã bắt được lỗi tab Cá nhân trắng sau khi xoá, đã sửa.
