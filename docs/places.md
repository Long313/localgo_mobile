# Explore, Search & Place Detail (Phase 1)

## Mục đích
Duyệt địa điểm đã duyệt (published) từ backend, tìm kiếm không dấu, lọc theo danh mục, xem chi tiết.

## Màn hình & route
| Route | Screen | Nội dung |
|---|---|---|
| `/explore` | `ExploreScreen` (`features/explore`) | Ô tìm kiếm (mở `/explore/search`), chip danh mục (mở search đã lọc), danh sách "Mới cập nhật" |
| `/explore/search?category=<id>` | `SearchScreen` | Gõ có debounce 350ms, chip lọc danh mục, kết quả phân trang |
| `/places/:id` (cấp gốc, từ Phase 2) | `PlaceDetailScreen` | Gallery ảnh (vuốt, đếm `1/n`), tên, danh mục, mức giá, địa chỉ, điện thoại (gọi), website (mở trình duyệt), giờ mở cửa 7 ngày (in đậm hôm nay), giới thiệu; banner nếu `pending/rejected/hidden` |

Explore và Search nằm trong nhánh tab Khám phá; chi tiết địa điểm nằm ở cấp gốc (xem lý do trong [reviews-social.md](reviews-social.md)). Phase 2 bổ sung: rating, tag, review trên trang địa điểm; lọc theo tag trong Search; rating trên thẻ địa điểm.

## State management
| Provider | Kiểu |
|---|---|
| `categoriesProvider` | `FutureProvider<List<Category>>` (cache suốt phiên) |
| `placeListProvider(PlaceQuery)` | `PagedNotifier<PlaceSummary>` family (dùng chung `core/utils/paged.dart`) → `PagedState { items, nextCursor, loadingMore, loadMoreError }`, có `refresh()` và `loadMore()`; `PlaceQuery` gồm `q`, `categoryId`, `tagIds` |
| `placeDetailProvider(id)` | `FutureProvider.autoDispose.family` |

`PlaceQuery { q, categoryId }` so sánh theo giá trị ⇒ cùng bộ lọc dùng lại cùng state.

## UI states
- **Loading:** skeleton card (`PlaceCardSkeleton`), skeleton chi tiết.
- **Empty:** "Chưa có địa điểm nào" (Explore) / "Không tìm thấy địa điểm phù hợp" (Search). Search rỗng hiện gợi ý gõ không dấu.
- **Error:** `ErrorStateView` + "Thử lại"; lỗi khi tải thêm hiện nút "Tải thêm thất bại. Thử lại" ở cuối danh sách (không tự thử lại liên tục).
- **Pull to refresh** + **infinite scroll** (tải trước khi còn 3 item; gọi sau frame để không ghi state trong build).
- Ảnh: `AppNetworkImage` (skeleton khi tải, placeholder khi lỗi, `cacheWidth` cho thumbnail). URL media tương đối được ghép với origin của API qua `mediaUrlProvider`.
- Danh mục chỉ là bộ lọc tuỳ chọn: lỗi tải danh mục thì ẩn hàng chip.
- Icon danh mục: `category_icon.dart` ánh xạ `icon` key từ backend, key lạ → icon mặc định (admin thêm danh mục không cần phát hành app).

## API sử dụng
`GET /categories`, `GET /places?q&categoryId&cursor&limit`, `GET /places/:id`. Model: `features/places/data/place_models.dart` (`Category`, `PlaceSummary`, `PlaceDetail`, `OpeningHours`). Contract: `backend/docs/places.md`.

## Nền tảng
- Android: `<queries>` cho intent `tel` và `https` (`url_launcher`, Android 11+).
- Mở link thất bại → snackbar "Không mở được liên kết".

## Test
- `test/app/app_shell_test.dart`: Explore hiển thị địa điểm từ repository; trạng thái rỗng.
- `test/features/places/place_detail_screen_test.dart`: chi tiết + giờ mở cửa (ngày không có giờ = "Đóng cửa"); banner pending; 404 → lỗi + thử lại.
- `test/features/places/place_models_test.dart`: parse `PlaceDetailDto` (null, toạ độ dạng int, URL media tương đối).
- Đã chạy thật trên Android emulator: Explore → chi tiết; search "dia diem" tìm ra "Địa điểm…".

## Giới hạn / chưa hoàn thành
- Chưa có địa điểm tương tự, Save/Share (Phase 4).
- Chưa có Featured / Trending / Hidden Gems (Suggested Reviewers đã có ở tab Bảng tin).
- Chưa có màn hình gửi đề xuất địa điểm (backend đã hỗ trợ; cần chọn vị trí trên bản đồ — làm cùng Phase 3).
- Ảnh chỉ cache trong bộ nhớ (`Image.network`), chưa cache ra đĩa.
- "Đang mở cửa" chưa tính (backend chưa lưu timezone).
