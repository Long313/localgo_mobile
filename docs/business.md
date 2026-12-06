# Business Platform (Phase 5)

## Mục đích
Khu vực cho chủ địa điểm: gửi yêu cầu xác minh, xem thống kê, sửa thông tin, trả lời review, đăng ký quảng bá. Phía người dùng thường: badge "Doanh nghiệp đã xác minh", khối "Phản hồi từ chủ địa điểm" dưới review, mục "Gợi ý nổi bật" có nhãn **"Được tài trợ"** ở Khám phá.

Phân quyền thực thi ở backend (xem `backend/docs/business.md`). Việc mobile ẩn/hiện nút chỉ là UX.

## Màn hình & route
| Route | Màn hình | Ghi chú |
|---|---|---|
| `/places/:id/claim?name=` | `ClaimPlaceScreen` | Form: tên doanh nghiệp (điền sẵn tên địa điểm), vai trò, SĐT doanh nghiệp, ghi chú. Gửi xong → `pushReplacement('/business')` |
| `/business` | `BusinessHomeScreen` | "Địa điểm của tôi" (số review chưa trả lời, nhãn tài trợ nếu đang chạy) + "Yêu cầu xác minh" (trạng thái, phản hồi của LocalGo, rút yêu cầu) |
| `/business/places/:id` | `ManagedPlaceScreen` | Chọn kỳ 7/30/90 ngày; ô số liệu (lượt xem, lượt lưu mới, review mới, điểm TB); biểu đồ cột lượt xem theo ngày (vẽ bằng widget, không thêm thư viện); phân bố sao; lối vào các màn quản lý |
| `/business/places/:id/edit` | `EditManagedPlaceScreen` | Giới thiệu, SĐT, website, mức giá, giờ mở cửa (1 khung/ngày). Chỉ gửi `hours` khi người dùng đổi giờ; ô để trống gửi `null` |
| `/business/places/:id/reviews` | `BusinessReviewsScreen` | Chip "Chưa trả lời" / "Tất cả"; trả lời / sửa / xoá phản hồi qua bottom sheet; "Báo cáo" review. Không có thao tác ẩn/xoá review |
| `/business/places/:id/promotions` | `PromotionsScreen` | Giải thích quảng bá, danh sách chiến dịch (Chờ duyệt / Chờ thanh toán / Đang chạy / Đã duyệt / Bị từ chối / Đã huỷ), đăng ký (chọn gói có giá + ngày bắt đầu, tối đa +60 ngày), **thanh toán** (nút "Thanh toán 99.000 ₫" mở trang PayOS ngoài app qua `urlOpenerProvider`; khi app quay lại foreground tự kiểm tra trạng thái; nút "Đã thanh toán? Kiểm tra lại"), huỷ / dừng (cảnh báo không hoàn tiền nếu đã trả) |

Tất cả là route cấp gốc (ngoài tab shell). Redirect: khách vào `/business…` hoặc `…/claim` → `/login`.

Lối vào:
- **Cá nhân** → "Doanh nghiệp".
- **Chi tiết địa điểm**: nếu `managedByMe` → nút "Quản lý địa điểm" và ẩn "Viết review" (backend chặn `REVIEW_OWN_PLACE`); nếu chưa có doanh nghiệp quản lý và địa điểm published → "Bạn là chủ địa điểm này?" (khách → đăng nhập, chưa xác thực email → xác thực).
- **Khám phá / Địa điểm**: `SponsoredPlacesStrip` giữa danh mục và "Mới cập nhật"; ẩn hoàn toàn khi không có chiến dịch hoặc lỗi (nội dung tài trợ không thiết yếu). Kéo để làm mới cũng tải lại mục này.

## State (Riverpod) — `features/business/application/business_providers.dart`
| Provider | Kiểu |
|---|---|
| `myClaimsProvider`, `managedPlacesProvider`, `promotionPackagesProvider`, `sponsoredPlacesProvider` | `FutureProvider.autoDispose` |
| `placeAnalyticsProvider((placeId, days))` | `FutureProvider.autoDispose.family` (key là record) |
| `placePromotionsProvider(placeId)` | `FutureProvider.autoDispose.family` |
| `businessReviewsProvider((placeId, unrepliedOnly))` | `BusinessReviewsController extends PagedNotifier<Review>`; `reply` (ở chế độ "Chưa trả lời" thì gỡ review khỏi danh sách), `deleteReply` |

Hàm thao tác: `submitClaim`, `cancelClaim`, `updateManagedPlace` (invalidate `placeDetailProvider`), `requestPromotion`, `cancelPromotion`. Sau khi trả lời, invalidate `reviewProvider`, `placeReviewPreviewProvider`, `managedPlacesProvider`, analytics.

## API dùng (`BusinessRepository`)
`POST /business-claims`, `GET /business-claims/mine`, `DELETE /business-claims/:id`, `GET /business-places`, `GET /business-places/:id/analytics?days=`, `PATCH /places/:id`, `GET /places/:id/reviews?unreplied=true`, `PUT|DELETE /reviews/:id/reply`, `GET /promotion-packages`, `GET|POST /business-places/:id/promotions`, `DELETE /promotions/:id`, `GET /sponsored-places`.

## Model
`business_models.dart`: `BusinessClaim`, `ClaimDraft`, `ManagedPlace`, `PlaceAnalytics` (+ `DailyStat`, `ratingDistribution: Map<int,int>`), `PromotionPackage`, `Promotion` (`canCancel(today)` khớp rule backend), `SponsoredPlace`, `PlaceEditDraft`.
Thay đổi model có sẵn: `Review.ownerReply` (`OwnerReply`), `PlaceDetail.isVerifiedBusiness` / `managedByMe`.

Widget dùng chung: `reviews/presentation/widgets/owner_reply_box.dart` (trong `ReviewCard` và chi tiết review), `business/presentation/widgets/sponsored_label.dart` (màu `AppColors.sponsored`), `status_chip.dart`.

Mã lỗi mới trong `core/network/error_messages.dart`: `PLACE_EDIT_FORBIDDEN`, `PLACE_ALREADY_MANAGED`, `CLAIM_*`, `MANAGER_NOT_FOUND`, `REVIEW_OWN_PLACE`, `REPLY_*`, `INVALID_PROMOTION_*`, `PROMOTION_*`, `DUPLICATE_MEDIA`.

## Test
- Thanh toán (`business_screens_test.dart`): giá gói hiển thị; chiến dịch chờ thanh toán → mở đúng `checkoutUrl` → quay lại app (lifecycle resumed) → kiểm tra, báo đã nhận, chuyển "Đang chạy"; "Kiểm tra lại" khi chưa có giao dịch; không mở được trang thanh toán.
- `test/features/business/business_models_test.dart` (6): parse claim/managed place/sponsored/analytics, `canCancel`, `PlaceEditDraft.toJson` (gửi `null` khi trống, `hours` chỉ khi đổi), `OwnerReply`, cờ business của `PlaceDetail`.
- `test/features/business/business_screens_test.dart` (23): Business home (skeleton, empty, error + thử lại, dữ liệu + rút yêu cầu + mở dashboard); form xác minh (validate, gửi, lỗi server); dashboard (số liệu, đổi kỳ, kỳ trống, lỗi); hộp thư review (trả lời → rời danh sách, tab Tất cả + xoá phản hồi, lỗi); quảng bá (trống → đăng ký, danh sách + dừng, lỗi); sửa thông tin (lưu, chỉ gửi giờ khi đổi, validate website); mục tài trợ (có nhãn, ẩn khi lỗi); chi tiết địa điểm (CTA xác minh, badge + nút quản lý + ẩn "Viết review", địa điểm của người khác không có CTA); `ReviewCard` hiển thị phản hồi.
- Test bắt được 2 lỗi tràn layout ở màn 360dp (hàng tiêu đề "Gợi ý nổi bật", nhãn ngày của biểu đồ) và một `semanticsValue` không hợp lệ của `LinearProgressIndicator`; đã sửa.
- E2E: bước 19–24 trong `integration_test/app_e2e_test.dart` (xem `testing.md`).
- Lần chạy gần nhất: xem `testing.md` → "Kết quả gần nhất".

## Giới hạn / chưa hoàn thành
- Chưa sửa ảnh gallery, tên, vị trí, danh mục trên mobile (backend cho phép người quản lý; UI chưa làm).
- Trình sửa giờ chỉ có 1 khung giờ/ngày; nếu địa điểm đang có nhiều khung/ngày và người dùng đổi giờ, mỗi ngày còn 1 khung (có cảnh báo).
- "Hôm nay" trong date picker theo giờ thiết bị; backend kiểm tra theo giờ Việt Nam.
- Thanh toán mở trang PayOS bên ngoài (chưa hiện QR trong app); không có màn quản trị (admin dùng Swagger).
- Cần xác nhận chính sách App Store về thanh toán ngoài IAP cho gói quảng bá trước khi phát hành iOS.
