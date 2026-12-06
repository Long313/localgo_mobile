# Đã lưu, Bộ sưu tập, Chuyến đi (Phase 4)

## Mục đích
Tab **Đã lưu** gom địa điểm và review đã lưu, các bộ sưu tập và các chuyến đi. Người dùng lưu nhanh từ trang chi tiết, gom địa điểm theo chủ đề và lập lịch trình theo từng ngày rồi chia sẻ.

## Cấu trúc
| Feature | File |
|---|---|
| `features/saved/` | `data/collection_models.dart`, `data/saved_repository.dart`, `application/saved_providers.dart`, `presentation/{saved_screen, collection_detail_screen, collection_form, add_to_collection_sheet}.dart` |
| `features/trips/` | `data/trip_models.dart`, `data/trips_repository.dart`, `application/{trips_providers, trip_share}.dart`, `presentation/{trip_detail_screen, trip_editor_screen, add_to_trip_sheet}.dart` |
| `core/utils/share_service.dart` | `ShareService` bọc `share_plus` (sau provider để test thay bằng bản giả) |

**Dependency mới:** `share_plus`. Lý do: mở hộp chia sẻ của hệ thống (Zalo, Messenger, Mail…) cho lịch trình; Flutter không có sẵn API này. Chỉ dùng trong `share_service.dart`.

## Màn hình & route
| Route / nơi | Nội dung |
|---|---|
| `/saved` (`SavedScreen`) | Chưa đăng nhập: lời mời đăng nhập. Đã đăng nhập: 4 tab **Địa điểm · Review · Bộ sưu tập · Chuyến đi**. Mỗi tab có kéo làm mới và trạng thái trống có gợi ý. Tab Bộ sưu tập có nút "Bộ sưu tập mới", tab Chuyến đi có nút "Tạo chuyến đi" |
| `/places/:id` (bổ sung) | Nút 🔖 trên app bar (lưu / bỏ lưu, có snackbar). Hai nút **"Bộ sưu tập"** và **"Thêm vào chuyến đi"**. Chỉ hiện với địa điểm published; khách bấm sẽ được chuyển tới đăng nhập |
| `/reviews/:id` (bổ sung) | Nút 🔖 lưu review, cuối hàng lượt thích |
| Sheet "Lưu vào bộ sưu tập" | Danh sách checkbox (bật/tắt ngay) + "Tạo bộ sưu tập mới" (tạo xong tự thêm địa điểm vào) |
| Sheet "Thêm vào chuyến đi" | Chọn chuyến đi → chọn **Ngày N (ngày tháng)** hoặc "Chưa xếp lịch". Có lối "Tạo chuyến đi mới" |
| `/collections/:id` | Mô tả, số địa điểm, công khai/riêng tư, thẻ địa điểm + ghi chú. Chủ có thể bỏ địa điểm, sửa (tên, mô tả, công khai) và xoá |
| `/trips/new`, `/trips/:id/edit` (`TripEditorScreen`) | Tên, điểm đến, chọn khoảng ngày (tối đa 30 ngày, báo ngay khi quá), ghi chú, công khai. Khi sửa có cảnh báo rút ngắn → "Chưa xếp lịch". Tạo xong mở thẳng chi tiết |
| `/trips/:id` (`TripDetailScreen`) | Xem mục chi tiết bên dưới |

**Chi tiết chuyến đi (`TripDetailScreen`)**
- Phần đầu: điểm đến · khoảng ngày · số ngày · công khai/riêng tư, cùng ghi chú.
- Mỗi **ngày** là một mục có điểm dừng được đánh số. Cuối cùng là mục **"Chưa xếp lịch"**.
- Chủ chuyến đi:
  - nút "Thêm" ở mỗi ngày (chọn địa điểm bằng place picker);
  - **nhấn giữ rồi kéo** để sắp xếp trong ngày;
  - menu điểm dừng: chuyển sang ngày khác, ghi chú, bỏ khỏi chuyến đi;
  - menu chuyến đi: sửa thông tin, xoá.
- **Bản đồ:** nút 🗺 chuyển sang bản đồ với marker theo chip *Tất cả / Ngày N*. Chạm marker để mở địa điểm.
- **Chia sẻ:** nút chia sẻ mở hộp chia sẻ hệ thống với lịch trình dạng văn bản (`buildTripShareText`).
- Người khác xem chuyến đi công khai ở chế độ **chỉ đọc** (không có nút Thêm hay menu), vẫn xem bản đồ và chia sẻ được.

Tất cả route chi tiết nằm ở **gốc** (ngoài `StatefulShellRoute`), theo quy tắc trong `foundation.md`. `/trips/new` được khai báo trước `/trips/:id`.

## State
| Provider | Kiểu |
|---|---|
| `savedPlacesProvider`, `savedReviewsProvider` | `PagedNotifier` (cursor) |
| `myCollectionsProvider`, `myTripsProvider` | `FutureProvider.autoDispose` |
| `collectionProvider(id)` | `AsyncNotifier`: `edit`, `removePlace`, `delete` |
| `tripProvider(id)` | `AsyncNotifier`: `addStop`, `moveStop`, `editNote`, `removeStop`, `reorder`, `save`, `delete` |
| `shareServiceProvider` | `ShareService` |

- Mọi thao tác sửa chuyến đi **thay state bằng `TripDetail` server trả về**, nên client không tự tính lại ngày.
- `reorder` cập nhật **lạc quan** (danh sách đổi ngay), và hoàn tác nếu API lỗi.
- `setPlaceSaved(ref, id, saved)` gọi API rồi làm mới `placeDetailProvider(id)` và danh sách đã lưu. Review dùng `ReviewController.markSaved`.

## API dùng
Xem `backend/docs/saved-collections-trips.md`. `PlaceDetail.savedByMe` và `Review.savedByMe` mặc định là `false` nếu server không trả về. `ApiClient` thêm `put` / `putNoContent`.

## Validation (UX)
- Tên bộ sưu tập và tên chuyến đi bắt buộc; có giới hạn ký tự giống backend.
- Bắt buộc chọn ngày, tối đa 30 ngày.
- Lỗi server hiển thị theo mã trong `error_messages.dart` (`TRIP_TOO_LONG`, `COLLECTION_LIMIT`, `INVALID_ORDER`…).

## Test
| File | Nội dung |
|---|---|
| `test/features/saved/saved_screens_test.dart` (5) | Khách thấy lời mời đăng nhập; 4 tab (địa điểm đã lưu, bộ sưu tập trống, danh sách chuyến đi); trạng thái trống; chi tiết bộ sưu tập (ghi chú, chủ bỏ địa điểm); không tìm thấy → lỗi |
| `test/features/trips/trip_screens_test.dart` (6) | Nội dung chia sẻ (thứ tự ngày, ghi chú, chưa xếp lịch); chủ thấy các ngày, **chuyển điểm dừng sang ngày 2**, chia sẻ; chuyến đi công khai của người khác chỉ đọc; bản đồ theo ngày; lỗi không tìm thấy; form bắt buộc tên và ngày |
| `test/features/places/place_detail_screen_test.dart` (+2) | Người đã đăng nhập lưu địa điểm (gọi API + snackbar) và thấy 2 nút kế hoạch; địa điểm pending không có các nút này |
| `integration_test/app_e2e_test.dart` (bước 15–18) | Xem `testing.md` |

Kết quả gần nhất: xem `testing.md` → Phase 4.

## Giới hạn / chưa hoàn thành
- Hộp chọn ngày dùng bản địa hoá mặc định của Material (**tiếng Anh**), vì app chưa cấu hình `flutter_localizations` / locale `vi`. Áp dụng cho mọi date picker trong app.
- Chia sẻ chuyến đi là **văn bản**, chưa có link mở app hoặc trang web công khai.
- Chưa xem bộ sưu tập / chuyến đi công khai từ hồ sơ người khác (API `users/:id/collections|trips` đã có, UI chưa làm).
- Chưa kéo thả điểm dừng **giữa các ngày** (dùng menu "Chuyển sang ngày khác").
- Chưa sửa ghi chú địa điểm trong bộ sưu tập từ UI (API có).

## Gợi ý lịch trình (05/12/2026)
- Lối vào: thẻ "Gợi ý lịch trình" đầu tab Đã lưu → Chuyến đi. Route `/trips/suggest` (`TripSuggestScreen`).
- Chọn thành phố (`citiesProvider`), số ngày 1–14, ngày khởi hành, tối đa 5 sở thích (tag) → `tripSuggestionProvider` gọi `GET /trip-suggestions`. Kết quả hiện theo ngày và khung (Buổi sáng / Bữa trưa / Buổi chiều / Buổi tối). Nếu thiếu địa điểm, app báo số ngày đủ dữ liệu.
- "Lưu thành chuyến đi" tạo chuyến "<Thành phố> N ngày" kèm toàn bộ điểm dừng trong một request (`TripDraft.stops`), rồi mở chi tiết chuyến đi. Khách được chuyển sang đăng nhập.
- Test: `test/features/trips/trip_suggest_screen_test.dart` (4: bắt buộc chọn thành phố, hiển thị + lưu, khách phải đăng nhập, trạng thái trống / lỗi, parse JSON) và `saved_screens_test.dart` (thẻ chỉ có ở tab Chuyến đi). E2E bước 19.
