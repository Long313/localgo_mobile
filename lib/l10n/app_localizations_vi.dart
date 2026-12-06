// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get navExplore => 'Khám phá';

  @override
  String get navMap => 'Bản đồ';

  @override
  String get navCreate => 'Tạo';

  @override
  String get navSaved => 'Đã lưu';

  @override
  String get navProfile => 'Cá nhân';

  @override
  String get adLabel => 'Quảng cáo';

  @override
  String get mapYourLocation => 'Vị trí của bạn';

  @override
  String get errTimeout => 'Kết nối quá thời gian. Vui lòng thử lại.';

  @override
  String get errNetwork => 'Không thể kết nối máy chủ. Kiểm tra kết nối mạng.';

  @override
  String get errGeneric => 'Đã có lỗi xảy ra. Vui lòng thử lại.';

  @override
  String get errInvalidResponse => 'Phản hồi từ máy chủ không hợp lệ.';

  @override
  String get errWrongPassword => 'Mật khẩu không đúng.';

  @override
  String get errSignInFailed => 'Đăng nhập không thành công. Vui lòng thử lại.';

  @override
  String get errSocialDisabled => 'Cách đăng nhập này chưa được bật.';

  @override
  String get errSocialUnavailable =>
      'Không kết nối được Google / Apple. Vui lòng thử lại sau.';

  @override
  String get errSocialEmailRequired =>
      'Cần chia sẻ email để tạo tài khoản LocalGo.';

  @override
  String get errRetry => 'Vui lòng thử lại.';

  @override
  String get errValidation => 'Thông tin chưa hợp lệ. Vui lòng kiểm tra lại.';

  @override
  String get errEmailTaken => 'Email này đã được đăng ký.';

  @override
  String get errInvalidCredentials => 'Email hoặc mật khẩu không đúng.';

  @override
  String get errAccountSuspended => 'Tài khoản đã bị tạm khóa.';

  @override
  String get errInvalidCode => 'Mã không đúng hoặc đã hết hạn.';

  @override
  String get errTooManyAttempts =>
      'Bạn đã nhập sai quá nhiều lần. Hãy yêu cầu mã mới.';

  @override
  String get errResendWait => 'Vui lòng đợi 1 phút trước khi gửi lại mã.';

  @override
  String get errTooFast => 'Bạn thao tác quá nhanh. Vui lòng thử lại sau.';

  @override
  String get errEmailNotVerified => 'Vui lòng xác thực email trước.';

  @override
  String get errImageType => 'Chỉ hỗ trợ ảnh JPEG, PNG hoặc WebP.';

  @override
  String get errImageTooLarge => 'Ảnh quá lớn (tối đa 10MB).';

  @override
  String get errPlaceNotFound => 'Không tìm thấy địa điểm.';

  @override
  String get errSignInRequired => 'Vui lòng đăng nhập để tiếp tục.';

  @override
  String get errSessionExpired =>
      'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String get errReviewExists =>
      'Bạn đã review địa điểm này. Hãy sửa review cũ.';

  @override
  String get errReviewDailyLimit => 'Bạn đã đạt giới hạn review trong ngày.';

  @override
  String get errReviewNotFound => 'Không tìm thấy review.';

  @override
  String get errReviewEditForbidden => 'Bạn không thể sửa review này.';

  @override
  String get errReviewDeleteForbidden => 'Bạn không thể xoá review này.';

  @override
  String get errLikeOwnReview => 'Bạn không thể thích review của chính mình.';

  @override
  String get errInvalidVisitDate => 'Ngày ghé thăm không hợp lệ.';

  @override
  String get errInvalidTag => 'Tag không hợp lệ.';

  @override
  String get errTooManyTags => 'Chọn tối đa 10 tag.';

  @override
  String get errInvalidImage => 'Ảnh không hợp lệ.';

  @override
  String get errCommentNotFound => 'Không tìm thấy bình luận.';

  @override
  String get errCommentDeleteForbidden => 'Bạn không thể xoá bình luận này.';

  @override
  String get errCollectionNotFound => 'Không tìm thấy bộ sưu tập.';

  @override
  String get errCollectionForbidden => 'Bạn không thể sửa bộ sưu tập này.';

  @override
  String get errCollectionLimit => 'Bạn đã có tối đa 50 bộ sưu tập.';

  @override
  String get errCollectionFull => 'Bộ sưu tập đã đủ 500 địa điểm.';

  @override
  String get errTripNotFound => 'Không tìm thấy chuyến đi.';

  @override
  String get errTripForbidden => 'Bạn không thể sửa chuyến đi này.';

  @override
  String get errTripStopMissing => 'Địa điểm này không còn trong chuyến đi.';

  @override
  String get errTripDates => 'Ngày về phải sau hoặc bằng ngày đi.';

  @override
  String get errTripTooLong => 'Chuyến đi tối đa 30 ngày.';

  @override
  String get errTripFull => 'Chuyến đi đã đủ 100 địa điểm.';

  @override
  String get errTripDayMissing => 'Chuyến đi không có ngày này.';

  @override
  String get errTripChanged =>
      'Lịch trình vừa thay đổi. Hãy tải lại và thử lại.';

  @override
  String get errFollowSelf => 'Bạn không thể tự theo dõi chính mình.';

  @override
  String get errUserNotFound => 'Không tìm thấy người dùng.';

  @override
  String get errAlreadyReported => 'Bạn đã báo cáo nội dung này.';

  @override
  String get errContentGone => 'Nội dung không còn tồn tại.';

  @override
  String get errPlaceEditForbidden => 'Bạn không thể sửa địa điểm này.';

  @override
  String get errPlaceManaged => 'Địa điểm này đã có doanh nghiệp quản lý.';

  @override
  String get errClaimPending =>
      'Bạn đã gửi yêu cầu cho địa điểm này, đang chờ duyệt.';

  @override
  String get errClaimLimit => 'Bạn đang có quá nhiều yêu cầu chờ duyệt.';

  @override
  String get errClaimNotFound => 'Không tìm thấy yêu cầu.';

  @override
  String get errClaimDecided => 'Yêu cầu này đã được xử lý.';

  @override
  String get errManagerNotFound => 'Người dùng này không quản lý địa điểm.';

  @override
  String get errReviewOwnPlace => 'Bạn không thể review địa điểm mình quản lý.';

  @override
  String get errReplyForbidden =>
      'Chỉ chủ địa điểm đã xác minh mới trả lời được.';

  @override
  String get errReplyNotFound => 'Review này chưa có phản hồi.';

  @override
  String get errInvalidPackage => 'Gói quảng bá không hợp lệ.';

  @override
  String get errPromotionDates =>
      'Ngày bắt đầu phải từ hôm nay đến 60 ngày tới.';

  @override
  String get errPromotionOverlap =>
      'Thời gian trùng với một chiến dịch khác của địa điểm.';

  @override
  String get errPromotionNotFound => 'Không tìm thấy chiến dịch.';

  @override
  String get errPromotionNotCancellable =>
      'Chiến dịch đã kết thúc hoặc đã được xử lý.';

  @override
  String get errPromotionDecided => 'Chiến dịch đã được xử lý.';

  @override
  String get errPromotionExpired => 'Chiến dịch đã qua ngày kết thúc.';

  @override
  String get errPromotionNotPayable =>
      'Chỉ thanh toán được chiến dịch đã được duyệt và chưa kết thúc.';

  @override
  String get errPromotionPaid => 'Chiến dịch này đã được thanh toán.';

  @override
  String get errPaymentUnavailable => 'Thanh toán trực tuyến đang tạm ngưng.';

  @override
  String get errPaymentProvider =>
      'Không kết nối được cổng thanh toán. Vui lòng thử lại sau.';

  @override
  String get errDuplicateImage => 'Ảnh bị trùng.';

  @override
  String get timeJustNow => 'vừa xong';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes phút trước';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours giờ trước';
  }

  @override
  String timeDaysAgo(int days) {
    return '$days ngày trước';
  }

  @override
  String get valEmailRequired => 'Vui lòng nhập email';

  @override
  String get valEmailInvalid => 'Email không hợp lệ';

  @override
  String get valPasswordRequired => 'Vui lòng nhập mật khẩu';

  @override
  String get valPasswordRule => 'Tối thiểu 8 ký tự, gồm cả chữ và số';

  @override
  String get valThisField => 'Trường này';

  @override
  String valRequired(Object label) {
    return '$label không được để trống';
  }

  @override
  String get valNameMin => 'Tên tối thiểu 2 ký tự';

  @override
  String get valNameMax => 'Tên tối đa 60 ký tự';

  @override
  String get valCodeSixDigits => 'Mã gồm 6 chữ số';

  @override
  String avatarOf(Object name) {
    return 'Ảnh đại diện của $name';
  }

  @override
  String get loading => 'Đang tải';

  @override
  String get loadMoreFailed => 'Tải thêm thất bại. Thử lại';

  @override
  String ratingOutOfFive(Object rating) {
    return '$rating trên 5 sao';
  }

  @override
  String get rating1 => 'Rất tệ';

  @override
  String get rating2 => 'Tệ';

  @override
  String get rating3 => 'Bình thường';

  @override
  String get rating4 => 'Tốt';

  @override
  String get rating5 => 'Tuyệt vời';

  @override
  String get tapToRate => 'Chạm để chấm điểm';

  @override
  String get errorTitle => 'Đã có lỗi xảy ra';

  @override
  String get retry => 'Thử lại';

  @override
  String errorPrefix(Object message) {
    return 'Lỗi: $message';
  }

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get welcomeBack => 'Chào mừng bạn quay lại LocalGo';

  @override
  String get password => 'Mật khẩu';

  @override
  String get showPassword => 'Hiện mật khẩu';

  @override
  String get hidePassword => 'Ẩn mật khẩu';

  @override
  String get forgotPasswordQ => 'Quên mật khẩu?';

  @override
  String get noAccountRegister => 'Chưa có tài khoản? Đăng ký';

  @override
  String get forgotPassword => 'Quên mật khẩu';

  @override
  String get forgotPasswordHint =>
      'Nhập email đã đăng ký, chúng tôi sẽ gửi mã đặt lại mật khẩu.';

  @override
  String get sendCode => 'Gửi mã';

  @override
  String get passwordChanged => 'Đã đổi mật khẩu. Vui lòng đăng nhập lại.';

  @override
  String get resetPassword => 'Đặt lại mật khẩu';

  @override
  String resetCodeSent(Object email) {
    return 'Nếu $email đã đăng ký, mã 6 số đã được gửi tới email này.';
  }

  @override
  String get changePassword => 'Đổi mật khẩu';

  @override
  String get verificationCode => 'Mã xác thực';

  @override
  String get newPassword => 'Mật khẩu mới';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get registerSubtitle =>
      'Chia sẻ trải nghiệm và khám phá địa điểm địa phương';

  @override
  String get register => 'Đăng ký';

  @override
  String get displayName => 'Tên hiển thị';

  @override
  String get haveAccountSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get or => 'hoặc';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get continueWithApple => 'Tiếp tục với Apple';

  @override
  String get tagline => 'Đi đâu cũng có người địa phương chỉ đường';

  @override
  String get emailVerified => 'Đã xác thực email';

  @override
  String get newCodeSent => 'Đã gửi mã mới tới email của bạn';

  @override
  String get yourEmail => 'email của bạn';

  @override
  String get verifyEmail => 'Xác thực email';

  @override
  String enterCodeSentTo(Object email) {
    return 'Nhập mã 6 số đã gửi tới $email';
  }

  @override
  String get verify => 'Xác thực';

  @override
  String get resendCode => 'Gửi lại mã';

  @override
  String get later => 'Để sau';

  @override
  String get bizNoPlaces => 'Bạn chưa quản lý địa điểm nào';

  @override
  String get bizNoPlacesHint =>
      'Mở trang địa điểm của bạn và chọn \"Bạn là chủ địa điểm này?\" để gửi yêu cầu xác minh.';

  @override
  String get bizMyPlaces => 'Địa điểm của tôi';

  @override
  String get bizVerificationRequests => 'Yêu cầu xác minh';

  @override
  String get business => 'Doanh nghiệp';

  @override
  String photoOf(Object name) {
    return 'Ảnh $name';
  }

  @override
  String get hidden => 'Đang bị ẩn';

  @override
  String unrepliedReviews(int count) {
    return '$count review chưa trả lời';
  }

  @override
  String get allReviewsAnswered => 'Đã trả lời hết review';

  @override
  String get placeGone => 'Địa điểm không còn tồn tại';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · gửi ngày $date';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'Phản hồi từ LocalGo: $note';
  }

  @override
  String get withdrawRequest => 'Rút yêu cầu';

  @override
  String get withdrawRequestQ => 'Rút yêu cầu xác minh?';

  @override
  String get no => 'Không';

  @override
  String get replyToReviews => 'Trả lời review';

  @override
  String get unanswered => 'Chưa trả lời';

  @override
  String get all => 'Tất cả';

  @override
  String get noReviewsYet => 'Chưa có review';

  @override
  String get newReviewsToAnswerAppearHere =>
      'Review mới cần phản hồi sẽ xuất hiện ở đây.';

  @override
  String get guestReviewsAppearHere => 'Review của khách sẽ xuất hiện ở đây.';

  @override
  String get report => 'Báo cáo';

  @override
  String get deleteReply => 'Xoá phản hồi';

  @override
  String get editReply => 'Sửa phản hồi';

  @override
  String get reply => 'Trả lời';

  @override
  String get replyPosted => 'Đã đăng phản hồi';

  @override
  String get deleteReplyQ => 'Xoá phản hồi?';

  @override
  String get guestReviewKept => 'Review của khách vẫn được giữ nguyên.';

  @override
  String get cancel => 'Huỷ';

  @override
  String get delete => 'Xoá';

  @override
  String get publicReply => 'Phản hồi công khai';

  @override
  String get publicReplyHint =>
      'Mọi người đều thấy phản hồi này dưới review, kèm nhãn \"Phản hồi từ chủ địa điểm\".';

  @override
  String get replyPlaceholder => 'Cảm ơn bạn đã ghé quán…';

  @override
  String get postReply => 'Đăng phản hồi';

  @override
  String get claimSent => 'Đã gửi yêu cầu. LocalGo sẽ liên hệ để xác minh.';

  @override
  String get claimTitle => 'Xác nhận chủ địa điểm';

  @override
  String get claimExplainer =>
      'Sau khi được xác minh, bạn có thể cập nhật thông tin, trả lời review và xem thống kê của địa điểm. Doanh nghiệp không thể xoá hay ẩn review.';

  @override
  String get businessName => 'Tên doanh nghiệp';

  @override
  String get minTwoChars => 'Tối thiểu 2 ký tự';

  @override
  String get yourRole => 'Vai trò của bạn';

  @override
  String get yourRoleHint => 'Chủ quán, quản lý…';

  @override
  String get businessPhone => 'Số điện thoại doanh nghiệp';

  @override
  String get businessPhoneHint => 'LocalGo gọi số này để xác minh';

  @override
  String get phone => 'Số điện thoại';

  @override
  String get phoneInvalid => 'Số điện thoại không hợp lệ';

  @override
  String get noteOptional => 'Ghi chú (không bắt buộc)';

  @override
  String get claimNoteHint =>
      'Giấy phép kinh doanh, thời gian liên hệ phù hợp…';

  @override
  String get sendVerificationRequest => 'Gửi yêu cầu xác minh';

  @override
  String get editInfo => 'Chỉnh sửa thông tin';

  @override
  String get monday => 'Thứ 2';

  @override
  String get tuesday => 'Thứ 3';

  @override
  String get wednesday => 'Thứ 4';

  @override
  String get thursday => 'Thứ 5';

  @override
  String get friday => 'Thứ 6';

  @override
  String get saturday => 'Thứ 7';

  @override
  String get hoursMustDiffer => 'Giờ mở và giờ đóng cửa phải khác nhau';

  @override
  String get changesSaved => 'Đã lưu thay đổi';

  @override
  String get about => 'Giới thiệu';

  @override
  String get websiteScheme => 'Website phải bắt đầu bằng http:// hoặc https://';

  @override
  String get priceLevel => 'Mức giá';

  @override
  String get unknown => 'Chưa rõ';

  @override
  String get openingHours => 'Giờ mở cửa';

  @override
  String get multiSlotWarning =>
      'Một số ngày đang có nhiều khung giờ. Nếu bạn đổi giờ ở đây, mỗi ngày sẽ chỉ còn một khung giờ.';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String opensOn(Object day) {
    return 'Giờ mở $day';
  }

  @override
  String closesOn(Object day) {
    return 'Giờ đóng $day';
  }

  @override
  String get closed => 'Đóng cửa';

  @override
  String get managePlace => 'Quản lý địa điểm';

  @override
  String get days7 => '7 ngày';

  @override
  String get days30 => '30 ngày';

  @override
  String get days90 => '90 ngày';

  @override
  String get views => 'Lượt xem';

  @override
  String get newSaves => 'Lượt lưu mới';

  @override
  String get newReviews => 'Review mới';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    return '$reviews review · $saves lượt lưu';
  }

  @override
  String get viewsPerDay => 'Lượt xem theo ngày';

  @override
  String get ratingDistribution => 'Phân bố đánh giá';

  @override
  String get analyticsPrivacy =>
      'Số liệu tổng hợp ẩn danh — không chứa thông tin cá nhân của người dùng.';

  @override
  String get noViewsInPeriod => 'Chưa có lượt xem trong giai đoạn này.';

  @override
  String viewsChartLabel(Object peak) {
    return 'Biểu đồ lượt xem, cao nhất $peak lượt một ngày';
  }

  @override
  String peakPerDay(Object peak) {
    return 'Cao nhất: $peak lượt/ngày';
  }

  @override
  String get allAnswered => 'Đã trả lời hết';

  @override
  String unrepliedCount(int count) {
    return '$count review chưa trả lời';
  }

  @override
  String get editInfoSubtitle => 'Giới thiệu, liên hệ, giờ mở cửa';

  @override
  String get promotion => 'Quảng bá';

  @override
  String get promotionSubtitle => 'Hiển thị trong mục \"Được tài trợ\"';

  @override
  String get viewPublicPage => 'Xem trang công khai';

  @override
  String get paymentPageFailed => 'Không mở được trang thanh toán.';

  @override
  String get paymentReceived =>
      'Đã nhận thanh toán. Chiến dịch chạy theo lịch đã đăng ký.';

  @override
  String get paymentNotReceived => 'Chưa nhận được thanh toán.';

  @override
  String get noTransactionYet => 'Chưa có giao dịch nào.';

  @override
  String get paymentCancelledOrExpired =>
      'Giao dịch đã huỷ hoặc hết hạn. Bạn có thể thanh toán lại.';

  @override
  String get requestPromotion => 'Đăng ký quảng bá';

  @override
  String get noCampaigns => 'Chưa có chiến dịch nào';

  @override
  String get noCampaignsHint =>
      'Đăng ký một gói để địa điểm xuất hiện trong mục \"Gợi ý nổi bật\".';

  @override
  String get promotionRequested =>
      'Đã gửi yêu cầu. Bạn sẽ nhận thông báo khi LocalGo duyệt.';

  @override
  String get promotionExplainer =>
      'Địa điểm được hiển thị trong mục \"Gợi ý nổi bật\" ở Khám phá, luôn kèm nhãn \"Được tài trợ\" và tách biệt với review. Quảng bá không ảnh hưởng tới điểm đánh giá.';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo duyệt yêu cầu trước; sau khi được duyệt, bạn thanh toán bằng chuyển khoản QR (PayOS) và chiến dịch chạy theo lịch đã đăng ký.';

  @override
  String paidOn(Object date) {
    return 'Đã thanh toán $date';
  }

  @override
  String payAmount(Object amount) {
    return 'Thanh toán $amount';
  }

  @override
  String get alreadyPaidCheck => 'Đã thanh toán? Kiểm tra lại';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'Phản hồi từ LocalGo: $note';
  }

  @override
  String get stopCampaign => 'Dừng chiến dịch';

  @override
  String get cancelRequest => 'Huỷ yêu cầu';

  @override
  String get stopCampaignQ => 'Dừng chiến dịch?';

  @override
  String get cancelPromotionQ => 'Huỷ yêu cầu quảng bá?';

  @override
  String get noAutoRefund => 'Khoản đã thanh toán không được hoàn lại tự động.';

  @override
  String get agree => 'Đồng ý';

  @override
  String get choosePackage => 'Chọn gói quảng bá';

  @override
  String packageDaysPrice(int days, Object price) {
    return '$days ngày · $price';
  }

  @override
  String packageDays(int days) {
    return '$days ngày';
  }

  @override
  String get startDate => 'Ngày bắt đầu';

  @override
  String get sendRequest => 'Gửi yêu cầu';

  @override
  String get sponsoredContent => 'Nội dung được tài trợ';

  @override
  String get sponsored => 'Được tài trợ';

  @override
  String get featuredPicks => 'Gợi ý nổi bật';

  @override
  String get noRatingsYet => 'Chưa có đánh giá';

  @override
  String get statusPending => 'Chờ duyệt';

  @override
  String get statusRunning => 'Đang chạy';

  @override
  String get statusAwaitingPayment => 'Chờ thanh toán';

  @override
  String get statusApproved => 'Đã duyệt';

  @override
  String get statusRejected => 'Bị từ chối';

  @override
  String get statusCancelled => 'Đã huỷ';

  @override
  String get shareExperience => 'Chia sẻ trải nghiệm';

  @override
  String get createSignInPrompt =>
      'Đăng nhập để viết review, đăng ảnh về nơi bạn đã đến.';

  @override
  String get createIntro => 'Review thật giúp cộng đồng chọn đúng nơi để đến.';

  @override
  String get createVerifyPrompt => 'Xác thực email để bắt đầu viết review.';

  @override
  String get writeReview => 'Viết review';

  @override
  String get places => 'Địa điểm';

  @override
  String get feed => 'Bảng tin';

  @override
  String get following => 'Đang theo dõi';

  @override
  String get placesEmptyHint =>
      'Địa điểm sẽ xuất hiện ở đây khi được cộng đồng đóng góp.';

  @override
  String get searchPlaces => 'Tìm kiếm địa điểm';

  @override
  String get searchHint => 'Tìm quán, địa điểm, khu vực…';

  @override
  String get recentlyUpdated => 'Mới cập nhật';

  @override
  String get noReviewsAtAll => 'Chưa có review nào';

  @override
  String get feedEmpty => 'Bảng tin trống';

  @override
  String get communityReviewsAppearHere =>
      'Review từ cộng đồng sẽ xuất hiện ở đây.';

  @override
  String get followReviewersHint =>
      'Theo dõi các reviewer để xem review mới của họ ở đây.';

  @override
  String get yourFeed => 'Bảng tin của bạn';

  @override
  String get yourFeedSignIn =>
      'Đăng nhập và theo dõi reviewer để xem trải nghiệm mới nhất của họ.';

  @override
  String get locationNotGranted =>
      'Chưa có quyền vị trí. Bạn vẫn có thể tìm theo thành phố hoặc kéo bản đồ.';

  @override
  String get locationDeniedForever => 'Quyền vị trí đã bị tắt cho LocalGo.';

  @override
  String get openSettings => 'Mở cài đặt';

  @override
  String get turnOnGps => 'Hãy bật dịch vụ vị trí (GPS) trên thiết bị.';

  @override
  String get locationFailed => 'Không lấy được vị trí. Vui lòng thử lại.';

  @override
  String get searchCityHint => 'Tìm thành phố, khu vực…';

  @override
  String get filters => 'Bộ lọc';

  @override
  String get myLocation => 'Vị trí của tôi';

  @override
  String get list => 'Danh sách';

  @override
  String get noPlacesInArea => 'Không có địa điểm trong khu vực này';

  @override
  String nearYouWithin(Object km) {
    return 'Gần bạn · trong $km km';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return 'Gần tâm bản đồ · trong $km km';
  }

  @override
  String get noPlacesNearby => 'Không có địa điểm gần đây';

  @override
  String get noPlacesNearbyHint =>
      'Thử tăng bán kính trong Bộ lọc hoặc chọn thành phố khác.';

  @override
  String get noPlacesHereYet => 'Chưa có địa điểm ở khu vực này';

  @override
  String placeCount(int count) {
    return '$count địa điểm';
  }

  @override
  String get nearbyRadius => 'Bán kính danh sách \"Gần đây\"';

  @override
  String get experienceAllRequired => 'Trải nghiệm (phải có tất cả)';

  @override
  String get reset => 'Đặt lại';

  @override
  String get apply => 'Áp dụng';

  @override
  String get notifications => 'Thông báo';

  @override
  String get markAllRead => 'Đánh dấu tất cả đã đọc';

  @override
  String get noNotifications => 'Chưa có thông báo';

  @override
  String get noNotificationsHint =>
      'Lượt thích, bình luận, người theo dõi mới và phản hồi từ LocalGo sẽ xuất hiện ở đây.';

  @override
  String get unread => 'Chưa đọc';

  @override
  String get enablePushTitle => 'Bật thông báo đẩy';

  @override
  String get enablePushBody =>
      'Biết ngay khi có người thích, bình luận hoặc theo dõi bạn, kể cả khi không mở ứng dụng.';

  @override
  String get enablePushDenied =>
      'Bạn có thể bật thông báo trong Cài đặt của máy.';

  @override
  String get enablePush => 'Bật thông báo';

  @override
  String notificationsUnread(Object count) {
    return 'Thông báo ($count chưa đọc)';
  }

  @override
  String get onboard1Title => 'Khám phá địa phương';

  @override
  String get onboard1Body =>
      'Tìm quán ăn, quán cà phê, điểm tham quan và những góc ít người biết.';

  @override
  String get onboard2Title => 'Trải nghiệm thật';

  @override
  String get onboard2Body =>
      'Đọc và chia sẻ review từ những người đã thực sự đến đó.';

  @override
  String get onboard3Title => 'Lưu và lên lịch trình';

  @override
  String get onboard3Body =>
      'Lưu địa điểm yêu thích và sắp xếp chuyến đi của bạn.';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get startExploring => 'Bắt đầu khám phá';

  @override
  String get next => 'Tiếp tục';

  @override
  String get unsave => 'Bỏ lưu';

  @override
  String get savePlace => 'Lưu địa điểm';

  @override
  String get unsaved => 'Đã bỏ lưu';

  @override
  String get placeSaved => 'Đã lưu địa điểm';

  @override
  String get collections => 'Bộ sưu tập';

  @override
  String get addToTrip => 'Thêm vào chuyến đi';

  @override
  String get linkOpenFailed => 'Không mở được liên kết';

  @override
  String get verifiedBusiness => 'Doanh nghiệp đã xác minh';

  @override
  String get areYouOwner => 'Bạn là chủ địa điểm này?';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return 'Ảnh $index/$total của $name';
  }

  @override
  String get placePendingNotice =>
      'Địa điểm đang chờ kiểm duyệt — chỉ bạn nhìn thấy.';

  @override
  String get placeRejectedNotice => 'Địa điểm đã bị từ chối.';

  @override
  String get placeHiddenNotice => 'Địa điểm đang bị ẩn.';

  @override
  String get sunday => 'Chủ nhật';

  @override
  String seeAllCount(Object count) {
    return 'Xem tất cả ($count)';
  }

  @override
  String get noReviewsBeFirst =>
      'Chưa có review. Hãy là người đầu tiên chia sẻ trải nghiệm!';

  @override
  String distanceFromYou(Object distance) {
    return 'Cách bạn $distance';
  }

  @override
  String get directions => 'Chỉ đường';

  @override
  String get mapsOpenFailed => 'Không mở được ứng dụng bản đồ';

  @override
  String get whereTo => 'Bạn muốn đi đâu?';

  @override
  String get searchTips =>
      'Gõ tên địa điểm hoặc khu vực — không cần dấu, ví dụ \"ca phe da nang\".';

  @override
  String get noMatchingPlaces => 'Không tìm thấy địa điểm phù hợp';

  @override
  String get noMatchingPlacesHint => 'Thử từ khóa khác hoặc bỏ bớt bộ lọc.';

  @override
  String photoOfPlace(Object name) {
    return 'Ảnh $name';
  }

  @override
  String get noPlacesYet => 'Chưa có địa điểm nào';

  @override
  String get accountDeleted => 'Đã xoá tài khoản';

  @override
  String get deleteAccount => 'Xoá tài khoản';

  @override
  String deleteAccountWarning(Object email) {
    return 'Tài khoản $email sẽ bị xoá vĩnh viễn và không thể khôi phục.';
  }

  @override
  String get deleteAccountWhat =>
      'Sẽ bị xoá: hồ sơ, ảnh đại diện, review và ảnh review, bình luận, lượt thích, người theo dõi, mục đã lưu, bộ sưu tập, chuyến đi và quyền quản lý địa điểm.';

  @override
  String get deleteAccountPlacesKept =>
      'Địa điểm bạn từng đóng góp vẫn được giữ lại cho cộng đồng, nhưng không còn gắn với tên bạn.';

  @override
  String get enterPasswordToConfirm => 'Nhập mật khẩu để xác nhận';

  @override
  String typeEmailToConfirm(Object email) {
    return 'Nhập $email để xác nhận';
  }

  @override
  String get emailMismatch => 'Email không khớp';

  @override
  String get deleteForever => 'Xoá vĩnh viễn';

  @override
  String get editProfile => 'Chỉnh sửa hồ sơ';

  @override
  String get save => 'Lưu';

  @override
  String get changeAvatar => 'Đổi ảnh đại diện';

  @override
  String get city => 'Thành phố';

  @override
  String get max100Chars => 'Tối đa 100 ký tự';

  @override
  String get account => 'Tài khoản';

  @override
  String get profileSignInPrompt =>
      'Đăng nhập để quản lý hồ sơ, review và lịch trình của bạn.';

  @override
  String get emailNotVerified => 'Email chưa được xác thực';

  @override
  String get verifyToContribute => 'Xác thực để đăng ảnh và đóng góp địa điểm.';

  @override
  String get publicProfile => 'Trang cá nhân công khai';

  @override
  String get publicProfileSubtitle => 'Review, người theo dõi, điểm đóng góp';

  @override
  String get businessSubtitle =>
      'Địa điểm bạn quản lý, trả lời review, quảng bá';

  @override
  String get emailOnlyYou => 'Chỉ bạn nhìn thấy email này';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get reportSpam => 'Spam / quảng cáo';

  @override
  String get reportFake => 'Review giả / không trung thực';

  @override
  String get reportOffensive => 'Xúc phạm, quấy rối';

  @override
  String get reportInappropriate => 'Nội dung không phù hợp';

  @override
  String get reportOther => 'Lý do khác';

  @override
  String get findVisitedPlace => 'Tìm địa điểm bạn đã đến…';

  @override
  String get placeNotFound => 'Không tìm thấy địa điểm';

  @override
  String get beFirstToShare => 'Hãy là người đầu tiên chia sẻ trải nghiệm.';

  @override
  String get reportThanks => 'Cảm ơn bạn. Chúng tôi sẽ xem xét.';

  @override
  String get reportContent => 'Báo cáo nội dung';

  @override
  String get reportDetails => 'Mô tả thêm (không bắt buộc)';

  @override
  String get sendReport => 'Gửi báo cáo';

  @override
  String get options => 'Tuỳ chọn';

  @override
  String get editReview => 'Sửa review';

  @override
  String get deleteReview => 'Xoá review';

  @override
  String get deleteReviewQ => 'Xoá review?';

  @override
  String get deleteReviewBody =>
      'Review sẽ bị gỡ khỏi địa điểm và hồ sơ của bạn.';

  @override
  String get reviewDeleted => 'Đã xoá review';

  @override
  String get noCommentsBeFirst => 'Chưa có bình luận. Hãy là người đầu tiên!';

  @override
  String get edited => 'đã chỉnh sửa';

  @override
  String visitedOn(Object date) {
    return 'Ghé thăm $date';
  }

  @override
  String get reviewHiddenNotice =>
      'Review này đã bị ẩn bởi quản trị viên — chỉ bạn nhìn thấy.';

  @override
  String reviewPhotoN(Object index) {
    return 'Ảnh $index của review';
  }

  @override
  String commentsCount(Object count) {
    return 'Bình luận ($count)';
  }

  @override
  String get unlike => 'Bỏ thích';

  @override
  String get like => 'Thích';

  @override
  String likesCount(int count) {
    return '$count lượt thích';
  }

  @override
  String get yourReviewTag => '(review của bạn)';

  @override
  String get unsaveReview => 'Bỏ lưu review';

  @override
  String get saveReview => 'Lưu review';

  @override
  String get commentOptions => 'Tuỳ chọn bình luận';

  @override
  String get signInToComment => 'Đăng nhập để bình luận';

  @override
  String get verifyToComment => 'Xác thực email để bình luận';

  @override
  String get writeComment => 'Viết bình luận…';

  @override
  String get sendComment => 'Gửi bình luận';

  @override
  String get visitDate => 'Ngày bạn ghé thăm';

  @override
  String get pleaseChoosePlace => 'Hãy chọn địa điểm';

  @override
  String get pleaseRate => 'Hãy chấm điểm từ 1 đến 5 sao';

  @override
  String contentMinChars(Object min) {
    return 'Nội dung tối thiểu $min ký tự';
  }

  @override
  String get uploadingPhotos => 'Đang tải ảnh lên, vui lòng đợi';

  @override
  String get post => 'Đăng';

  @override
  String get choosePlace => 'Chọn địa điểm';

  @override
  String get yourRating => 'Đánh giá của bạn';

  @override
  String get titleOptional => 'Tiêu đề (không bắt buộc)';

  @override
  String get yourExperience => 'Trải nghiệm của bạn';

  @override
  String get experienceHint =>
      'Kể về không gian, món ăn, giá cả, phục vụ… (tối thiểu 20 ký tự)';

  @override
  String get visitDateOptional => 'Ngày ghé thăm (không bắt buộc)';

  @override
  String visitedOn2(Object date) {
    return 'Ghé thăm $date';
  }

  @override
  String get clearDate => 'Xoá ngày';

  @override
  String photosCount(Object count, Object max) {
    return 'Ảnh ($count/$max)';
  }

  @override
  String get experienceSuits => 'Trải nghiệm này phù hợp với';

  @override
  String get postReview => 'Đăng review';

  @override
  String get addPhoto => 'Thêm ảnh';

  @override
  String get retryUpload => 'Tải lại ảnh';

  @override
  String get removePhoto => 'Bỏ ảnh';

  @override
  String get tagGroupCompanion => 'Đi cùng';

  @override
  String get tagGroupPurpose => 'Mục đích';

  @override
  String get tagGroupVibe => 'Không khí';

  @override
  String get ownerReply => 'Phản hồi từ chủ địa điểm';

  @override
  String get hiddenBadge => 'Đã bị ẩn';

  @override
  String get reviewPhoto => 'Ảnh review';

  @override
  String get saveToCollection => 'Lưu vào bộ sưu tập';

  @override
  String get newCollectionAction => 'Tạo bộ sưu tập mới';

  @override
  String get noCollectionsYet => 'Bạn chưa có bộ sưu tập nào.';

  @override
  String placeCountPublic(int count) {
    return '$count địa điểm · Công khai';
  }

  @override
  String placeCountPrivate(int count) {
    return '$count địa điểm · Riêng tư';
  }

  @override
  String get noPlacesShort => 'Chưa có địa điểm';

  @override
  String get collectionEmptyHint =>
      'Mở một địa điểm và chọn \"Lưu vào bộ sưu tập\".';

  @override
  String get removeFromCollection => 'Bỏ khỏi bộ sưu tập';

  @override
  String get collectionOptions => 'Tuỳ chọn bộ sưu tập';

  @override
  String get deleteCollectionQ => 'Xoá bộ sưu tập?';

  @override
  String get placesStayInApp => 'Các địa điểm vẫn còn trong ứng dụng.';

  @override
  String get edit => 'Sửa';

  @override
  String get deleteCollection => 'Xoá bộ sưu tập';

  @override
  String get editCollection => 'Sửa bộ sưu tập';

  @override
  String get newCollection => 'Bộ sưu tập mới';

  @override
  String get collectionName => 'Tên bộ sưu tập';

  @override
  String get nameRequired => 'Hãy đặt tên';

  @override
  String get descriptionOptional => 'Mô tả (không bắt buộc)';

  @override
  String get public => 'Công khai';

  @override
  String get publicHint => 'Người khác xem được trên hồ sơ của bạn';

  @override
  String get saveAndPlan => 'Lưu và lên kế hoạch';

  @override
  String get savedSignInPrompt =>
      'Đăng nhập để lưu địa điểm, tạo bộ sưu tập và lên lịch trình chuyến đi.';

  @override
  String get trips => 'Chuyến đi';

  @override
  String get noSavedPlaces => 'Chưa lưu địa điểm nào';

  @override
  String get savePlaceHint => 'Chạm biểu tượng 🔖 trên trang địa điểm để lưu.';

  @override
  String get noSavedReviews => 'Chưa lưu review nào';

  @override
  String get noCollections => 'Chưa có bộ sưu tập';

  @override
  String get collectionsHint =>
      'Gom các địa điểm theo chủ đề: \"Cà phê làm việc\", \"Ăn vặt Hội An\"…';

  @override
  String get tripSuggestion => 'Gợi ý lịch trình';

  @override
  String get tripSuggestionSubtitle =>
      'Chọn thành phố và số ngày, LocalGo lên kế hoạch';

  @override
  String get createTrip => 'Tạo chuyến đi';

  @override
  String get noTrips => 'Chưa có chuyến đi';

  @override
  String get noTripsHint =>
      'Tạo lịch trình, thêm địa điểm và sắp xếp theo từng ngày.';

  @override
  String get followers => 'Người theo dõi';

  @override
  String get noFollowers => 'Chưa có người theo dõi';

  @override
  String get notFollowingAnyone => 'Chưa theo dõi ai';

  @override
  String get topReviewers => 'Reviewer nổi bật';

  @override
  String points(int points) {
    return '$points điểm';
  }

  @override
  String get profile => 'Hồ sơ';

  @override
  String get reportUser => 'Báo cáo người dùng';

  @override
  String get contributionPoints => 'Điểm đóng góp';

  @override
  String get follow => 'Theo dõi';

  @override
  String dayNWithDate(Object day, Object date) {
    return 'Ngày $day ($date)';
  }

  @override
  String get unscheduled => 'Chưa xếp lịch';

  @override
  String get planWithLocalGo => 'Lên kế hoạch bằng LocalGo';

  @override
  String addedToTrip(Object trip) {
    return 'Đã thêm vào \"$trip\"';
  }

  @override
  String chooseDayFor(Object trip) {
    return 'Chọn ngày · $trip';
  }

  @override
  String dayN(Object day) {
    return 'Ngày $day';
  }

  @override
  String get createNewTrip => 'Tạo chuyến đi mới';

  @override
  String get noTripsYet => 'Bạn chưa có chuyến đi nào.';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    return '$start – $end · $count địa điểm';
  }

  @override
  String get stopNoteHint => 'Ghi chú (giờ đến, món nên thử…)';

  @override
  String get deleteTripQ => 'Xoá chuyến đi?';

  @override
  String get viewItinerary => 'Xem lịch trình';

  @override
  String get viewOnMap => 'Xem trên bản đồ';

  @override
  String get share => 'Chia sẻ';

  @override
  String get tripOptions => 'Tuỳ chọn chuyến đi';

  @override
  String get editDetails => 'Sửa thông tin';

  @override
  String get deleteTrip => 'Xoá chuyến đi';

  @override
  String get private => 'Riêng tư';

  @override
  String get stopOptions => 'Tuỳ chọn điểm dừng';

  @override
  String get moveToAnotherDay => 'Chuyển sang ngày khác';

  @override
  String get note => 'Ghi chú';

  @override
  String get removeFromTrip => 'Bỏ khỏi chuyến đi';

  @override
  String get add => 'Thêm';

  @override
  String get noUnscheduledPlaces => 'Không có địa điểm chờ xếp lịch.';

  @override
  String get noPlacesForDay => 'Chưa có địa điểm cho ngày này.';

  @override
  String get noPlacesToShow => 'Chưa có địa điểm để hiển thị';

  @override
  String get chooseTripDates => 'Chọn ngày đi và ngày về';

  @override
  String tripMaxDays(Object max) {
    return 'Chuyến đi tối đa $max ngày';
  }

  @override
  String get pleaseChooseTripDates => 'Hãy chọn ngày đi và ngày về';

  @override
  String get editTrip => 'Sửa chuyến đi';

  @override
  String get newTrip => 'Chuyến đi mới';

  @override
  String get tripName => 'Tên chuyến đi';

  @override
  String get tripNameRequired => 'Hãy đặt tên chuyến đi';

  @override
  String get destinationOptional => 'Điểm đến (không bắt buộc)';

  @override
  String get chooseDatesRange => 'Chọn ngày đi – ngày về';

  @override
  String get shortenTripWarning =>
      'Rút ngắn chuyến đi: địa điểm ở các ngày bị bỏ sẽ chuyển sang \"Chưa xếp lịch\".';

  @override
  String tripTitleCityDays(Object city, int days) {
    return '$city $days ngày';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    return '$name ($count địa điểm)';
  }

  @override
  String get numberOfDays => 'Số ngày';

  @override
  String get oneDayLess => 'Bớt một ngày';

  @override
  String get oneDayMore => 'Thêm một ngày';

  @override
  String get departureDate => 'Ngày khởi hành';

  @override
  String get interestsMax5 => 'Sở thích (tối đa 5)';

  @override
  String get planningItinerary => 'Đang lên lịch trình…';

  @override
  String get morning => 'Buổi sáng';

  @override
  String get lunch => 'Bữa trưa';

  @override
  String get afternoon => 'Buổi chiều';

  @override
  String get evening => 'Buổi tối';

  @override
  String get notEnoughPlaces => 'Chưa đủ địa điểm để gợi ý';

  @override
  String get notEnoughPlacesHint =>
      'Thành phố này chưa có địa điểm phù hợp. Hãy thử nơi khác.';

  @override
  String partialItinerary(Object city, int days) {
    return '$city hiện chỉ đủ địa điểm cho $days ngày. Các ngày còn lại để trống để bạn tự thêm.';
  }

  @override
  String get saveAsTrip => 'Lưu thành chuyến đi';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo ngôn ngữ của máy';

  @override
  String get catAttraction => 'Điểm tham quan';

  @override
  String get catBar => 'Bar & Pub';

  @override
  String get catCafe => 'Quán cà phê';

  @override
  String get catEntertainment => 'Vui chơi giải trí';

  @override
  String get catHotel => 'Lưu trú';

  @override
  String get catNature => 'Thiên nhiên';

  @override
  String get catRestaurant => 'Nhà hàng';

  @override
  String get catShopping => 'Mua sắm';

  @override
  String get catStreetFood => 'Ẩm thực đường phố';

  @override
  String get tagBeautifulSpace => 'Không gian đẹp';

  @override
  String get tagBudget => 'Tiết kiệm';

  @override
  String get tagCheap => 'Giá rẻ';

  @override
  String get tagCheckIn => 'Check-in';

  @override
  String get tagDate => 'Hẹn hò';

  @override
  String get tagFood => 'Ăn uống';

  @override
  String get tagGreatView => 'View đẹp';

  @override
  String get tagHiddenGem => 'Hidden Gem';

  @override
  String get tagLocalCulture => 'Văn hoá địa phương';

  @override
  String get tagQuiet => 'Yên tĩnh';

  @override
  String get tagSolo => 'Du lịch một mình';

  @override
  String get tagTasty => 'Đồ ăn ngon';

  @override
  String get tagWithFamily => 'Đi cùng gia đình';

  @override
  String get tagWithFriends => 'Đi cùng bạn bè';

  @override
  String get tagWorkFriendly => 'Thích hợp làm việc';

  @override
  String packageName(int days) {
    return 'Nổi bật $days ngày';
  }
}
