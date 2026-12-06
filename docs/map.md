# Map Discovery (Phase 3)

## Mục đích
Tab Bản đồ: bản đồ toàn màn hình với marker theo vùng đang xem, tìm theo thành phố, lọc danh mục/tag, "Vị trí của tôi", xem nhanh địa điểm, danh sách gần nhất theo khoảng cách; bản đồ nhỏ + chỉ đường trong chi tiết địa điểm.

## Kiến trúc — tách nhà cung cấp bản đồ
| File | Vai trò |
|---|---|
| `core/map/geo.dart` | `GeoPoint`, `GeoBounds`, `distanceMeters` (cùng công thức backend), `formatDistance` ("350 m", "1,2 km") |
| `core/map/app_map.dart` | `AppMapConfig`, `AppMapMarker`, `AppMapController` (di chuyển camera), `appMapBuilderProvider` |
| `core/map/flutter_map_view.dart` | **File duy nhất** dùng SDK bản đồ (`flutter_map` + `latlong2`) |
| `core/location/location_service.dart` | `LocationService` (chỉ `geolocator` ở đây), `userLocationProvider` |

Feature chỉ dùng `AppMapConfig` / `GeoPoint`. Đổi nhà cung cấp (Google Maps, Mapbox…) = viết implementation mới và đổi `appMapBuilderProvider`. Test override provider bằng bản đồ giả (`FakeMap`).

**Tile:** mặc định OpenStreetMap (`https://tile.openstreetmap.org/{z}/{x}/{y}.png`), cấu hình bằng `--dart-define=MAP_TILE_URL=…` và `MAP_ATTRIBUTION=…`. flutter_map in cảnh báo: **tile OSM công cộng không dùng được cho production** (OSM Tile Usage Policy) — trước khi phát hành phải chuyển sang nhà cung cấp tile có key. Có hiển thị attribution bắt buộc.

## Quyền vị trí
- **Không bao giờ hỏi quyền khi mở bản đồ.** Mở tab chỉ dùng vị trí nếu quyền đã được cấp trước đó (`lastKnownIfPermitted`).
- Chỉ hỏi khi bấm **"Vị trí của tôi"**. Kết quả:
  - cấp quyền → camera tới vị trí, hiện chấm vị trí;
  - từ chối → thông báo, vẫn dùng bản đồ / tìm thành phố bình thường;
  - từ chối vĩnh viễn → nút "Mở cài đặt";
  - GPS tắt → nhắc bật dịch vụ vị trí.
- Android: `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`. iOS: `NSLocationWhenInUseUsageDescription`.

## Màn hình
| Route | Nội dung |
|---|---|
| `/map` (`MapScreen`) | Ô "Tìm thành phố, khu vực…" (sheet danh sách thành phố, lọc không dấu), nút Bộ lọc (tag — phải có tất cả, bán kính danh sách 1/3/5/10/20 km, có badge số bộ lọc), chip danh mục, thanh tải / "Không có địa điểm trong khu vực này", marker theo danh mục (marker đang chọn màu nổi + phóng to), thẻ xem nhanh (ảnh, tên, danh mục, ★, khoảng cách tới bạn) → chi tiết; nút "Vị trí của tôi" và "Danh sách / Bản đồ" nằm **ngay trên thẻ xem nhanh** |
| Chế độ Danh sách | "Gần bạn" (nếu đã có vị trí) hoặc "Gần tâm bản đồ" · trong N km; thẻ địa điểm có khoảng cách; kéo làm mới; trống → gợi ý tăng bán kính |
| `/places/:id` (bổ sung) | Bản đồ nhỏ (không tương tác) có marker + vị trí của bạn, "Cách bạn …" (chỉ khi đã biết vị trí, không hỏi quyền tại đây), "Chỉ đường" (mở Google Maps / ứng dụng bản đồ) |

## State
| Provider | Kiểu |
|---|---|
| `mapFilterProvider` | `Notifier<MapFilter>` (`categoryId`, `tagIds`, `radiusKm`) |
| `mapBoundsProvider` | `Notifier<GeoBounds?>` — cập nhật khi camera dừng (debounce 400 ms) |
| `mapPlacesProvider` | `FutureProvider` → `GET /places/in-bounds` theo bounds + bộ lọc |
| `selectedMapPlaceProvider` | `Notifier<String?>` — marker đang chọn |
| `listReferencePointProvider` | vị trí người dùng nếu có, ngược lại tâm bản đồ |
| `nearbyListProvider` | `FutureProvider` → `GET /places/nearby` |
| `citiesProvider` | `FutureProvider` → `GET /places/cities` |
| `userLocationProvider` | `Notifier<GeoPoint?>` (`refreshIfPermitted()` im lặng, `locate()` hỏi quyền) |

## Test
| File | Nội dung |
|---|---|
| `test/features/map/map_screen_test.dart` (9) | mở bản đồ **không hỏi quyền**; marker theo vùng + chạm → thẻ xem nhanh; chip danh mục lọc; từ chối quyền → giải thích + vẫn dùng được; từ chối vĩnh viễn → mở cài đặt; cấp quyền → camera tới vị trí; tìm thành phố (không dấu) → camera tới tâm; chế độ danh sách có khoảng cách; **nút không che bộ lọc khi thẻ xem nhanh mở (hồi quy)** |
| `test/core/map/geo_test.dart` (4) | khoảng cách khớp backend, định dạng khoảng cách, tâm/bán kính khung, bỏ dấu tiếng Việt |
| `integration_test/app_e2e_test.dart` (bước 13–14) | Trên emulator, tile + marker thật: chọn thành phố → chạm marker → thẻ xem nhanh → chi tiết ("Chỉ đường") → chế độ danh sách có khoảng cách |

Bug phát hiện khi test Phase 3 (đã sửa): ô tìm kiếm tràn chữ; thẻ xem nhanh cao cố định bị tràn khi chữ lớn; **nút nổi nhảy lên góc trên che nút Bộ lọc khi mở thẻ xem nhanh** (thấy khi chạy thật, có test hồi quy).

## Ghi chú môi trường dev
- Emulator trên máy dev từng **không phân giải được DNS** (có IP, không có tên miền) ⇒ tile bản đồ trống, nhưng API vẫn chạy (dùng IP `10.0.2.2`). Khắc phục: chạy emulator với `-dns-server 8.8.8.8,1.1.1.1`.
- Emulator hết bộ nhớ trong (không cài được APK debug): `adb shell pm uninstall-system-updates` gỡ các bản cập nhật app hệ thống Google do Play Store tải về (đã giải phóng ~4 GB trên máy dev).
- Đặt vị trí giả lập: `adb emu geo fix <lng> <lat>` (vd. `108.2277 16.0611` — Cầu Rồng).

## Giới hạn / chưa hoàn thành
- Chưa gom cụm marker (clustering); vùng xem rộng chỉ hiện tối đa 200 địa điểm.
- Chưa có tìm địa chỉ tự do / geocoding; "khu vực" mới ở mức thành phố đã có địa điểm.
- Explore chưa có mục "Gần bạn" riêng (dùng tab Bản đồ → Danh sách).
- Chưa chọn vị trí trên bản đồ để đề xuất địa điểm mới (màn hình gửi địa điểm vẫn chưa có).
