# Testing (mobile)

## Các loại test
| Loại | Thư mục | Chạy ở đâu | Gọi backend thật? |
|---|---|---|---|
| Unit + widget | `test/` | máy dev (không cần thiết bị) | Không — repository/TokenStore giả trong `test/helpers/fakes.dart` |
| End-to-end (integration) | `integration_test/` | emulator / thiết bị thật | **Có** — backend dev + Mailpit |

## Unit + widget
```bash
flutter test
```
Android Studio: cấu hình chạy **"Unit + widget tests"** (đã có trong `.idea/runConfigurations/`), hoặc chuột phải `test/` → *Run 'Tests in test'*.

## End-to-end — `integration_test/app_e2e_test.dart`
Chạy app thật trên thiết bị, đi hết luồng người dùng:
1. Onboarding lần đầu → Explore
2. Đăng ký → **lấy mã xác thực thật từ Mailpit** → xác thực email
3. Sửa hồ sơ (tên, thành phố) → quay lại trang hồ sơ
4. Đăng xuất → đăng nhập sai (thấy lỗi) → đăng nhập đúng
5. Quên mật khẩu → mã đặt lại từ Mailpit → đổi mật khẩu → mật khẩu cũ bị từ chối → đăng nhập bằng mật khẩu mới
6. Explore → chip danh mục → màn tìm kiếm
7. Có `--dart-define=E2E_PLACE_QUERY=<từ khoá>` (cần một địa điểm published khớp):
   8. Tìm không dấu → chi tiết địa điểm
   9. Viết review: 5 sao, nội dung, tag "Yên tĩnh" → trang chi tiết review
   10. Bình luận → "Bình luận (1)"
   11. Mở hồ sơ công khai của chính mình (thấy "Điểm đóng góp")
   12. Xoá review qua menu (dọn dữ liệu)
   13. Tab Bản đồ → chọn thành phố → chạm marker (tile + marker thật) → thẻ xem nhanh → chi tiết địa điểm
   14. Chế độ Danh sách → địa điểm có khoảng cách
   15. Mở địa điểm gần nhất → **Lưu** (🔖 đổi trạng thái) → "Bộ sưu tập" → tạo bộ sưu tập mới (địa điểm được tick sẵn)
   16. "Thêm vào chuyến đi" → tạo chuyến đi 2 ngày (chọn ngày bằng chế độ nhập tay của date picker) → quay lại → thêm địa điểm vào Ngày 1
   17. Tab Đã lưu: địa điểm đã lưu → bộ sưu tập có địa điểm → xoá bộ sưu tập (dọn)
   18. Tab Chuyến đi → mở chuyến đi → địa điểm ở Ngày 1 → chuyển sang Ngày 2 → xem bản đồ (marker thật) → xoá chuyến đi (dọn)

   19. Tab Chuyến đi → "Gợi ý lịch trình" → Đà Nẵng → kế hoạch Ngày 1 → lưu thành chuyến đi → xoá
   Có thêm `--dart-define=E2E_ADMIN_EMAIL=… --dart-define=E2E_ADMIN_PASSWORD=…` (tài khoản dev admin; test gọi API admin vì app không có màn quản trị):
   26. Cá nhân → Xoá tài khoản → nhập mật khẩu → đăng xuất, tab Cá nhân hiện "Tạo tài khoản" (tự dọn tài khoản `e2e.*`)
   20. Tab Đã lưu → địa điểm → "Bạn là chủ địa điểm này?" → form xác minh → khu Doanh nghiệp thấy "Chờ duyệt"
   21. Admin duyệt (API) → kéo làm mới → "Địa điểm của tôi"
   22. Dashboard (thống kê) → "Chỉnh sửa thông tin" → sửa giới thiệu → lưu
   23. Admin viết một review `[DEV]` (API) → "Trả lời review" → trả lời qua bottom sheet → hết review chưa trả lời → tab "Tất cả" thấy "Phản hồi từ chủ địa điểm"
   24. "Quảng bá" → đăng ký "Nổi bật 7 ngày" → "Chờ duyệt" → admin duyệt (API) → "Đang chạy"
   25. Khám phá → "Gợi ý nổi bật" có nhãn "Được tài trợ" → quay lại dừng chiến dịch → admin xoá review và thu hồi quyền quản lý (dọn)

Bước 8–18 cần **ít nhất một** địa điểm published khớp `E2E_PLACE_QUERY` gần thành phố đầu tiên trong danh sách thành phố.

**Điều kiện:** backend phải gửi mail qua **Mailpit** (cấu hình mặc định), vì test đọc mã OTP từ Mailpit API. Nếu `backend-rust/.env` đang dùng Gmail, chuyển phần SMTP về Mailpit rồi khởi động lại backend.
```bash
docker compose up -d                 # Postgres, SeaweedFS, Mailpit
cd backend-rust && cargo run         # API ở :3000
# emulator Android đang chạy (app truy cập host qua 10.0.2.2)
```
**Chạy:**
```bash
flutter test integration_test/app_e2e_test.dart -d emulator-5554
flutter test integration_test/app_e2e_test.dart -d emulator-5554 --dart-define=E2E_PLACE_QUERY="ca phe"
# + Phase 5 (cần dev admin: đăng ký rồi `cargo run -- set-role <email> admin`)
flutter test integration_test/app_e2e_test.dart -d emulator-5554 --dart-define=E2E_PLACE_QUERY="ca phe" \
  --dart-define=E2E_ADMIN_EMAIL=dev.admin.x@example.com --dart-define=E2E_ADMIN_PASSWORD=...
# Chế độ demo (xem luồng bằng mắt): dừng 1,2s sau mỗi thao tác, ~1 phút
flutter test integration_test/app_e2e_test.dart -d emulator-5554 --dart-define=E2E_SLOW_MS=1200
```
Android Studio: chọn device emulator → cấu hình **"E2E (integration_test)"** → ▶. (Mở `app_e2e_test.dart` và bấm ▶ cạnh `main()` cũng được.)

**Dữ liệu:** mỗi lần chạy tạo một tài khoản `e2e.<timestamp>@example.com` trong DB dev và xoá dữ liệu cục bộ của app trên thiết bị (prefs + secure storage). Dọn tài khoản test:
```bash
docker exec localgo-postgres psql -U localgo -d localgo -c "DELETE FROM users WHERE email LIKE 'e2e.%@example.com'"
```
Rate limit đăng ký là 5 lần/phút/IP — chạy E2E liên tục quá 5 lần/phút sẽ nhận 429.

**Khi lỗi:** `pumpUntil` in ra các chữ đang có trên màn hình lúc hết thời gian chờ (`On screen: [...]`).

**Ghi chú kỹ thuật:** helper `pullToRefresh` gọi `RefreshIndicatorState.show()` **không await** rồi tự pump frame: await trực tiếp sẽ treo vì animation của indicator chỉ chạy khi test pump. Helper `enterField` chạm vào ô rồi gán `controller.text` vì trên thiết bị thật, `enterText` lần thứ hai vào cùng một ô đang focus bị bỏ qua.

## Kết quả gần nhất
### Xoá tài khoản (05/12/2026)
- `flutter test` 100/100. E2E bước 1–26 pass (2 phút 27 giây, backend ở cổng 3005 qua `--dart-define=API_BASE_URL`). Lần đầu fail ở bước 26 và lộ ra lỗi thật: tab Cá nhân trắng sau khi xoá. Đã sửa.

### Đăng nhập Google/Apple + gợi ý lịch trình (05/12/2026)
- `flutter test` 97/97. E2E bước 1–25 pass (2 phút 3 giây). Lần chạy đầu fail ở bước 19 và lộ ra lỗi thật: thẻ "Gợi ý lịch trình" bị đặt nhầm vào tab Bộ sưu tập. Đã sửa và thêm widget test.

### Backend Rust (05/12/2026)
- E2E bước 1–24 trên `Pixel_9_Pro_XL` với `backend-rust`: pass (1 phút 53 giây), app không sửa gì.

### Phase 5 (30/11/2026)
- `dart format` + `flutter analyze`: sạch. `flutter test`: **87/87** (thêm 29 test business: 6 model + 23 widget).
- E2E bước 1–24 trên `Pixel_9_Pro_XL`, với 2 địa điểm `[DEV]` tạm, `E2E_PLACE_QUERY="thu nghiem"` và một tài khoản `dev.admin.*`: pass **2 lần liên tiếp** (1 phút 54 giây; 3 phút ở chế độ demo `E2E_SLOW_MS=500`). Các lần chạy trước đó lộ ra 3 lỗi của chính test: `await RefreshIndicatorState.show()` bị treo; tap trượt khi bàn phím vẫn đang đóng; tap trượt khi phần tử nằm sát mép dưới. Đã sửa bằng `pullToRefresh`, `waitForKeyboardClosed`, và `tapText` tự đưa phần tử vào giữa vùng cuộn.
- Chạy thật: chụp màn hình kiểm tra form xác minh, khu Doanh nghiệp (Chờ duyệt), dashboard, sửa thông tin, sheet trả lời review, sheet chọn gói quảng bá, mục "Gợi ý nổi bật" có nhãn "Được tài trợ" ở Khám phá. Sau khi chạy đã xoá tài khoản `e2e.*` / `smoke.*` / `dev.admin.*` và địa điểm `[DEV]` khỏi DB dev.

### Phase 4 (28/11/2026)
- `flutter analyze` sạch; `flutter test`: **58/58** pass (thêm 13).
- E2E bước 1–18 trên `Pixel_9_Pro_XL`, với 2 địa điểm `[DEV]` tạm và `E2E_PLACE_QUERY="thu nghiem"`: pass **3 lần liên tiếp** (70–82 giây) và 1 lần ở chế độ demo `E2E_SLOW_MS=1500` (3 phút 24 giây). Trong lúc chạy demo có chụp màn hình để kiểm tra: chi tiết địa điểm (🔖 đã lưu, 2 nút kế hoạch), sheet bộ sưu tập, form tạo chuyến đi, lịch trình theo ngày, chuyển ngày, tab Đã lưu. Sau khi chạy đã xoá tài khoản `e2e.*` / `dev.admin.*` và địa điểm `[DEV]` khỏi DB dev.
- Lỗi của **test** (không phải app) phát hiện và đã sửa:
  - `find.byType(TextField)` khớp cả ô "Tên chuyến đi" phía sau date picker → tìm trong `DateRangePickerDialog`;
  - tiêu đề ngày là `Text.rich` → dùng `textContaining`;
  - nút cuối form lazy chưa được dựng khi bàn phím mở → `tapButton` cuộn form trước;
  - thanh công cụ chọn văn bản chặn lần chạm kế tiếp (chập chờn) → `enterField` đóng bàn phím sau khi nhập;
  - bước 8 chờ "Giờ mở cửa" (không phải địa điểm nào cũng có) → chờ "Chỉ đường".
- Môi trường: emulator treo giữa chừng vì **ổ đĩa máy Mac còn 3,8 GB**. Emulator từ chối khởi động lại (`hasSufficientDiskSpace`). `flutter clean` giải phóng 2,3 GB thì chạy lại được.

### Phase 3 (28/11/2026)
- `flutter test`: 45/45 pass. E2E bước 1–14: pass 2 lần (37–41s).
- Chạy app thủ công: tile OSM, xin quyền vị trí thật → camera tới vị trí giả lập (Cầu Rồng), danh sách "Gần bạn" 830 m, chọn Đà Nẵng → marker → thẻ xem nhanh. Phát hiện + sửa: nút nổi che Bộ lọc khi mở thẻ xem nhanh — đã chụp lại xác nhận trên emulator.

### Phase 2 (28/11/2026)
- `flutter test`: 32/32 pass. E2E bước 1–12 trên `Pixel_9_Pro_XL`: pass 3 lần (33–40s), với một địa điểm `[DEV]` tạm (đã xoá).
- Chạy app thủ công: Khám phá (rating trên thẻ), Bảng tin (Reviewer nổi bật, thẻ review có ảnh + tag), chi tiết review, chi tiết địa điểm (rating, tag, review). Phát hiện + sửa: crash điều hướng review → địa điểm; thanh bình luận không rộng toàn màn hình.

### 28/11/2026 (Phase 1)
- E2E chế độ demo (`E2E_SLOW_MS=1200`) trên `Pixel_9_Pro_XL`: pass, 1 phút 4 giây, gồm bước tìm địa điểm `[DEV]` tạm (đã xoá).

### 27/11/2026
- `flutter test`: 20/20 pass.
- E2E trên `Pixel_9_Pro_XL` (Android emulator): pass 2 lần liên tiếp (~24s/lần), kể cả bước 7 với một địa điểm `[DEV]` tạm (đã xoá sau khi chạy).
- Bug thật phát hiện bởi E2E và đã sửa: sau khi lưu hồ sơ, màn hình không quay về trang hồ sơ (xem `auth.md` → Redirect).
