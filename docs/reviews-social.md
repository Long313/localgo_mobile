# Reviews, Feed & Social (Phase 2)

## Mục đích
Viết / xem / sửa / xoá review (sao, nội dung, ảnh, tag trải nghiệm), like, bình luận, báo cáo; bảng tin cộng đồng và bảng tin người đang theo dõi; hồ sơ công khai, follow, reviewer nổi bật.

## Màn hình & route
| Route | Screen | Nội dung |
|---|---|---|
| `/explore` | `ExploreScreen` | 3 tab: **Địa điểm** · **Bảng tin** (xếp hạng theo giá trị + "Reviewer nổi bật") · **Đang theo dõi** (khách → `SignInPrompt`) |
| `/reviews/new?placeId=&placeName=` | `ReviewEditorScreen` | Chọn địa điểm (sheet tìm kiếm) nếu chưa có, sao 1–5, tiêu đề, nội dung (≥ 20 ký tự), ngày ghé thăm, ảnh (≤ 10, upload ngay khi chọn, thử lại khi lỗi), tag theo nhóm |
| `/reviews/:id` | `ReviewDetailScreen` | Tác giả + huy hiệu Local Expert, địa điểm, sao, ngày ghé thăm, "đã chỉnh sửa", ảnh, tag, like (lạc quan), bình luận (cũ → mới) + ô nhập, menu Sửa/Xoá/Báo cáo |
| `/reviews/:id/edit` | `ReviewEditorScreen(reviewId)` | Sửa review của mình |
| `/places/:id` | `PlaceDetailScreen` | (+Phase 2) điểm trung bình + số review, tag kèm số lượng, 3 review mới nhất, "Viết review", "Xem tất cả" |
| `/places/:id/reviews?name=` | `PlaceReviewsScreen` | Tất cả review của địa điểm |
| `/users/:id` | `UserProfileScreen` | Avatar, tên, Local Expert · thành phố, giới thiệu, thống kê (review, người theo dõi, đang theo dõi, điểm đóng góp), nút Theo dõi, danh sách review, báo cáo người dùng |
| `/users/:id/followers` · `/following` | `ConnectionsScreen` | Danh sách người dùng |
| `/create` | `CreateScreen` | "Viết review" (hoặc "Xác thực email" / mời đăng nhập) |
| `/explore/search` | `SearchScreen` | (+Phase 2) lọc theo nhiều tag trải nghiệm |

**Routing:** mọi màn chi tiết (`/places/:id`, `/reviews/:id`, `/users/:id`) nằm ở **cấp gốc**, ngoài shell 5 tab. Trước đây chi tiết địa điểm là `/explore/places/:id` (trong nhánh tab) ⇒ đi từ chi tiết review (cấp gốc) sang địa điểm làm Navigator **crash** (`keyReservation.contains(key)`) — phát hiện khi chạy thử trên emulator, đã sửa và có test hồi quy.

Chặn khi chưa đăng nhập (UX; backend vẫn kiểm tra): `/reviews/new`, `/reviews/:id/edit` → `/login`. Like/bình luận khi chưa đăng nhập → mở Đăng nhập; chưa xác thực email → mở Xác thực.

## State management
| Provider | Kiểu | Ghi chú |
|---|---|---|
| `reviewProvider(id)` | `AsyncNotifier<Review>` family | `toggleLike()` lạc quan, hoàn tác + báo lỗi nếu API lỗi; `adjustCommentCount()` |
| `feedProvider(tab)` | `PagedNotifier<Review>` family | `explore` / `following` |
| `placeReviewsProvider(placeId)`, `userReviewsProvider(userId)` | `PagedNotifier<Review>` | |
| `placeReviewPreviewProvider(placeId)` | `FutureProvider` | 3 review cho trang địa điểm |
| `commentsProvider(reviewId)` | `PagedNotifier<Comment>` | `add()` (nối vào cuối khi đã tải hết), `remove()` |
| `publicProfileProvider(userId)` | `AsyncNotifier<PublicProfile>` | `toggleFollow()` lạc quan |
| `connectionsProvider((userId, side))` | `PagedNotifier<UserSummary>` | |
| `topReviewersProvider`, `tagsProvider` | `FutureProvider` | |

Danh sách phân trang dùng chung `core/utils/paged.dart` (`PagedState`, `PagedNotifier`) và `core/widgets/paged_list_view.dart` (skeleton / rỗng / lỗi + thử lại / kéo làm mới / tải thêm / lỗi tải thêm). Danh sách địa điểm Phase 1 đã chuyển sang dùng chung.

## Dữ liệu & API
Model: `features/reviews/data/review_models.dart` (`Review`, `PlaceRef`, `Comment`, `ReviewDraft`, `ReportReason`), `features/social/data/social_models.dart` (`PublicProfile`, `UserStats`, `TopReviewer`), dùng chung `core/models/tag.dart`, `core/models/user_summary.dart`.
Repository: `ReviewsRepository`, `SocialRepository`, `core/network/media_repository.dart` (upload ảnh — dùng cho avatar và review).
API: `backend/docs/reviews.md`, `backend/docs/social.md`. Mã lỗi mới đã có câu tiếng Việt trong `core/network/error_messages.dart`.

## UI
- Widget: `ReviewCard` (+ skeleton), `AuthorRow` + `LocalExpertBadge`, `TagChips`, `core/widgets/star_rating.dart` (`StarRating`, `StarRatingInput`), `core/widgets/avatar.dart` (chuyển từ profile lên core).
- Lỗi khi đăng review hiển thị **cả trên SnackBar** (thông báo ở cuối form có thể bị khuất khi bấm "Đăng" trên thanh tiêu đề).
- `AppNetworkImage` ghi log lỗi tải ảnh ở chế độ debug.
- Ảnh review: chọn bằng `image_picker` (resize ≤ 2048px, JPEG 85) — quyền thư viện ảnh chỉ hỏi khi bấm "Thêm ảnh"; server mã hoá lại và xoá EXIF/GPS.

## Test
| File | Nội dung |
|---|---|
| `test/features/reviews/review_screens_test.dart` (6) | Chi tiết: tác giả + huy hiệu, địa điểm, tag, ngày ghé thăm, mời đăng nhập để bình luận, **thanh bình luận rộng toàn màn hình (hồi quy)**; like lạc quan; like lỗi → hoàn tác + thông báo; bình luận tăng bộ đếm. Editor: kiểm tra sao + độ dài nội dung; gửi sao + nội dung + tag rồi mở trang chi tiết |
| `test/features/reviews/review_models_test.dart` (2) | Parse `ReviewDto`, draft, định dạng thời gian |
| `test/features/social/social_screens_test.dart` (1) | Hồ sơ công khai: huy hiệu, thống kê, review, follow lạc quan |
| `test/features/places/place_detail_screen_test.dart` (+1) | Điểm trung bình, tag có số lượng, review mới nhất |
| `test/app/app_shell_test.dart` (+2) | Tab Bảng tin + Reviewer nổi bật + tab Theo dõi khi chưa đăng nhập; **review → địa điểm không crash (hồi quy)** |
| `integration_test/app_e2e_test.dart` (bước 8–12) | Trên emulator với backend thật: tìm địa điểm → viết review (5 sao, nội dung, tag) → chi tiết → bình luận → hồ sơ công khai → xoá review |

Bug phát hiện khi test Phase 2 (đều đã sửa): dòng sao + ngày ghé thăm tràn; hàng thống kê hồ sơ tràn 290px; lỗi form review bị khuất; thanh bình luận không rộng toàn màn hình; **crash điều hướng review → địa điểm**.

## Giới hạn / chưa hoàn thành
- Chưa có video, chia sẻ review/địa điểm ra ngoài, lưu review (Phase 4).
- Like chỉ trên màn chi tiết (thẻ trong danh sách chỉ hiển thị số lượng).
- Ảnh trong chi tiết review chưa mở xem toàn màn hình / zoom.
- Ảnh lỗi tải (`Image.network`) không tự thử lại — một lần trên emulator ảnh bìa hiện placeholder, không tái hiện được; đã thêm log debug.
- Bình luận mới khi danh sách chưa tải hết sẽ chỉ xuất hiện khi cuộn tới cuối.
- Chưa có thông báo (Phase 6), chưa có màn quản trị (admin dùng API).
