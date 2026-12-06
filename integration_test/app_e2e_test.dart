// End-to-end test: real app on a device/emulator against the real dev backend.
//
// Prerequisites (see mobile/docs/testing.md):
//   docker compose up -d            (Postgres, SeaweedFS, Mailpit)
//   cd backend && npm run start:dev
//
// Run:
//   flutter test integration_test/app_e2e_test.dart -d emulator-5554
//   or in Android Studio: open this file → ▶ next to main().
//
// Optional: --dart-define=E2E_PLACE_QUERY=<text> to also assert that searching
// for an existing published place opens its detail screen.
// Optional (Phase 5, needs E2E_PLACE_QUERY too): --dart-define=E2E_ADMIN_EMAIL=
// and E2E_ADMIN_PASSWORD= of a dev admin; the test calls the admin API to
// approve the business claim / promotion and to write a review to reply to.
//
// Creates a throwaway account e2e.<timestamp>@example.com in the dev database.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:localgo/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';

const _password = 'travel2026';
const _newPassword = 'newtravel2026';
const _placeQuery = String.fromEnvironment('E2E_PLACE_QUERY');
const _adminEmail = String.fromEnvironment('E2E_ADMIN_EMAIL');
const _adminPassword = String.fromEnvironment('E2E_ADMIN_PASSWORD');

/// Demo mode: pause (ms) after each tap/input so a person can follow along,
/// e.g. --dart-define=E2E_SLOW_MS=1200. 0 = full speed.
const _slowMs = int.fromEnvironment('E2E_SLOW_MS');

/// Mailpit's HTTP API, as seen from the device (10.0.2.2 = host on Android emulator).
String get _mailpit => defaultTargetPlatform == TargetPlatform.android
    ? 'http://10.0.2.2:8025'
    : 'http://localhost:8025';

/// Same API as the app (`--dart-define=API_BASE_URL=…`, else the dev default).
const _apiDefine = String.fromEnvironment('API_BASE_URL');
String get _api => _apiDefine.isNotEmpty
    ? _apiDefine
    : defaultTargetPlatform == TargetPlatform.android
    ? 'http://10.0.2.2:3000/api/v1'
    : 'http://localhost:3000/api/v1';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('LocalGo end-to-end: onboarding → account lifecycle → explore', (
    tester,
  ) async {
    final email = 'e2e.${DateTime.now().millisecondsSinceEpoch}@example.com';

    // Fresh install state.
    await (await SharedPreferences.getInstance()).clear();
    await const FlutterSecureStorage().deleteAll();

    await app.main();

    // 1. Onboarding (first launch) → Explore
    await tester.pumpUntil(find.text('Khám phá địa phương'));
    await tester.tapText('Bỏ qua');
    await tester.pumpUntil(find.text('Mới cập nhật'));

    // 2. Register
    await tester.tapText('Cá nhân');
    await tester.tapText('Tạo tài khoản');
    await tester.enterField('Tên hiển thị', 'E2E Tester');
    await tester.enterField('Email', email);
    await tester.enterField('Mật khẩu', _password);
    await tester.tapButton('Đăng ký');
    await tester.pumpUntil(find.text('Xác thực email'));

    // 3. Verify email with the code delivered to Mailpit
    await tester.enterField(
      'Mã xác thực',
      await _codeFromMail(email, 'xác thực'),
    );
    await tester.tapButton('Xác thực');
    await tester.pumpUntil(find.text('Đăng xuất'));
    expect(find.text('E2E Tester'), findsOneWidget);
    expect(find.text('Email chưa được xác thực'), findsNothing);

    // 4. Edit profile
    await tester.tap(find.byTooltip('Chỉnh sửa hồ sơ'));
    await tester.pumpAndSettle();
    await tester.enterField('Tên hiển thị', 'E2E Tester Mới');
    await tester.enterField('Thành phố', 'Đà Nẵng');
    await tester.tapText('Lưu');
    // Wait for the profile screen (the edit form also contains the new name).
    await tester.pumpUntil(find.text('Đăng xuất'));
    expect(find.text('E2E Tester Mới'), findsOneWidget);
    expect(find.text('Đà Nẵng'), findsOneWidget);

    // 5. Logout → wrong password → login
    await tester.tapText('Đăng xuất');
    await tester.pumpUntil(find.text('Tạo tài khoản'));
    await tester.tapButton('Đăng nhập');
    await tester.enterField('Email', email);
    await tester.enterField('Mật khẩu', 'wrongpass1');
    await tester.tapButton('Đăng nhập');
    await tester.pumpUntil(find.text('Email hoặc mật khẩu không đúng.'));
    await tester.enterField('Mật khẩu', _password);
    await tester.tapButton('Đăng nhập');
    await tester.pumpUntil(find.text('Đăng xuất'));
    expect(find.text('E2E Tester Mới'), findsOneWidget);

    // 6. Forgot password → reset with emailed code → login with new password
    await tester.tapText('Đăng xuất');
    await tester.pumpUntil(find.text('Tạo tài khoản'));
    await tester.tapButton('Đăng nhập');
    await tester.tapText('Quên mật khẩu?');
    await tester.enterField('Email', email);
    await tester.tapButton('Gửi mã');
    await tester.pumpUntil(find.text('Đặt lại mật khẩu'));
    await tester.enterField(
      'Mã xác thực',
      await _codeFromMail(email, 'Đặt lại'),
    );
    await tester.enterField('Mật khẩu mới', _newPassword);
    await tester.tapButton('Đổi mật khẩu');
    await tester.pumpUntil(find.text('Chào mừng bạn quay lại LocalGo'));
    await tester.enterField('Email', email);
    await tester.enterField('Mật khẩu', _password);
    await tester.tapButton('Đăng nhập');
    await tester.pumpUntil(find.text('Email hoặc mật khẩu không đúng.'));
    await tester.enterField('Mật khẩu', _newPassword);
    await tester.tapButton('Đăng nhập');
    await tester.pumpUntil(find.text('Đăng xuất'));
    expect(find.text('E2E Tester Mới'), findsOneWidget);

    // 7. Explore: categories load, search screen works
    await tester.tapText('Khám phá');
    final cafeChip = find.widgetWithText(FilterChip, 'Quán cà phê');
    await tester.pumpUntil(cafeChip);
    await tester.tap(cafeChip);
    await tester.pumpAndSettle();
    await tester.pumpUntil(find.byType(TextField));
    expect(
      find.text('Không tìm thấy địa điểm phù hợp').evaluate().isNotEmpty ||
          find.byType(Card).evaluate().isNotEmpty,
      isTrue,
    );

    // 8–12 need an existing published place (--dart-define=E2E_PLACE_QUERY).
    if (_placeQuery.isEmpty) return;

    // 8. Search accent-insensitive → place detail
    await tester.enterText(find.byType(TextField).first, _placeQuery);
    await tester.pumpUntil(find.byType(Card));
    await tester.tap(find.byType(Card).first);
    await tester.pumpUntil(find.text('Chỉ đường'));

    // 9. Write a review: stars, content, experience tag → review detail
    final writeButton = find.widgetWithText(OutlinedButton, 'Viết review');
    await tester.scrollUntilVisible(
      writeButton,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.demoPause();
    await tester.tap(writeButton);
    await tester.pumpUntil(find.text('Đánh giá của bạn'));
    await tester.tap(find.byTooltip('5 sao'));
    await tester.enterField(
      'Trải nghiệm của bạn',
      'Không gian yên tĩnh, đồ uống ngon, nhân viên thân thiện. Rất đáng ghé!',
    );
    await tester.pumpAndSettle();
    final quiet = find.widgetWithText(FilterChip, 'Yên tĩnh');
    await tester.ensureVisible(quiet);
    await tester.pumpAndSettle();
    await tester.demoPause();
    await tester.tap(quiet);
    await tester.pumpAndSettle();
    await tester.tapButton('Đăng review');
    await tester.pumpUntil(find.text('0 lượt thích'));
    expect(find.text('(review của bạn)'), findsOneWidget);
    expect(find.text('Yên tĩnh'), findsOneWidget);

    // 10. Comment on it
    await tester.enterText(
      find.widgetWithText(TextField, 'Viết bình luận…'),
      'Cập nhật: cuối tuần hơi đông.',
    );
    await tester.demoPause();
    await tester.tap(find.byTooltip('Gửi bình luận'));
    await tester.pumpUntil(find.text('Bình luận (1)'));
    expect(find.text('Cập nhật: cuối tuần hơi đông.'), findsOneWidget);

    // 11. Author's public profile shows the review in stats
    await tester.demoPause();
    await tester.tap(find.text('E2E Tester Mới').first);
    await tester.pumpUntil(find.text('Điểm đóng góp'));
    expect(find.text('Review'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 12. Delete the review (cleanup) via the menu
    await tester.demoPause();
    await tester.tap(find.byTooltip('Tuỳ chọn'));
    await tester.pumpAndSettle();
    await tester.tapText('Xoá review');
    await tester.tapText('Xoá');
    await tester.pumpUntil(find.text('Đã xoá review'));

    // 13. Map: pick a city → marker → preview → place detail
    await tester.pumpAndSettle();
    while (find.byTooltip('Back').evaluate().isNotEmpty) {
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    await tester.tapText('Bản đồ');
    await tester.pumpUntil(find.text('Tìm thành phố, khu vực…'));
    await tester.tapText('Tìm thành phố, khu vực…');
    await tester.pumpUntil(find.byType(ListTile));
    await tester.demoPause();
    await tester.tap(find.byType(ListTile).first);
    // Real tiles + markers from GET /places/in-bounds.
    final marker = find.descendant(
      of: find.byType(MarkerLayer),
      matching: find.byType(Tooltip),
    );
    await tester.pumpUntil(marker, timeout: const Duration(seconds: 30));
    await tester.demoPause();
    await tester.tap(marker.first);
    await tester.pumpUntil(find.byIcon(Icons.chevron_right));
    await tester.demoPause();
    await tester.tap(find.byIcon(Icons.chevron_right).first);
    await tester.pumpUntil(find.text('Chỉ đường'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 14. List view: nearest places to the map centre, with distances
    await tester.tapText('Danh sách');
    await tester.pumpUntil(find.textContaining('Gần tâm bản đồ'));
    await tester.pumpUntil(
      find.textContaining(RegExp(r'^\d+(,\d)? (m|km) · ')),
    );

    // 15. Save the place, put it in a new collection
    final firstCard = find.byType(Card).first;
    final placeName = tester
        .widget<Text>(
          find.descendant(of: firstCard, matching: find.byType(Text)).first,
        )
        .data!;
    await tester.demoPause();
    await tester.tap(firstCard);
    await tester.pumpUntil(find.text('Chỉ đường'));
    expect(find.text(placeName), findsOneWidget);
    await tester.tap(find.byTooltip('Lưu địa điểm'));
    await tester.pumpUntil(find.text('Đã lưu địa điểm'));
    expect(find.byTooltip('Bỏ lưu'), findsOneWidget);
    await tester.tapText('Bộ sưu tập');
    await tester.tapText('Tạo bộ sưu tập mới');
    await tester.enterField('Tên bộ sưu tập', 'E2E Cà phê làm việc');
    await tester.tapButton('Tạo');
    await tester.pumpUntil(find.text('1 địa điểm'));
    expect(
      tester.widget<CheckboxListTile>(find.byType(CheckboxListTile)).value,
      isTrue,
    );
    await tester.tapAt(const Offset(20, 80)); // dismiss the sheet
    await tester.pumpAndSettle();

    // 16. Create a trip from the place, then schedule the place on day 1
    await tester.tapText('Thêm vào chuyến đi');
    await tester.tapText('Tạo chuyến đi mới');
    await tester.pumpUntil(find.text('Chuyến đi mới'));
    await tester.enterField('Tên chuyến đi', 'E2E Đà Nẵng 2 ngày');
    await tester.enterField('Điểm đến (không bắt buộc)', 'Đà Nẵng');
    final start = DateTime.now().add(const Duration(days: 7));
    await tester.pickDateRange(start, start.add(const Duration(days: 1)));
    await tester.pumpUntil(
      find.text('2 ngày'),
      timeout: const Duration(seconds: 3),
    );
    await tester.tapButton('Tạo chuyến đi');
    await tester.pumpUntil(find.text('Chưa xếp lịch'));
    expect(find.textContaining('Ngày 1  '), findsOneWidget);
    expect(find.textContaining('Ngày 2  '), findsOneWidget);
    await tester.pageBack(); // trip → place detail
    await tester.pumpAndSettle();
    await tester.tapText('Thêm vào chuyến đi');
    await tester.tapText('E2E Đà Nẵng 2 ngày');
    await tester.tapText('Ngày 1');
    await tester.pumpUntil(find.text('Đã thêm vào "E2E Đà Nẵng 2 ngày"'));

    // 17. Saved tab: place, collection and trip are all there
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tapText('Đã lưu');
    await tester.pumpUntil(find.text(placeName));
    await tester.tapText('Bộ sưu tập');
    await tester.pumpUntil(find.text('E2E Cà phê làm việc'));
    await tester.tapText('E2E Cà phê làm việc');
    await tester.pumpUntil(find.text(placeName));
    await tester.tap(find.byTooltip('Tuỳ chọn bộ sưu tập'));
    await tester.pumpAndSettle();
    await tester.tapText('Xoá bộ sưu tập');
    await tester.tapText('Xoá');
    await tester.pumpUntil(find.text('Chưa có bộ sưu tập'));

    // 18. Trip detail: day 1 has the place; move it to day 2; then delete
    await tester.tapText('Chuyến đi');
    await tester.pumpUntil(find.text('E2E Đà Nẵng 2 ngày'));
    await tester.tapText('E2E Đà Nẵng 2 ngày');
    await tester.pumpUntil(find.text(placeName));
    expect(
      find.text('Chưa có địa điểm cho ngày này.'),
      findsOneWidget,
    ); // day 2
    await tester.tap(find.byTooltip('Tuỳ chọn điểm dừng'));
    await tester.pumpAndSettle();
    await tester.tapText('Chuyển sang ngày khác');
    await tester.tapText('Ngày 2');
    await tester.pumpUntil(find.text('Không có địa điểm chờ xếp lịch.'));
    expect(
      find.text('Chưa có địa điểm cho ngày này.'),
      findsOneWidget,
    ); // day 1 now
    await tester.tap(find.byTooltip('Xem trên bản đồ'));
    await tester.pumpUntil(find.byType(MarkerLayer));
    await tester.tap(find.byTooltip('Xem lịch trình'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tuỳ chọn chuyến đi'));
    await tester.pumpAndSettle();
    await tester.tapText('Xoá chuyến đi');
    await tester.tapText('Xoá');
    await tester.pumpUntil(find.text('Chưa có chuyến đi'));

    // 19. Itinerary suggestion for the city → save as a trip → delete it
    await tester.tapText('Gợi ý lịch trình');
    await tester.pumpUntil(find.byType(DropdownButtonFormField<String>));
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tapText('Đà Nẵng (2 địa điểm)');
    await tester.tapButton('Gợi ý lịch trình');
    await tester.pumpUntil(find.text('Ngày 1'));
    expect(find.text('Buổi sáng'), findsOneWidget);
    await tester.tapButton('Lưu thành chuyến đi');
    await tester.pumpUntil(find.text('Đà Nẵng 3 ngày'));
    expect(find.text('Chưa xếp lịch'), findsOneWidget);
    await tester.tap(find.byTooltip('Tuỳ chọn chuyến đi'));
    await tester.pumpAndSettle();
    await tester.tapText('Xoá chuyến đi');
    await tester.tapText('Xoá');
    await tester.pumpUntil(find.text('Chưa có chuyến đi'));

    // 20–25: Business platform (needs a dev admin for approvals).
    if (_adminEmail.isEmpty) return;
    final admin = await _AdminApi.login(_adminEmail, _adminPassword);

    // 20. Claim the saved place from its detail page
    await tester.tapText('Địa điểm');
    await tester.pumpUntil(find.text(placeName));
    await tester.tapText(placeName);
    await tester.pumpUntil(find.text('Chỉ đường'));
    final claimCta = find.text('Bạn là chủ địa điểm này?');
    await tester.scrollUntilVisible(
      claimCta,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(claimCta); // scroll it off the bottom edge
    await tester.pumpAndSettle();
    await tester.demoPause();
    await tester.tap(claimCta);
    await tester.pumpUntil(find.text('Xác nhận chủ địa điểm'));
    await tester.enterField('Vai trò của bạn', 'Chủ quán');
    await tester.enterField('Số điện thoại doanh nghiệp', '0905 123 456');
    await tester.tapButton('Gửi yêu cầu xác minh');
    await tester.pumpUntil(find.text('Chờ duyệt'));
    expect(find.text('Yêu cầu xác minh'), findsOneWidget);

    // 21. Admin approves (API) → the place shows up under "Địa điểm của tôi"
    final claim = await admin.approvePendingClaim(placeName);
    await tester.pullToRefresh();
    await tester.pumpUntil(find.text('Địa điểm của tôi'));
    expect(find.text('Đã duyệt'), findsOneWidget);

    // 22. Dashboard → edit the description
    await tester.demoPause();
    await tester.tap(find.text(placeName).first); // managed tile, not the claim
    await tester.pumpUntil(find.text('Lượt xem'));
    await tester.scrollUntilVisible(
      find.text('Chỉnh sửa thông tin'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tapText('Chỉnh sửa thông tin');
    await tester.pumpUntil(find.text('Lưu thay đổi'));
    await tester.enterField(
      'Giới thiệu',
      '[DEV] Cập nhật bởi chủ địa điểm (E2E)',
    );
    await tester.tapButton('Lưu thay đổi');
    await tester.pumpUntil(find.text('Đã lưu thay đổi'));

    // 23. Reply to a guest review (written by the admin via API)
    final reviewId = await admin.writeReview(claim.placeId);
    await tester.scrollUntilVisible(
      find.text('Trả lời review'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tapText('Trả lời review');
    await tester.pumpUntil(find.text('Trả lời'));
    await tester.tapText('Trả lời');
    await tester.pumpUntil(find.text('Đăng phản hồi'));
    await tester.enterText(
      find.byType(TextField).last,
      'Cảm ơn bạn đã ghé quán, hẹn gặp lại!',
    );
    await tester.pumpAndSettle();
    await tester.tapText('Đăng phản hồi');
    await tester.pumpUntil(find.text('Đã trả lời hết review'));
    await tester.tapText('Tất cả');
    await tester.pumpUntil(find.text('Phản hồi từ chủ địa điểm'));
    expect(find.text('Cảm ơn bạn đã ghé quán, hẹn gặp lại!'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 24. Request a promotion; admin approves → running
    await tester.scrollUntilVisible(
      find.text('Quảng bá'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tapText('Quảng bá');
    await tester.pumpUntil(find.text('Đăng ký quảng bá'));
    await tester.tapText('Đăng ký quảng bá');
    await tester.pumpUntil(find.text('Nổi bật 7 ngày'));
    await tester.tapText('Nổi bật 7 ngày');
    await tester.tapButton('Gửi yêu cầu');
    await tester.pumpUntil(find.text('Chờ duyệt'));
    await admin.approvePendingPromotion(claim.placeId);
    await tester.pullToRefresh();
    await tester.pumpUntil(find.text('Đang chạy'));

    // 25. Explore shows it as sponsored; then stop it and clean up
    while (find.byTooltip('Back').evaluate().isNotEmpty) {
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    await tester.tapText('Khám phá');
    await tester.tapText('Địa điểm');
    await tester.pullToRefresh();
    await tester.pumpUntil(find.text('Gợi ý nổi bật'));
    expect(find.text('Được tài trợ'), findsWidgets);
    await tester.tapText('Cá nhân');
    await tester.tapText('Doanh nghiệp');
    await tester.pumpUntil(find.text('Địa điểm của tôi'));
    await tester.tap(find.text(placeName).first);
    await tester.pumpUntil(find.text('Lượt xem'));
    await tester.scrollUntilVisible(
      find.text('Quảng bá'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tapText('Quảng bá');
    await tester.pumpUntil(find.text('Dừng chiến dịch'));
    await tester.tapText('Dừng chiến dịch');
    await tester.tapText('Đồng ý');
    await tester.pumpUntil(find.text('Đã huỷ'));
    await admin.deleteReview(reviewId);
    await admin.revokeManager(claim.placeId, claim.claimantId);

    // 26. Delete the test account from the profile (also cleans up the run)
    while (find.byTooltip('Back').evaluate().isNotEmpty) {
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    await tester.tapText('Cá nhân');
    await tester.tapText('Xoá tài khoản');
    await tester.pumpUntil(find.text('Xoá vĩnh viễn'));
    await tester.enterField('Mật khẩu', _newPassword);
    await tester.tapButton('Xoá vĩnh viễn');
    await tester.pumpUntil(find.text('Đã xoá tài khoản'));
    // Back on the (now signed-out) Profile tab, also after switching tabs.
    await tester.pumpUntil(find.text('Tạo tài khoản'));
    await tester.tapText('Khám phá');
    await tester.tapText('Cá nhân');
    await tester.pumpUntil(find.text('Tạo tài khoản'));
  });
}

/// Admin calls the app has no UI for (admins use Swagger). Dev data only.
class _AdminApi {
  _AdminApi(this._token);

  final String _token;

  static Future<_AdminApi> login(String email, String password) async {
    final res = await _call('POST', '/auth/login', null, {
      'email': email,
      'password': password,
    });
    return _AdminApi(res['accessToken'] as String);
  }

  Future<({String placeId, String claimantId})> approvePendingClaim(
    String placeName,
  ) async {
    final page = await _call('GET', '/business-claims?status=pending', _token);
    final claim = (page as List).cast<Map<String, dynamic>>().firstWhere(
      (c) => (c['place'] as Map<String, dynamic>?)?['name'] == placeName,
    );
    await _call('PATCH', '/business-claims/${claim['id']}', _token, {
      'status': 'approved',
    });
    return (
      placeId: claim['placeId'] as String,
      claimantId: (claim['claimant'] as Map<String, dynamic>)['id'] as String,
    );
  }

  Future<String> writeReview(String placeId) async {
    final r = await _call('POST', '/reviews', _token, {
      'placeId': placeId,
      'rating': 4,
      'content': '[DEV] Review thử nghiệm của E2E — đồ uống ổn, phục vụ nhanh.',
    });
    return r['id'] as String;
  }

  Future<void> approvePendingPromotion(String placeId) async {
    final page = await _call('GET', '/promotions?status=pending', _token);
    final p = (page as List).cast<Map<String, dynamic>>().firstWhere(
      (p) => p['placeId'] == placeId,
    );
    await _call('PATCH', '/promotions/${p['id']}/status', _token, {
      'status': 'approved',
    });
  }

  Future<void> deleteReview(String id) =>
      _call('DELETE', '/reviews/$id', _token);

  Future<void> revokeManager(String placeId, String userId) =>
      _call('DELETE', '/business-places/$placeId/managers/$userId', _token);

  /// Returns the unwrapped `data` (null for 204).
  static Future<dynamic> _call(
    String method,
    String path,
    String? token, [
    Map<String, Object?>? body,
  ]) async {
    final client = HttpClient();
    try {
      final req = await client.openUrl(method, Uri.parse('$_api$path'));
      if (token != null) req.headers.set('authorization', 'Bearer $token');
      if (body != null) {
        req.headers.contentType = ContentType.json;
        req.write(jsonEncode(body));
      }
      final res = await req.close();
      final text = await res.transform(utf8.decoder).join();
      if (res.statusCode >= 300) {
        throw StateError('$method $path → ${res.statusCode}: $text');
      }
      return text.isEmpty
          ? null
          : (jsonDecode(text) as Map<String, dynamic>)['data'];
    } finally {
      client.close();
    }
  }
}

/// Polls Mailpit for the newest message to [to] whose subject contains [subject]
/// and returns the 6-digit code in it.
Future<String> _codeFromMail(String to, String subject) async {
  final client = HttpClient();
  try {
    for (var i = 0; i < 30; i++) {
      final req = await client.getUrl(
        Uri.parse(
          '$_mailpit/api/v1/search?query=${Uri.encodeQueryComponent('to:$to')}',
        ),
      );
      final res = await req.close();
      final body = jsonDecode(
        await res.transform(utf8.decoder).join(),
      ) as Map<String, dynamic>;
      for (final m
          in (body['messages'] as List? ?? const [])
              .cast<Map<String, dynamic>>()) {
        if ((m['Subject'] as String).contains(subject)) {
          final code = RegExp(r'\d{6}').firstMatch(m['Snippet'] as String);
          if (code != null) return code.group(0)!;
        }
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  } finally {
    client.close();
  }
  throw StateError('No "$subject" email for $to in Mailpit ($_mailpit)');
}

extension on WidgetTester {
  /// Triggers the visible screen's pull-to-refresh.
  Future<void> pullToRefresh() async {
    await demoPause();
    final indicator = find.byType(RefreshIndicator);
    // Don't await show(): it completes only after the indicator's animation,
    // which needs the frames pumped below.
    final done = state<RefreshIndicatorState>(indicator.first).show();
    var finished = false;
    done.whenComplete(() => finished = true).ignore();
    final end = DateTime.now().add(const Duration(seconds: 20));
    while (!finished && DateTime.now().isBefore(end)) {
      await pump(const Duration(milliseconds: 100));
    }
    await pumpAndSettle();
  }

  /// Real-time pause for demo mode (keeps frames flowing while waiting).
  Future<void> demoPause() async {
    if (_slowMs <= 0) return;
    final end = DateTime.now().add(const Duration(milliseconds: _slowMs));
    while (DateTime.now().isBefore(end)) {
      await pump(const Duration(milliseconds: 50));
    }
  }

  /// Pumps frames until [finder] matches (network calls need real time).
  Future<void> pumpUntil(
    Finder finder, {
    Duration timeout = const Duration(seconds: 20),
  }) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      await pump(const Duration(milliseconds: 100));
      if (finder.evaluate().isNotEmpty) {
        await pumpAndSettle();
        return;
      }
    }
    final visible = find
        .byType(Text)
        .evaluate()
        .map((e) => (e.widget as Text).data)
        .whereType<String>()
        .toList();
    throw TestFailure('Timed out waiting for $finder\nOn screen: $visible');
  }

  /// Material date range picker (English labels: the app sets no locale),
  /// using its text-input mode.
  Future<void> pickDateRange(DateTime start, DateTime end) async {
    String us(DateTime d) =>
        '${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}/${d.year}';
    await tapText('Chọn ngày đi – ngày về');
    await tap(find.byTooltip('Switch to input'));
    await pumpAndSettle();
    final fields = find.descendant(
      of: find.byType(DateRangePickerDialog),
      matching: find.byType(TextField),
    );
    await enterText(fields.at(0), us(start));
    await enterText(fields.at(1), us(end));
    await pumpAndSettle();
    await demoPause();
    await tap(
      find.text('OK').evaluate().isNotEmpty
          ? find.text('OK')
          : find.text('Save'),
    );
    await pumpAndSettle();
  }

  Future<void> tapText(String text) async {
    final target = find.text(text).last;
    // scrollUntilVisible / lazy lists can leave the target on the bottom edge
    // (under the system bar): centre it in its scrollable first.
    final element = target.evaluate().first;
    if (Scrollable.maybeOf(element) != null) {
      await Scrollable.ensureVisible(element, alignment: 0.5);
      await pumpAndSettle();
    }
    await demoPause();
    await tap(target);
    await pumpAndSettle();
  }

  Future<void> tapButton(String label) async {
    final button = find.widgetWithText(FilledButton, label);
    // Long forms are lazy lists: the button may not be built yet (e.g. while
    // the keyboard takes half the screen), so scroll the form to it first.
    final form = find.descendant(
      of: find.byType(Form),
      matching: find.byType(Scrollable),
    );
    if (button.evaluate().isEmpty && form.evaluate().isNotEmpty) {
      await scrollUntilVisible(button, 300, scrollable: form.first);
    }
    await waitForKeyboardClosed();
    await ensureVisible(button);
    await pumpAndSettle();
    await demoPause();
    await tap(button);
    await pump();
  }

  /// The IME inset shrinks in real time on a device; until it reaches 0 the
  /// layout keeps moving and a computed tap position can miss its target.
  Future<void> waitForKeyboardClosed() async {
    final view = binding.platformDispatcher.views.first;
    final end = DateTime.now().add(const Duration(seconds: 3));
    while (view.viewInsets.bottom > 0 && DateTime.now().isBefore(end)) {
      await pump(const Duration(milliseconds: 100));
    }
    await pumpAndSettle();
  }

  /// Taps the field (as a user would) and sets its text. Writing to the
  /// controller avoids the on-device test IME ignoring repeated input into
  /// the same field.
  Future<void> enterField(String label, String value) async {
    final field = find.widgetWithText(TextFormField, label);
    await ensureVisible(field);
    await tap(field);
    await pump();
    final editable = find.descendant(
      of: field,
      matching: find.byType(EditableText),
    );
    widget<EditableText>(editable).controller.text = value;
    await pump();
    // Close the keyboard + selection toolbar, which otherwise overlay widgets
    // near the bottom edge and swallow the next tap.
    FocusManager.instance.primaryFocus?.unfocus();
    await pumpAndSettle();
    await demoPause();
  }
}
