# AGENTS.md — mobile (Flutter)

Bổ sung cho `../AGENTS.md` (bắt buộc đọc trước). Chỉ chứa quy tắc riêng của mobile.

## 1. Kiến trúc feature-first

```
mobile/lib/
├── main.dart                 # ProviderScope + LocalGoApp
├── app/
│   ├── app.dart              # MaterialApp.router, theme
│   ├── router/               # app_router.dart (GoRouter), app_routes.dart (path constants)
│   └── shell/main_shell.dart # bottom navigation 5 tab
├── core/                     # dùng chung, KHÔNG chứa nghiệp vụ feature
│   ├── config/               # AppConfig (--dart-define)
│   ├── network/              # ApiClient, ApiException
│   ├── theme/                # app_tokens.dart (màu/spacing/radius), app_theme.dart
│   └── widgets/              # component dùng ≥ 2 feature (EmptyStateView, ErrorStateView…)
└── features/<feature>/
    ├── data/                 # *_repository.dart, models (fromJson/toJson) — gọi ApiClient
    ├── application/          # Riverpod providers/notifiers (state + use-case logic)
    └── presentation/         # screens/, widgets/ — chỉ UI
```

Quy tắc phụ thuộc: `presentation → application → data → core`. Không đi ngược.
Giữa các feature: được import **model** (`data/*` model), **provider công khai** (`application/*`) và widget đặt trong `presentation/widgets/` của feature khác (vd. Explore dùng `PlaceListView` của places, Profile dùng `currentUserProvider` của auth). Không import screen hay widget private (`_X`) của feature khác. Thứ dùng ≥ 3 feature → chuyển lên `core/`.

Không thêm tầng `domain/` (entity + repository interface) trừ khi thực sự cần thay thế implementation. Model trong `data/` là đủ cho MVP.

## 2. Naming

- File: `snake_case.dart`. Class: `PascalCase`. Biến/hàm: `camelCase`.
- Screen: `PlaceDetailScreen` (`place_detail_screen.dart`). Repository: `PlacesRepository`. Provider: `placesRepositoryProvider`, `placeDetailProvider`.
- Model khớp tên DTO backend (`PlaceResponse` → `Place`).

## 3. State management — Riverpod

- `flutter_riverpod` 3.x (không dùng codegen cho tới khi có lý do). Family notifier nhận tham số qua constructor (`AsyncNotifierProvider.family(Controller.new)`); tham số family phải so sánh theo giá trị (`==`/`hashCode`).
- Không ghi state provider trong `build` của widget (dùng `addPostFrameCallback` nếu cần kích hoạt từ build).
- Repository expose qua `Provider`. Dữ liệu async: `FutureProvider`/`AsyncNotifierProvider` (`.family` theo id). UI dùng `AsyncValue.when` để render loading / error / data.
- Không gọi repository trực tiếp từ widget; widget chỉ `ref.watch`/`ref.read` provider.
- Không giữ state nghiệp vụ trong `StatefulWidget` (chỉ state UI thuần: animation, controller form).

## 4. Routing — go_router

- Path đặt trong `AppRoutes`. Không viết literal path rải rác.
- 5 tab là `StatefulShellRoute.indexedStack` (mỗi tab giữ stack riêng). Route con khai báo trong branch của tab.
- Route cần đăng nhập: chặn bằng `redirect` dựa trên auth state — đây chỉ là UX, backend vẫn phải kiểm tra quyền.
- **go_router không đánh giá lại redirect cho route được `push`** (chỉ theo vị trí gốc). Màn hình mở bằng `push` mà cần rời đi khi state đổi (vd. login thành công) phải tự `context.go(...)`.
- Duyệt nội dung không yêu cầu đăng nhập; tab cần tài khoản hiện `SignInPrompt` thay vì redirect.
- Deep link dùng path ổn định: `/places/:id`, `/reviews/:id`, `/users/:id`, `/trips/:id`.
- **Màn chi tiết đặt ở cấp gốc** (ngoài `StatefulShellRoute`), không lồng trong nhánh tab: `push` một route thuộc nhánh tab từ một route cấp gốc làm Navigator crash (trùng key). Route trong nhánh tab chỉ dành cho màn thuộc riêng tab đó (vd. `/explore/search`, `/profile/edit`).
- Danh sách phân trang mới: kế thừa `PagedNotifier<T>` + hiển thị bằng `PagedListView<T>` (đừng viết lại logic phân trang).

## 5. Networking

- Mọi HTTP qua `ApiClient` (`apiClientProvider`). Không dùng `Dio`/`http` trong feature.
- `ApiClient` tự bỏ envelope `{ data }` và ném `ApiException` (có `code`, `statusCode`, `details`, `requestId`).
- Xử lý lỗi theo `ApiException.code`; hiển thị message thân thiện, không hiển thị lỗi thô.
- Base URL qua `--dart-define=API_BASE_URL=...` (mặc định dev: `http://10.0.2.2:3000/api/v1` Android, `http://localhost:3000/api/v1` iOS).
- Token: `TokenStore` (`flutter_secure_storage`); `ApiClient` tự gắn header và refresh **single-flight** khi `401 TOKEN_EXPIRED`. Request không cần token (login, refresh…) truyền `skipAuth: true`.
- List phân trang: `ApiClient.getPage` → `Paged<T>`; state theo mẫu `PlaceListController` (items + nextCursor + loadingMore + loadMoreError).
- URL media từ API có thể tương đối → luôn hiển thị qua `AppNetworkImage` (tự resolve).
- Bản đồ: feature chỉ dùng `AppMapConfig`/`GeoPoint` (`core/map/`) và `appMapBuilderProvider`; **không import `flutter_map`/`latlong2` ngoài `core/map/flutter_map_view.dart`**. Vị trí: chỉ qua `LocationService`/`userLocationProvider`; `geolocator` chỉ trong `core/location/`.
- Quyền vị trí: chỉ gọi `locate()` khi người dùng chủ động yêu cầu; mọi chỗ khác dùng `refreshIfPermitted()` (không hỏi quyền).
- Test widget có bản đồ: dùng `FakeMap` / `FakeLocationService` qua `testOverrides(map:, location:)` — không tải tile mạng.

## 6. UI/UX & Design System

- Chỉ dùng token trong `core/theme/app_tokens.dart` và `Theme.of(context)`. Không hard-code màu, spacing, radius trong feature.
- Mỗi màn hình có đủ: loading (skeleton cho list/card), empty state, error state (có "Thử lại"), pull-to-refresh + infinite scroll cho danh sách.
- Ảnh mạng luôn có placeholder loading + error.
- Nội dung tài trợ phải có nhãn "Được tài trợ" dùng `AppColors.sponsored`.
- Accessibility: `Semantics`/`tooltip` cho icon button, vùng chạm ≥ 48dp, hỗ trợ text scale, độ tương phản đủ.
- Chỉ xin quyền (vị trí, camera, ảnh) **ngay lúc** dùng tính năng; luôn có đường đi khi người dùng từ chối.
- Chuỗi UI hiện là tiếng Việt hard-code; chuyển sang `flutter gen-l10n` khi bắt đầu hỗ trợ đa ngôn ngữ.
- Thông báo lỗi cho người dùng luôn qua `friendlyError(error)`; thêm mã lỗi backend mới thì thêm câu tiếng Việt vào `core/network/error_messages.dart`.

## 7. Error handling

- Repository ném `ApiException`; provider để Riverpod giữ lỗi trong `AsyncError`; UI render `ErrorStateView`.
- Lỗi 401 → xử lý tập trung (refresh/đăng xuất), không xử lý lẻ từng màn hình.
- Không `print`; dùng `debugPrint`/`dart:developer log` và không log token/dữ liệu cá nhân.

## 8. Test

- Unit test: model parse, repository (fake `HttpClientAdapter` như `test/core/network/api_client_test.dart`), notifier.
- Widget test: màn hình chính, các state loading/empty/error, điều hướng.
- Override provider trong test bằng `ProviderScope(overrides: [...])` — dùng sẵn `testOverrides()` và fake trong `test/helpers/fakes.dart`; không gọi network thật.
- Widget test gọi `usePhoneScreen(tester)` (360×800dp) — viewport mặc định 800×600 làm phần tử ngoài màn hình.
- Cấu trúc `test/` mirror `lib/`.
- **Checklist bắt buộc trước khi báo xong một tính năng mobile** (xem root `AGENTS.md` §7):
  1. `dart format lib test integration_test && flutter analyze` sạch.
  2. Widget test cho màn hình mới (loading / empty / error / data) + `flutter test` pass toàn bộ.
  3. Luồng người dùng mới/đổi ⇒ cập nhật và chạy E2E trên emulator, pass (backend gửi mail qua Mailpit khi chạy E2E).
  4. Chạy app trên emulator, tự thao tác luồng vừa làm, chụp màn hình xác nhận.
  5. Chạm native/config/plugin ⇒ `flutter build apk --debug` và `flutter build ios --debug --no-codesign`.
  6. Cập nhật mục **Test** trong `docs/<feature>.md` (và `docs/testing.md` nếu đổi E2E).
- E2E: `integration_test/app_e2e_test.dart` chạy trên emulator với backend thật (xem `docs/testing.md`). Feature mới có luồng người dùng chính ⇒ bổ sung bước vào E2E. Selector phải duy nhất (vd. `find.widgetWithText(FilterChip, …)` thay vì `find.text` khi chữ trùng ở nhiều nơi).

## 9. Performance

- `const` widget khi có thể; list dài dùng `ListView.builder`/`SliverList`.
- Ảnh: request kích thước phù hợp, cache; không decode ảnh gốc full-size cho thumbnail.
- Phân trang theo cursor từ backend; không tải toàn bộ danh sách.
- Tránh `ref.watch` provider lớn ở widget gốc; dùng `select` khi chỉ cần một phần.

## 10. Docs mobile

Sau mỗi feature: tạo/cập nhật `mobile/docs/<feature>.md` (màn hình, route, state/provider, API dùng, model, test, giới hạn) + index `mobile/docs/README.md`.
