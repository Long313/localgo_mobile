import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @navExplore.
  ///
  /// In vi, this message translates to:
  /// **'Khám phá'**
  String get navExplore;

  /// No description provided for @navMap.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ'**
  String get navMap;

  /// No description provided for @navCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo'**
  String get navCreate;

  /// No description provided for @navSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu'**
  String get navSaved;

  /// No description provided for @navProfile.
  ///
  /// In vi, this message translates to:
  /// **'Cá nhân'**
  String get navProfile;

  /// No description provided for @adLabel.
  ///
  /// In vi, this message translates to:
  /// **'Quảng cáo'**
  String get adLabel;

  /// No description provided for @mapYourLocation.
  ///
  /// In vi, this message translates to:
  /// **'Vị trí của bạn'**
  String get mapYourLocation;

  /// No description provided for @errTimeout.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối quá thời gian. Vui lòng thử lại.'**
  String get errTimeout;

  /// No description provided for @errNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối máy chủ. Kiểm tra kết nối mạng.'**
  String get errNetwork;

  /// No description provided for @errGeneric.
  ///
  /// In vi, this message translates to:
  /// **'Đã có lỗi xảy ra. Vui lòng thử lại.'**
  String get errGeneric;

  /// No description provided for @errInvalidResponse.
  ///
  /// In vi, this message translates to:
  /// **'Phản hồi từ máy chủ không hợp lệ.'**
  String get errInvalidResponse;

  /// No description provided for @errWrongPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu không đúng.'**
  String get errWrongPassword;

  /// No description provided for @errSignInFailed.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập không thành công. Vui lòng thử lại.'**
  String get errSignInFailed;

  /// No description provided for @errSocialDisabled.
  ///
  /// In vi, this message translates to:
  /// **'Cách đăng nhập này chưa được bật.'**
  String get errSocialDisabled;

  /// No description provided for @errSocialUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được Google / Apple. Vui lòng thử lại sau.'**
  String get errSocialUnavailable;

  /// No description provided for @errSocialEmailRequired.
  ///
  /// In vi, this message translates to:
  /// **'Cần chia sẻ email để tạo tài khoản LocalGo.'**
  String get errSocialEmailRequired;

  /// No description provided for @errRetry.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng thử lại.'**
  String get errRetry;

  /// No description provided for @errValidation.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin chưa hợp lệ. Vui lòng kiểm tra lại.'**
  String get errValidation;

  /// No description provided for @errEmailTaken.
  ///
  /// In vi, this message translates to:
  /// **'Email này đã được đăng ký.'**
  String get errEmailTaken;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In vi, this message translates to:
  /// **'Email hoặc mật khẩu không đúng.'**
  String get errInvalidCredentials;

  /// No description provided for @errAccountSuspended.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản đã bị tạm khóa.'**
  String get errAccountSuspended;

  /// No description provided for @errInvalidCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã không đúng hoặc đã hết hạn.'**
  String get errInvalidCode;

  /// No description provided for @errTooManyAttempts.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nhập sai quá nhiều lần. Hãy yêu cầu mã mới.'**
  String get errTooManyAttempts;

  /// No description provided for @errResendWait.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng đợi 1 phút trước khi gửi lại mã.'**
  String get errResendWait;

  /// No description provided for @errTooFast.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thao tác quá nhanh. Vui lòng thử lại sau.'**
  String get errTooFast;

  /// No description provided for @errEmailNotVerified.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng xác thực email trước.'**
  String get errEmailNotVerified;

  /// No description provided for @errImageType.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ hỗ trợ ảnh JPEG, PNG hoặc WebP.'**
  String get errImageType;

  /// No description provided for @errImageTooLarge.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh quá lớn (tối đa 10MB).'**
  String get errImageTooLarge;

  /// No description provided for @errPlaceNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy địa điểm.'**
  String get errPlaceNotFound;

  /// No description provided for @errSignInRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng đăng nhập để tiếp tục.'**
  String get errSignInRequired;

  /// No description provided for @errSessionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.'**
  String get errSessionExpired;

  /// No description provided for @errReviewExists.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã review địa điểm này. Hãy sửa review cũ.'**
  String get errReviewExists;

  /// No description provided for @errReviewDailyLimit.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã đạt giới hạn review trong ngày.'**
  String get errReviewDailyLimit;

  /// No description provided for @errReviewNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy review.'**
  String get errReviewNotFound;

  /// No description provided for @errReviewEditForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể sửa review này.'**
  String get errReviewEditForbidden;

  /// No description provided for @errReviewDeleteForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể xoá review này.'**
  String get errReviewDeleteForbidden;

  /// No description provided for @errLikeOwnReview.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể thích review của chính mình.'**
  String get errLikeOwnReview;

  /// No description provided for @errInvalidVisitDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày ghé thăm không hợp lệ.'**
  String get errInvalidVisitDate;

  /// No description provided for @errInvalidTag.
  ///
  /// In vi, this message translates to:
  /// **'Tag không hợp lệ.'**
  String get errInvalidTag;

  /// No description provided for @errTooManyTags.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tối đa 10 tag.'**
  String get errTooManyTags;

  /// No description provided for @errInvalidImage.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh không hợp lệ.'**
  String get errInvalidImage;

  /// No description provided for @errCommentNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy bình luận.'**
  String get errCommentNotFound;

  /// No description provided for @errCommentDeleteForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể xoá bình luận này.'**
  String get errCommentDeleteForbidden;

  /// No description provided for @errCollectionNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy bộ sưu tập.'**
  String get errCollectionNotFound;

  /// No description provided for @errCollectionForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể sửa bộ sưu tập này.'**
  String get errCollectionForbidden;

  /// No description provided for @errCollectionLimit.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã có tối đa 50 bộ sưu tập.'**
  String get errCollectionLimit;

  /// No description provided for @errCollectionFull.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập đã đủ 500 địa điểm.'**
  String get errCollectionFull;

  /// No description provided for @errTripNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy chuyến đi.'**
  String get errTripNotFound;

  /// No description provided for @errTripForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể sửa chuyến đi này.'**
  String get errTripForbidden;

  /// No description provided for @errTripStopMissing.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm này không còn trong chuyến đi.'**
  String get errTripStopMissing;

  /// No description provided for @errTripDates.
  ///
  /// In vi, this message translates to:
  /// **'Ngày về phải sau hoặc bằng ngày đi.'**
  String get errTripDates;

  /// No description provided for @errTripTooLong.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi tối đa 30 ngày.'**
  String get errTripTooLong;

  /// No description provided for @errTripFull.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi đã đủ 100 địa điểm.'**
  String get errTripFull;

  /// No description provided for @errTripDayMissing.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi không có ngày này.'**
  String get errTripDayMissing;

  /// No description provided for @errTripChanged.
  ///
  /// In vi, this message translates to:
  /// **'Lịch trình vừa thay đổi. Hãy tải lại và thử lại.'**
  String get errTripChanged;

  /// No description provided for @errFollowSelf.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể tự theo dõi chính mình.'**
  String get errFollowSelf;

  /// No description provided for @errUserNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy người dùng.'**
  String get errUserNotFound;

  /// No description provided for @errAlreadyReported.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã báo cáo nội dung này.'**
  String get errAlreadyReported;

  /// No description provided for @errContentGone.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung không còn tồn tại.'**
  String get errContentGone;

  /// No description provided for @errPlaceEditForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể sửa địa điểm này.'**
  String get errPlaceEditForbidden;

  /// No description provided for @errPlaceManaged.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm này đã có doanh nghiệp quản lý.'**
  String get errPlaceManaged;

  /// No description provided for @errClaimPending.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã gửi yêu cầu cho địa điểm này, đang chờ duyệt.'**
  String get errClaimPending;

  /// No description provided for @errClaimLimit.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đang có quá nhiều yêu cầu chờ duyệt.'**
  String get errClaimLimit;

  /// No description provided for @errClaimNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy yêu cầu.'**
  String get errClaimNotFound;

  /// No description provided for @errClaimDecided.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu này đã được xử lý.'**
  String get errClaimDecided;

  /// No description provided for @errManagerNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Người dùng này không quản lý địa điểm.'**
  String get errManagerNotFound;

  /// No description provided for @errReviewOwnPlace.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể review địa điểm mình quản lý.'**
  String get errReviewOwnPlace;

  /// No description provided for @errReplyForbidden.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ chủ địa điểm đã xác minh mới trả lời được.'**
  String get errReplyForbidden;

  /// No description provided for @errReplyNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Review này chưa có phản hồi.'**
  String get errReplyNotFound;

  /// No description provided for @errInvalidPackage.
  ///
  /// In vi, this message translates to:
  /// **'Gói quảng bá không hợp lệ.'**
  String get errInvalidPackage;

  /// No description provided for @errPromotionDates.
  ///
  /// In vi, this message translates to:
  /// **'Ngày bắt đầu phải từ hôm nay đến 60 ngày tới.'**
  String get errPromotionDates;

  /// No description provided for @errPromotionOverlap.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian trùng với một chiến dịch khác của địa điểm.'**
  String get errPromotionOverlap;

  /// No description provided for @errPromotionNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy chiến dịch.'**
  String get errPromotionNotFound;

  /// No description provided for @errPromotionNotCancellable.
  ///
  /// In vi, this message translates to:
  /// **'Chiến dịch đã kết thúc hoặc đã được xử lý.'**
  String get errPromotionNotCancellable;

  /// No description provided for @errPromotionDecided.
  ///
  /// In vi, this message translates to:
  /// **'Chiến dịch đã được xử lý.'**
  String get errPromotionDecided;

  /// No description provided for @errPromotionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Chiến dịch đã qua ngày kết thúc.'**
  String get errPromotionExpired;

  /// No description provided for @errPromotionNotPayable.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ thanh toán được chiến dịch đã được duyệt và chưa kết thúc.'**
  String get errPromotionNotPayable;

  /// No description provided for @errPromotionPaid.
  ///
  /// In vi, this message translates to:
  /// **'Chiến dịch này đã được thanh toán.'**
  String get errPromotionPaid;

  /// No description provided for @errPaymentUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán trực tuyến đang tạm ngưng.'**
  String get errPaymentUnavailable;

  /// No description provided for @errPaymentProvider.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được cổng thanh toán. Vui lòng thử lại sau.'**
  String get errPaymentProvider;

  /// No description provided for @errDuplicateImage.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh bị trùng.'**
  String get errDuplicateImage;

  /// No description provided for @timeJustNow.
  ///
  /// In vi, this message translates to:
  /// **'vừa xong'**
  String get timeJustNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In vi, this message translates to:
  /// **'{minutes} phút trước'**
  String timeMinutesAgo(int minutes);

  /// No description provided for @timeHoursAgo.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ trước'**
  String timeHoursAgo(int hours);

  /// No description provided for @timeDaysAgo.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày trước'**
  String timeDaysAgo(int days);

  /// No description provided for @valEmailRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập email'**
  String get valEmailRequired;

  /// No description provided for @valEmailInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Email không hợp lệ'**
  String get valEmailInvalid;

  /// No description provided for @valPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu'**
  String get valPasswordRequired;

  /// No description provided for @valPasswordRule.
  ///
  /// In vi, this message translates to:
  /// **'Tối thiểu 8 ký tự, gồm cả chữ và số'**
  String get valPasswordRule;

  /// No description provided for @valThisField.
  ///
  /// In vi, this message translates to:
  /// **'Trường này'**
  String get valThisField;

  /// No description provided for @valRequired.
  ///
  /// In vi, this message translates to:
  /// **'{label} không được để trống'**
  String valRequired(Object label);

  /// No description provided for @valNameMin.
  ///
  /// In vi, this message translates to:
  /// **'Tên tối thiểu 2 ký tự'**
  String get valNameMin;

  /// No description provided for @valNameMax.
  ///
  /// In vi, this message translates to:
  /// **'Tên tối đa 60 ký tự'**
  String get valNameMax;

  /// No description provided for @valCodeSixDigits.
  ///
  /// In vi, this message translates to:
  /// **'Mã gồm 6 chữ số'**
  String get valCodeSixDigits;

  /// No description provided for @avatarOf.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh đại diện của {name}'**
  String avatarOf(Object name);

  /// No description provided for @loading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải'**
  String get loading;

  /// No description provided for @loadMoreFailed.
  ///
  /// In vi, this message translates to:
  /// **'Tải thêm thất bại. Thử lại'**
  String get loadMoreFailed;

  /// No description provided for @ratingOutOfFive.
  ///
  /// In vi, this message translates to:
  /// **'{rating} trên 5 sao'**
  String ratingOutOfFive(Object rating);

  /// No description provided for @rating1.
  ///
  /// In vi, this message translates to:
  /// **'Rất tệ'**
  String get rating1;

  /// No description provided for @rating2.
  ///
  /// In vi, this message translates to:
  /// **'Tệ'**
  String get rating2;

  /// No description provided for @rating3.
  ///
  /// In vi, this message translates to:
  /// **'Bình thường'**
  String get rating3;

  /// No description provided for @rating4.
  ///
  /// In vi, this message translates to:
  /// **'Tốt'**
  String get rating4;

  /// No description provided for @rating5.
  ///
  /// In vi, this message translates to:
  /// **'Tuyệt vời'**
  String get rating5;

  /// No description provided for @tapToRate.
  ///
  /// In vi, this message translates to:
  /// **'Chạm để chấm điểm'**
  String get tapToRate;

  /// No description provided for @errorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã có lỗi xảy ra'**
  String get errorTitle;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @errorPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi: {message}'**
  String errorPrefix(Object message);

  /// No description provided for @signIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get signIn;

  /// No description provided for @welcomeBack.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng bạn quay lại LocalGo'**
  String get welcomeBack;

  /// No description provided for @password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In vi, this message translates to:
  /// **'Hiện mật khẩu'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mật khẩu'**
  String get hidePassword;

  /// No description provided for @forgotPasswordQ.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu?'**
  String get forgotPasswordQ;

  /// No description provided for @noAccountRegister.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản? Đăng ký'**
  String get noAccountRegister;

  /// No description provided for @forgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập email đã đăng ký, chúng tôi sẽ gửi mã đặt lại mật khẩu.'**
  String get forgotPasswordHint;

  /// No description provided for @sendCode.
  ///
  /// In vi, this message translates to:
  /// **'Gửi mã'**
  String get sendCode;

  /// No description provided for @passwordChanged.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi mật khẩu. Vui lòng đăng nhập lại.'**
  String get passwordChanged;

  /// No description provided for @resetPassword.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại mật khẩu'**
  String get resetPassword;

  /// No description provided for @resetCodeSent.
  ///
  /// In vi, this message translates to:
  /// **'Nếu {email} đã đăng ký, mã 6 số đã được gửi tới email này.'**
  String resetCodeSent(Object email);

  /// No description provided for @changePassword.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu'**
  String get changePassword;

  /// No description provided for @verificationCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã xác thực'**
  String get verificationCode;

  /// No description provided for @newPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới'**
  String get newPassword;

  /// No description provided for @createAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản'**
  String get createAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ trải nghiệm và khám phá địa điểm địa phương'**
  String get registerSubtitle;

  /// No description provided for @register.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get register;

  /// No description provided for @displayName.
  ///
  /// In vi, this message translates to:
  /// **'Tên hiển thị'**
  String get displayName;

  /// No description provided for @haveAccountSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đã có tài khoản? Đăng nhập'**
  String get haveAccountSignIn;

  /// No description provided for @or.
  ///
  /// In vi, this message translates to:
  /// **'hoặc'**
  String get or;

  /// No description provided for @continueWithGoogle.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục với Apple'**
  String get continueWithApple;

  /// No description provided for @tagline.
  ///
  /// In vi, this message translates to:
  /// **'Đi đâu cũng có người địa phương chỉ đường'**
  String get tagline;

  /// No description provided for @emailVerified.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác thực email'**
  String get emailVerified;

  /// No description provided for @newCodeSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi mã mới tới email của bạn'**
  String get newCodeSent;

  /// No description provided for @yourEmail.
  ///
  /// In vi, this message translates to:
  /// **'email của bạn'**
  String get yourEmail;

  /// No description provided for @verifyEmail.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực email'**
  String get verifyEmail;

  /// No description provided for @enterCodeSentTo.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã 6 số đã gửi tới {email}'**
  String enterCodeSentTo(Object email);

  /// No description provided for @verify.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực'**
  String get verify;

  /// No description provided for @resendCode.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lại mã'**
  String get resendCode;

  /// No description provided for @later.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get later;

  /// No description provided for @bizNoPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa quản lý địa điểm nào'**
  String get bizNoPlaces;

  /// No description provided for @bizNoPlacesHint.
  ///
  /// In vi, this message translates to:
  /// **'Mở trang địa điểm của bạn và chọn \"Bạn là chủ địa điểm này?\" để gửi yêu cầu xác minh.'**
  String get bizNoPlacesHint;

  /// No description provided for @bizMyPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm của tôi'**
  String get bizMyPlaces;

  /// No description provided for @bizVerificationRequests.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu xác minh'**
  String get bizVerificationRequests;

  /// No description provided for @business.
  ///
  /// In vi, this message translates to:
  /// **'Doanh nghiệp'**
  String get business;

  /// No description provided for @photoOf.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh {name}'**
  String photoOf(Object name);

  /// No description provided for @hidden.
  ///
  /// In vi, this message translates to:
  /// **'Đang bị ẩn'**
  String get hidden;

  /// No description provided for @unrepliedReviews.
  ///
  /// In vi, this message translates to:
  /// **'{count} review chưa trả lời'**
  String unrepliedReviews(int count);

  /// No description provided for @allReviewsAnswered.
  ///
  /// In vi, this message translates to:
  /// **'Đã trả lời hết review'**
  String get allReviewsAnswered;

  /// No description provided for @placeGone.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm không còn tồn tại'**
  String get placeGone;

  /// No description provided for @claimSentOn.
  ///
  /// In vi, this message translates to:
  /// **'{business} · gửi ngày {date}'**
  String claimSentOn(Object business, Object date);

  /// No description provided for @feedbackFromLocalGo.
  ///
  /// In vi, this message translates to:
  /// **'Phản hồi từ LocalGo: {note}'**
  String feedbackFromLocalGo(Object note);

  /// No description provided for @withdrawRequest.
  ///
  /// In vi, this message translates to:
  /// **'Rút yêu cầu'**
  String get withdrawRequest;

  /// No description provided for @withdrawRequestQ.
  ///
  /// In vi, this message translates to:
  /// **'Rút yêu cầu xác minh?'**
  String get withdrawRequestQ;

  /// No description provided for @no.
  ///
  /// In vi, this message translates to:
  /// **'Không'**
  String get no;

  /// No description provided for @replyToReviews.
  ///
  /// In vi, this message translates to:
  /// **'Trả lời review'**
  String get replyToReviews;

  /// No description provided for @unanswered.
  ///
  /// In vi, this message translates to:
  /// **'Chưa trả lời'**
  String get unanswered;

  /// No description provided for @all.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get all;

  /// No description provided for @noReviewsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có review'**
  String get noReviewsYet;

  /// No description provided for @newReviewsToAnswerAppearHere.
  ///
  /// In vi, this message translates to:
  /// **'Review mới cần phản hồi sẽ xuất hiện ở đây.'**
  String get newReviewsToAnswerAppearHere;

  /// No description provided for @guestReviewsAppearHere.
  ///
  /// In vi, this message translates to:
  /// **'Review của khách sẽ xuất hiện ở đây.'**
  String get guestReviewsAppearHere;

  /// No description provided for @report.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo'**
  String get report;

  /// No description provided for @deleteReply.
  ///
  /// In vi, this message translates to:
  /// **'Xoá phản hồi'**
  String get deleteReply;

  /// No description provided for @editReply.
  ///
  /// In vi, this message translates to:
  /// **'Sửa phản hồi'**
  String get editReply;

  /// No description provided for @reply.
  ///
  /// In vi, this message translates to:
  /// **'Trả lời'**
  String get reply;

  /// No description provided for @replyPosted.
  ///
  /// In vi, this message translates to:
  /// **'Đã đăng phản hồi'**
  String get replyPosted;

  /// No description provided for @deleteReplyQ.
  ///
  /// In vi, this message translates to:
  /// **'Xoá phản hồi?'**
  String get deleteReplyQ;

  /// No description provided for @guestReviewKept.
  ///
  /// In vi, this message translates to:
  /// **'Review của khách vẫn được giữ nguyên.'**
  String get guestReviewKept;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In vi, this message translates to:
  /// **'Xoá'**
  String get delete;

  /// No description provided for @publicReply.
  ///
  /// In vi, this message translates to:
  /// **'Phản hồi công khai'**
  String get publicReply;

  /// No description provided for @publicReplyHint.
  ///
  /// In vi, this message translates to:
  /// **'Mọi người đều thấy phản hồi này dưới review, kèm nhãn \"Phản hồi từ chủ địa điểm\".'**
  String get publicReplyHint;

  /// No description provided for @replyPlaceholder.
  ///
  /// In vi, this message translates to:
  /// **'Cảm ơn bạn đã ghé quán…'**
  String get replyPlaceholder;

  /// No description provided for @postReply.
  ///
  /// In vi, this message translates to:
  /// **'Đăng phản hồi'**
  String get postReply;

  /// No description provided for @claimSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi yêu cầu. LocalGo sẽ liên hệ để xác minh.'**
  String get claimSent;

  /// No description provided for @claimTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận chủ địa điểm'**
  String get claimTitle;

  /// No description provided for @claimExplainer.
  ///
  /// In vi, this message translates to:
  /// **'Sau khi được xác minh, bạn có thể cập nhật thông tin, trả lời review và xem thống kê của địa điểm. Doanh nghiệp không thể xoá hay ẩn review.'**
  String get claimExplainer;

  /// No description provided for @businessName.
  ///
  /// In vi, this message translates to:
  /// **'Tên doanh nghiệp'**
  String get businessName;

  /// No description provided for @minTwoChars.
  ///
  /// In vi, this message translates to:
  /// **'Tối thiểu 2 ký tự'**
  String get minTwoChars;

  /// No description provided for @yourRole.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò của bạn'**
  String get yourRole;

  /// No description provided for @yourRoleHint.
  ///
  /// In vi, this message translates to:
  /// **'Chủ quán, quản lý…'**
  String get yourRoleHint;

  /// No description provided for @businessPhone.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại doanh nghiệp'**
  String get businessPhone;

  /// No description provided for @businessPhoneHint.
  ///
  /// In vi, this message translates to:
  /// **'LocalGo gọi số này để xác minh'**
  String get businessPhoneHint;

  /// No description provided for @phone.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get phone;

  /// No description provided for @phoneInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại không hợp lệ'**
  String get phoneInvalid;

  /// No description provided for @noteOptional.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú (không bắt buộc)'**
  String get noteOptional;

  /// No description provided for @claimNoteHint.
  ///
  /// In vi, this message translates to:
  /// **'Giấy phép kinh doanh, thời gian liên hệ phù hợp…'**
  String get claimNoteHint;

  /// No description provided for @sendVerificationRequest.
  ///
  /// In vi, this message translates to:
  /// **'Gửi yêu cầu xác minh'**
  String get sendVerificationRequest;

  /// No description provided for @editInfo.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa thông tin'**
  String get editInfo;

  /// No description provided for @monday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 2'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 3'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 4'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 5'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 6'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In vi, this message translates to:
  /// **'Thứ 7'**
  String get saturday;

  /// No description provided for @hoursMustDiffer.
  ///
  /// In vi, this message translates to:
  /// **'Giờ mở và giờ đóng cửa phải khác nhau'**
  String get hoursMustDiffer;

  /// No description provided for @changesSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu thay đổi'**
  String get changesSaved;

  /// No description provided for @about.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu'**
  String get about;

  /// No description provided for @websiteScheme.
  ///
  /// In vi, this message translates to:
  /// **'Website phải bắt đầu bằng http:// hoặc https://'**
  String get websiteScheme;

  /// No description provided for @priceLevel.
  ///
  /// In vi, this message translates to:
  /// **'Mức giá'**
  String get priceLevel;

  /// No description provided for @unknown.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ'**
  String get unknown;

  /// No description provided for @openingHours.
  ///
  /// In vi, this message translates to:
  /// **'Giờ mở cửa'**
  String get openingHours;

  /// No description provided for @multiSlotWarning.
  ///
  /// In vi, this message translates to:
  /// **'Một số ngày đang có nhiều khung giờ. Nếu bạn đổi giờ ở đây, mỗi ngày sẽ chỉ còn một khung giờ.'**
  String get multiSlotWarning;

  /// No description provided for @saveChanges.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thay đổi'**
  String get saveChanges;

  /// No description provided for @opensOn.
  ///
  /// In vi, this message translates to:
  /// **'Giờ mở {day}'**
  String opensOn(Object day);

  /// No description provided for @closesOn.
  ///
  /// In vi, this message translates to:
  /// **'Giờ đóng {day}'**
  String closesOn(Object day);

  /// No description provided for @closed.
  ///
  /// In vi, this message translates to:
  /// **'Đóng cửa'**
  String get closed;

  /// No description provided for @managePlace.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý địa điểm'**
  String get managePlace;

  /// No description provided for @days7.
  ///
  /// In vi, this message translates to:
  /// **'7 ngày'**
  String get days7;

  /// No description provided for @days30.
  ///
  /// In vi, this message translates to:
  /// **'30 ngày'**
  String get days30;

  /// No description provided for @days90.
  ///
  /// In vi, this message translates to:
  /// **'90 ngày'**
  String get days90;

  /// No description provided for @views.
  ///
  /// In vi, this message translates to:
  /// **'Lượt xem'**
  String get views;

  /// No description provided for @newSaves.
  ///
  /// In vi, this message translates to:
  /// **'Lượt lưu mới'**
  String get newSaves;

  /// No description provided for @newReviews.
  ///
  /// In vi, this message translates to:
  /// **'Review mới'**
  String get newReviews;

  /// No description provided for @reviewsAndSaves.
  ///
  /// In vi, this message translates to:
  /// **'{reviews} review · {saves} lượt lưu'**
  String reviewsAndSaves(int reviews, int saves);

  /// No description provided for @viewsPerDay.
  ///
  /// In vi, this message translates to:
  /// **'Lượt xem theo ngày'**
  String get viewsPerDay;

  /// No description provided for @ratingDistribution.
  ///
  /// In vi, this message translates to:
  /// **'Phân bố đánh giá'**
  String get ratingDistribution;

  /// No description provided for @analyticsPrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Số liệu tổng hợp ẩn danh — không chứa thông tin cá nhân của người dùng.'**
  String get analyticsPrivacy;

  /// No description provided for @noViewsInPeriod.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có lượt xem trong giai đoạn này.'**
  String get noViewsInPeriod;

  /// No description provided for @viewsChartLabel.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ lượt xem, cao nhất {peak} lượt một ngày'**
  String viewsChartLabel(Object peak);

  /// No description provided for @peakPerDay.
  ///
  /// In vi, this message translates to:
  /// **'Cao nhất: {peak} lượt/ngày'**
  String peakPerDay(Object peak);

  /// No description provided for @allAnswered.
  ///
  /// In vi, this message translates to:
  /// **'Đã trả lời hết'**
  String get allAnswered;

  /// No description provided for @unrepliedCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} review chưa trả lời'**
  String unrepliedCount(int count);

  /// No description provided for @editInfoSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu, liên hệ, giờ mở cửa'**
  String get editInfoSubtitle;

  /// No description provided for @promotion.
  ///
  /// In vi, this message translates to:
  /// **'Quảng bá'**
  String get promotion;

  /// No description provided for @promotionSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị trong mục \"Được tài trợ\"'**
  String get promotionSubtitle;

  /// No description provided for @viewPublicPage.
  ///
  /// In vi, this message translates to:
  /// **'Xem trang công khai'**
  String get viewPublicPage;

  /// No description provided for @paymentPageFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang thanh toán.'**
  String get paymentPageFailed;

  /// No description provided for @paymentReceived.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận thanh toán. Chiến dịch chạy theo lịch đã đăng ký.'**
  String get paymentReceived;

  /// No description provided for @paymentNotReceived.
  ///
  /// In vi, this message translates to:
  /// **'Chưa nhận được thanh toán.'**
  String get paymentNotReceived;

  /// No description provided for @noTransactionYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có giao dịch nào.'**
  String get noTransactionYet;

  /// No description provided for @paymentCancelledOrExpired.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch đã huỷ hoặc hết hạn. Bạn có thể thanh toán lại.'**
  String get paymentCancelledOrExpired;

  /// No description provided for @requestPromotion.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký quảng bá'**
  String get requestPromotion;

  /// No description provided for @noCampaigns.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chiến dịch nào'**
  String get noCampaigns;

  /// No description provided for @noCampaignsHint.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký một gói để địa điểm xuất hiện trong mục \"Gợi ý nổi bật\".'**
  String get noCampaignsHint;

  /// No description provided for @promotionRequested.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi yêu cầu. Bạn sẽ nhận thông báo khi LocalGo duyệt.'**
  String get promotionRequested;

  /// No description provided for @promotionExplainer.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm được hiển thị trong mục \"Gợi ý nổi bật\" ở Khám phá, luôn kèm nhãn \"Được tài trợ\" và tách biệt với review. Quảng bá không ảnh hưởng tới điểm đánh giá.'**
  String get promotionExplainer;

  /// No description provided for @promotionPaymentExplainer.
  ///
  /// In vi, this message translates to:
  /// **'LocalGo duyệt yêu cầu trước; sau khi được duyệt, bạn thanh toán bằng chuyển khoản QR (PayOS) và chiến dịch chạy theo lịch đã đăng ký.'**
  String get promotionPaymentExplainer;

  /// No description provided for @paidOn.
  ///
  /// In vi, this message translates to:
  /// **'Đã thanh toán {date}'**
  String paidOn(Object date);

  /// No description provided for @payAmount.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán {amount}'**
  String payAmount(Object amount);

  /// No description provided for @alreadyPaidCheck.
  ///
  /// In vi, this message translates to:
  /// **'Đã thanh toán? Kiểm tra lại'**
  String get alreadyPaidCheck;

  /// No description provided for @feedbackFromLocalGo2.
  ///
  /// In vi, this message translates to:
  /// **'Phản hồi từ LocalGo: {note}'**
  String feedbackFromLocalGo2(Object note);

  /// No description provided for @stopCampaign.
  ///
  /// In vi, this message translates to:
  /// **'Dừng chiến dịch'**
  String get stopCampaign;

  /// No description provided for @cancelRequest.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ yêu cầu'**
  String get cancelRequest;

  /// No description provided for @stopCampaignQ.
  ///
  /// In vi, this message translates to:
  /// **'Dừng chiến dịch?'**
  String get stopCampaignQ;

  /// No description provided for @cancelPromotionQ.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ yêu cầu quảng bá?'**
  String get cancelPromotionQ;

  /// No description provided for @noAutoRefund.
  ///
  /// In vi, this message translates to:
  /// **'Khoản đã thanh toán không được hoàn lại tự động.'**
  String get noAutoRefund;

  /// No description provided for @agree.
  ///
  /// In vi, this message translates to:
  /// **'Đồng ý'**
  String get agree;

  /// No description provided for @choosePackage.
  ///
  /// In vi, this message translates to:
  /// **'Chọn gói quảng bá'**
  String get choosePackage;

  /// No description provided for @packageDaysPrice.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày · {price}'**
  String packageDaysPrice(int days, Object price);

  /// No description provided for @packageDays.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày'**
  String packageDays(int days);

  /// No description provided for @startDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày bắt đầu'**
  String get startDate;

  /// No description provided for @sendRequest.
  ///
  /// In vi, this message translates to:
  /// **'Gửi yêu cầu'**
  String get sendRequest;

  /// No description provided for @sponsoredContent.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung được tài trợ'**
  String get sponsoredContent;

  /// No description provided for @sponsored.
  ///
  /// In vi, this message translates to:
  /// **'Được tài trợ'**
  String get sponsored;

  /// No description provided for @featuredPicks.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý nổi bật'**
  String get featuredPicks;

  /// No description provided for @noRatingsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đánh giá'**
  String get noRatingsYet;

  /// No description provided for @statusPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ duyệt'**
  String get statusPending;

  /// No description provided for @statusRunning.
  ///
  /// In vi, this message translates to:
  /// **'Đang chạy'**
  String get statusRunning;

  /// No description provided for @statusAwaitingPayment.
  ///
  /// In vi, this message translates to:
  /// **'Chờ thanh toán'**
  String get statusAwaitingPayment;

  /// No description provided for @statusApproved.
  ///
  /// In vi, this message translates to:
  /// **'Đã duyệt'**
  String get statusApproved;

  /// No description provided for @statusRejected.
  ///
  /// In vi, this message translates to:
  /// **'Bị từ chối'**
  String get statusRejected;

  /// No description provided for @statusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ'**
  String get statusCancelled;

  /// No description provided for @shareExperience.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ trải nghiệm'**
  String get shareExperience;

  /// No description provided for @createSignInPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để viết review, đăng ảnh về nơi bạn đã đến.'**
  String get createSignInPrompt;

  /// No description provided for @createIntro.
  ///
  /// In vi, this message translates to:
  /// **'Review thật giúp cộng đồng chọn đúng nơi để đến.'**
  String get createIntro;

  /// No description provided for @createVerifyPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực email để bắt đầu viết review.'**
  String get createVerifyPrompt;

  /// No description provided for @writeReview.
  ///
  /// In vi, this message translates to:
  /// **'Viết review'**
  String get writeReview;

  /// No description provided for @places.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm'**
  String get places;

  /// No description provided for @feed.
  ///
  /// In vi, this message translates to:
  /// **'Bảng tin'**
  String get feed;

  /// No description provided for @following.
  ///
  /// In vi, this message translates to:
  /// **'Đang theo dõi'**
  String get following;

  /// No description provided for @placesEmptyHint.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm sẽ xuất hiện ở đây khi được cộng đồng đóng góp.'**
  String get placesEmptyHint;

  /// No description provided for @searchPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm địa điểm'**
  String get searchPlaces;

  /// No description provided for @searchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm quán, địa điểm, khu vực…'**
  String get searchHint;

  /// No description provided for @recentlyUpdated.
  ///
  /// In vi, this message translates to:
  /// **'Mới cập nhật'**
  String get recentlyUpdated;

  /// No description provided for @noReviewsAtAll.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có review nào'**
  String get noReviewsAtAll;

  /// No description provided for @feedEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Bảng tin trống'**
  String get feedEmpty;

  /// No description provided for @communityReviewsAppearHere.
  ///
  /// In vi, this message translates to:
  /// **'Review từ cộng đồng sẽ xuất hiện ở đây.'**
  String get communityReviewsAppearHere;

  /// No description provided for @followReviewersHint.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi các reviewer để xem review mới của họ ở đây.'**
  String get followReviewersHint;

  /// No description provided for @yourFeed.
  ///
  /// In vi, this message translates to:
  /// **'Bảng tin của bạn'**
  String get yourFeed;

  /// No description provided for @yourFeedSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập và theo dõi reviewer để xem trải nghiệm mới nhất của họ.'**
  String get yourFeedSignIn;

  /// No description provided for @locationNotGranted.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có quyền vị trí. Bạn vẫn có thể tìm theo thành phố hoặc kéo bản đồ.'**
  String get locationNotGranted;

  /// No description provided for @locationDeniedForever.
  ///
  /// In vi, this message translates to:
  /// **'Quyền vị trí đã bị tắt cho LocalGo.'**
  String get locationDeniedForever;

  /// No description provided for @openSettings.
  ///
  /// In vi, this message translates to:
  /// **'Mở cài đặt'**
  String get openSettings;

  /// No description provided for @turnOnGps.
  ///
  /// In vi, this message translates to:
  /// **'Hãy bật dịch vụ vị trí (GPS) trên thiết bị.'**
  String get turnOnGps;

  /// No description provided for @locationFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không lấy được vị trí. Vui lòng thử lại.'**
  String get locationFailed;

  /// No description provided for @searchCityHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm thành phố, khu vực…'**
  String get searchCityHint;

  /// No description provided for @filters.
  ///
  /// In vi, this message translates to:
  /// **'Bộ lọc'**
  String get filters;

  /// No description provided for @myLocation.
  ///
  /// In vi, this message translates to:
  /// **'Vị trí của tôi'**
  String get myLocation;

  /// No description provided for @list.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách'**
  String get list;

  /// No description provided for @noPlacesInArea.
  ///
  /// In vi, this message translates to:
  /// **'Không có địa điểm trong khu vực này'**
  String get noPlacesInArea;

  /// No description provided for @nearYouWithin.
  ///
  /// In vi, this message translates to:
  /// **'Gần bạn · trong {km} km'**
  String nearYouWithin(Object km);

  /// No description provided for @nearMapCenterWithin.
  ///
  /// In vi, this message translates to:
  /// **'Gần tâm bản đồ · trong {km} km'**
  String nearMapCenterWithin(Object km);

  /// No description provided for @noPlacesNearby.
  ///
  /// In vi, this message translates to:
  /// **'Không có địa điểm gần đây'**
  String get noPlacesNearby;

  /// No description provided for @noPlacesNearbyHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử tăng bán kính trong Bộ lọc hoặc chọn thành phố khác.'**
  String get noPlacesNearbyHint;

  /// No description provided for @noPlacesHereYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có địa điểm ở khu vực này'**
  String get noPlacesHereYet;

  /// No description provided for @placeCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} địa điểm'**
  String placeCount(int count);

  /// No description provided for @nearbyRadius.
  ///
  /// In vi, this message translates to:
  /// **'Bán kính danh sách \"Gần đây\"'**
  String get nearbyRadius;

  /// No description provided for @experienceAllRequired.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm (phải có tất cả)'**
  String get experienceAllRequired;

  /// No description provided for @reset.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In vi, this message translates to:
  /// **'Áp dụng'**
  String get apply;

  /// No description provided for @notifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get notifications;

  /// No description provided for @markAllRead.
  ///
  /// In vi, this message translates to:
  /// **'Đánh dấu tất cả đã đọc'**
  String get markAllRead;

  /// No description provided for @noNotifications.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thông báo'**
  String get noNotifications;

  /// No description provided for @noNotificationsHint.
  ///
  /// In vi, this message translates to:
  /// **'Lượt thích, bình luận, người theo dõi mới và phản hồi từ LocalGo sẽ xuất hiện ở đây.'**
  String get noNotificationsHint;

  /// No description provided for @unread.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đọc'**
  String get unread;

  /// No description provided for @enablePushTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bật thông báo đẩy'**
  String get enablePushTitle;

  /// No description provided for @enablePushBody.
  ///
  /// In vi, this message translates to:
  /// **'Biết ngay khi có người thích, bình luận hoặc theo dõi bạn, kể cả khi không mở ứng dụng.'**
  String get enablePushBody;

  /// No description provided for @enablePushDenied.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể bật thông báo trong Cài đặt của máy.'**
  String get enablePushDenied;

  /// No description provided for @enablePush.
  ///
  /// In vi, this message translates to:
  /// **'Bật thông báo'**
  String get enablePush;

  /// No description provided for @notificationsUnread.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo ({count} chưa đọc)'**
  String notificationsUnread(Object count);

  /// No description provided for @onboard1Title.
  ///
  /// In vi, this message translates to:
  /// **'Khám phá địa phương'**
  String get onboard1Title;

  /// No description provided for @onboard1Body.
  ///
  /// In vi, this message translates to:
  /// **'Tìm quán ăn, quán cà phê, điểm tham quan và những góc ít người biết.'**
  String get onboard1Body;

  /// No description provided for @onboard2Title.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm thật'**
  String get onboard2Title;

  /// No description provided for @onboard2Body.
  ///
  /// In vi, this message translates to:
  /// **'Đọc và chia sẻ review từ những người đã thực sự đến đó.'**
  String get onboard2Body;

  /// No description provided for @onboard3Title.
  ///
  /// In vi, this message translates to:
  /// **'Lưu và lên lịch trình'**
  String get onboard3Title;

  /// No description provided for @onboard3Body.
  ///
  /// In vi, this message translates to:
  /// **'Lưu địa điểm yêu thích và sắp xếp chuyến đi của bạn.'**
  String get onboard3Body;

  /// No description provided for @skip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get skip;

  /// No description provided for @startExploring.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu khám phá'**
  String get startExploring;

  /// No description provided for @next.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get next;

  /// No description provided for @unsave.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lưu'**
  String get unsave;

  /// No description provided for @savePlace.
  ///
  /// In vi, this message translates to:
  /// **'Lưu địa điểm'**
  String get savePlace;

  /// No description provided for @unsaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã bỏ lưu'**
  String get unsaved;

  /// No description provided for @placeSaved.
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu địa điểm'**
  String get placeSaved;

  /// No description provided for @collections.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập'**
  String get collections;

  /// No description provided for @addToTrip.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào chuyến đi'**
  String get addToTrip;

  /// No description provided for @linkOpenFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được liên kết'**
  String get linkOpenFailed;

  /// No description provided for @verifiedBusiness.
  ///
  /// In vi, this message translates to:
  /// **'Doanh nghiệp đã xác minh'**
  String get verifiedBusiness;

  /// No description provided for @areYouOwner.
  ///
  /// In vi, this message translates to:
  /// **'Bạn là chủ địa điểm này?'**
  String get areYouOwner;

  /// No description provided for @photoNofM.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh {index}/{total} của {name}'**
  String photoNofM(Object index, Object total, Object name);

  /// No description provided for @placePendingNotice.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm đang chờ kiểm duyệt — chỉ bạn nhìn thấy.'**
  String get placePendingNotice;

  /// No description provided for @placeRejectedNotice.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm đã bị từ chối.'**
  String get placeRejectedNotice;

  /// No description provided for @placeHiddenNotice.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm đang bị ẩn.'**
  String get placeHiddenNotice;

  /// No description provided for @sunday.
  ///
  /// In vi, this message translates to:
  /// **'Chủ nhật'**
  String get sunday;

  /// No description provided for @seeAllCount.
  ///
  /// In vi, this message translates to:
  /// **'Xem tất cả ({count})'**
  String seeAllCount(Object count);

  /// No description provided for @noReviewsBeFirst.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có review. Hãy là người đầu tiên chia sẻ trải nghiệm!'**
  String get noReviewsBeFirst;

  /// No description provided for @distanceFromYou.
  ///
  /// In vi, this message translates to:
  /// **'Cách bạn {distance}'**
  String distanceFromYou(Object distance);

  /// No description provided for @directions.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ đường'**
  String get directions;

  /// No description provided for @mapsOpenFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được ứng dụng bản đồ'**
  String get mapsOpenFailed;

  /// No description provided for @whereTo.
  ///
  /// In vi, this message translates to:
  /// **'Bạn muốn đi đâu?'**
  String get whereTo;

  /// No description provided for @searchTips.
  ///
  /// In vi, this message translates to:
  /// **'Gõ tên địa điểm hoặc khu vực — không cần dấu, ví dụ \"ca phe da nang\".'**
  String get searchTips;

  /// No description provided for @noMatchingPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy địa điểm phù hợp'**
  String get noMatchingPlaces;

  /// No description provided for @noMatchingPlacesHint.
  ///
  /// In vi, this message translates to:
  /// **'Thử từ khóa khác hoặc bỏ bớt bộ lọc.'**
  String get noMatchingPlacesHint;

  /// No description provided for @photoOfPlace.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh {name}'**
  String photoOfPlace(Object name);

  /// No description provided for @noPlacesYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có địa điểm nào'**
  String get noPlacesYet;

  /// No description provided for @accountDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Đã xoá tài khoản'**
  String get accountDeleted;

  /// No description provided for @deleteAccount.
  ///
  /// In vi, this message translates to:
  /// **'Xoá tài khoản'**
  String get deleteAccount;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản {email} sẽ bị xoá vĩnh viễn và không thể khôi phục.'**
  String deleteAccountWarning(Object email);

  /// No description provided for @deleteAccountWhat.
  ///
  /// In vi, this message translates to:
  /// **'Sẽ bị xoá: hồ sơ, ảnh đại diện, review và ảnh review, bình luận, lượt thích, người theo dõi, mục đã lưu, bộ sưu tập, chuyến đi và quyền quản lý địa điểm.'**
  String get deleteAccountWhat;

  /// No description provided for @deleteAccountPlacesKept.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm bạn từng đóng góp vẫn được giữ lại cho cộng đồng, nhưng không còn gắn với tên bạn.'**
  String get deleteAccountPlacesKept;

  /// No description provided for @enterPasswordToConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu để xác nhận'**
  String get enterPasswordToConfirm;

  /// No description provided for @typeEmailToConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Nhập {email} để xác nhận'**
  String typeEmailToConfirm(Object email);

  /// No description provided for @emailMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Email không khớp'**
  String get emailMismatch;

  /// No description provided for @deleteForever.
  ///
  /// In vi, this message translates to:
  /// **'Xoá vĩnh viễn'**
  String get deleteForever;

  /// No description provided for @editProfile.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa hồ sơ'**
  String get editProfile;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @changeAvatar.
  ///
  /// In vi, this message translates to:
  /// **'Đổi ảnh đại diện'**
  String get changeAvatar;

  /// No description provided for @city.
  ///
  /// In vi, this message translates to:
  /// **'Thành phố'**
  String get city;

  /// No description provided for @max100Chars.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa 100 ký tự'**
  String get max100Chars;

  /// No description provided for @account.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get account;

  /// No description provided for @profileSignInPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để quản lý hồ sơ, review và lịch trình của bạn.'**
  String get profileSignInPrompt;

  /// No description provided for @emailNotVerified.
  ///
  /// In vi, this message translates to:
  /// **'Email chưa được xác thực'**
  String get emailNotVerified;

  /// No description provided for @verifyToContribute.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực để đăng ảnh và đóng góp địa điểm.'**
  String get verifyToContribute;

  /// No description provided for @publicProfile.
  ///
  /// In vi, this message translates to:
  /// **'Trang cá nhân công khai'**
  String get publicProfile;

  /// No description provided for @publicProfileSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Review, người theo dõi, điểm đóng góp'**
  String get publicProfileSubtitle;

  /// No description provided for @businessSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm bạn quản lý, trả lời review, quảng bá'**
  String get businessSubtitle;

  /// No description provided for @emailOnlyYou.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ bạn nhìn thấy email này'**
  String get emailOnlyYou;

  /// No description provided for @signOut.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get signOut;

  /// No description provided for @reportSpam.
  ///
  /// In vi, this message translates to:
  /// **'Spam / quảng cáo'**
  String get reportSpam;

  /// No description provided for @reportFake.
  ///
  /// In vi, this message translates to:
  /// **'Review giả / không trung thực'**
  String get reportFake;

  /// No description provided for @reportOffensive.
  ///
  /// In vi, this message translates to:
  /// **'Xúc phạm, quấy rối'**
  String get reportOffensive;

  /// No description provided for @reportInappropriate.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung không phù hợp'**
  String get reportInappropriate;

  /// No description provided for @reportOther.
  ///
  /// In vi, this message translates to:
  /// **'Lý do khác'**
  String get reportOther;

  /// No description provided for @findVisitedPlace.
  ///
  /// In vi, this message translates to:
  /// **'Tìm địa điểm bạn đã đến…'**
  String get findVisitedPlace;

  /// No description provided for @placeNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy địa điểm'**
  String get placeNotFound;

  /// No description provided for @beFirstToShare.
  ///
  /// In vi, this message translates to:
  /// **'Hãy là người đầu tiên chia sẻ trải nghiệm.'**
  String get beFirstToShare;

  /// No description provided for @reportThanks.
  ///
  /// In vi, this message translates to:
  /// **'Cảm ơn bạn. Chúng tôi sẽ xem xét.'**
  String get reportThanks;

  /// No description provided for @reportContent.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo nội dung'**
  String get reportContent;

  /// No description provided for @reportDetails.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả thêm (không bắt buộc)'**
  String get reportDetails;

  /// No description provided for @sendReport.
  ///
  /// In vi, this message translates to:
  /// **'Gửi báo cáo'**
  String get sendReport;

  /// No description provided for @options.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn'**
  String get options;

  /// No description provided for @editReview.
  ///
  /// In vi, this message translates to:
  /// **'Sửa review'**
  String get editReview;

  /// No description provided for @deleteReview.
  ///
  /// In vi, this message translates to:
  /// **'Xoá review'**
  String get deleteReview;

  /// No description provided for @deleteReviewQ.
  ///
  /// In vi, this message translates to:
  /// **'Xoá review?'**
  String get deleteReviewQ;

  /// No description provided for @deleteReviewBody.
  ///
  /// In vi, this message translates to:
  /// **'Review sẽ bị gỡ khỏi địa điểm và hồ sơ của bạn.'**
  String get deleteReviewBody;

  /// No description provided for @reviewDeleted.
  ///
  /// In vi, this message translates to:
  /// **'Đã xoá review'**
  String get reviewDeleted;

  /// No description provided for @noCommentsBeFirst.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bình luận. Hãy là người đầu tiên!'**
  String get noCommentsBeFirst;

  /// No description provided for @edited.
  ///
  /// In vi, this message translates to:
  /// **'đã chỉnh sửa'**
  String get edited;

  /// No description provided for @visitedOn.
  ///
  /// In vi, this message translates to:
  /// **'Ghé thăm {date}'**
  String visitedOn(Object date);

  /// No description provided for @reviewHiddenNotice.
  ///
  /// In vi, this message translates to:
  /// **'Review này đã bị ẩn bởi quản trị viên — chỉ bạn nhìn thấy.'**
  String get reviewHiddenNotice;

  /// No description provided for @reviewPhotoN.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh {index} của review'**
  String reviewPhotoN(Object index);

  /// No description provided for @commentsCount.
  ///
  /// In vi, this message translates to:
  /// **'Bình luận ({count})'**
  String commentsCount(Object count);

  /// No description provided for @unlike.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ thích'**
  String get unlike;

  /// No description provided for @like.
  ///
  /// In vi, this message translates to:
  /// **'Thích'**
  String get like;

  /// No description provided for @likesCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} lượt thích'**
  String likesCount(int count);

  /// No description provided for @yourReviewTag.
  ///
  /// In vi, this message translates to:
  /// **'(review của bạn)'**
  String get yourReviewTag;

  /// No description provided for @unsaveReview.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ lưu review'**
  String get unsaveReview;

  /// No description provided for @saveReview.
  ///
  /// In vi, this message translates to:
  /// **'Lưu review'**
  String get saveReview;

  /// No description provided for @commentOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn bình luận'**
  String get commentOptions;

  /// No description provided for @signInToComment.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để bình luận'**
  String get signInToComment;

  /// No description provided for @verifyToComment.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực email để bình luận'**
  String get verifyToComment;

  /// No description provided for @writeComment.
  ///
  /// In vi, this message translates to:
  /// **'Viết bình luận…'**
  String get writeComment;

  /// No description provided for @sendComment.
  ///
  /// In vi, this message translates to:
  /// **'Gửi bình luận'**
  String get sendComment;

  /// No description provided for @visitDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày bạn ghé thăm'**
  String get visitDate;

  /// No description provided for @pleaseChoosePlace.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chọn địa điểm'**
  String get pleaseChoosePlace;

  /// No description provided for @pleaseRate.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chấm điểm từ 1 đến 5 sao'**
  String get pleaseRate;

  /// No description provided for @contentMinChars.
  ///
  /// In vi, this message translates to:
  /// **'Nội dung tối thiểu {min} ký tự'**
  String contentMinChars(Object min);

  /// No description provided for @uploadingPhotos.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải ảnh lên, vui lòng đợi'**
  String get uploadingPhotos;

  /// No description provided for @post.
  ///
  /// In vi, this message translates to:
  /// **'Đăng'**
  String get post;

  /// No description provided for @choosePlace.
  ///
  /// In vi, this message translates to:
  /// **'Chọn địa điểm'**
  String get choosePlace;

  /// No description provided for @yourRating.
  ///
  /// In vi, this message translates to:
  /// **'Đánh giá của bạn'**
  String get yourRating;

  /// No description provided for @titleOptional.
  ///
  /// In vi, this message translates to:
  /// **'Tiêu đề (không bắt buộc)'**
  String get titleOptional;

  /// No description provided for @yourExperience.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm của bạn'**
  String get yourExperience;

  /// No description provided for @experienceHint.
  ///
  /// In vi, this message translates to:
  /// **'Kể về không gian, món ăn, giá cả, phục vụ… (tối thiểu 20 ký tự)'**
  String get experienceHint;

  /// No description provided for @visitDateOptional.
  ///
  /// In vi, this message translates to:
  /// **'Ngày ghé thăm (không bắt buộc)'**
  String get visitDateOptional;

  /// No description provided for @visitedOn2.
  ///
  /// In vi, this message translates to:
  /// **'Ghé thăm {date}'**
  String visitedOn2(Object date);

  /// No description provided for @clearDate.
  ///
  /// In vi, this message translates to:
  /// **'Xoá ngày'**
  String get clearDate;

  /// No description provided for @photosCount.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh ({count}/{max})'**
  String photosCount(Object count, Object max);

  /// No description provided for @experienceSuits.
  ///
  /// In vi, this message translates to:
  /// **'Trải nghiệm này phù hợp với'**
  String get experienceSuits;

  /// No description provided for @postReview.
  ///
  /// In vi, this message translates to:
  /// **'Đăng review'**
  String get postReview;

  /// No description provided for @addPhoto.
  ///
  /// In vi, this message translates to:
  /// **'Thêm ảnh'**
  String get addPhoto;

  /// No description provided for @retryUpload.
  ///
  /// In vi, this message translates to:
  /// **'Tải lại ảnh'**
  String get retryUpload;

  /// No description provided for @removePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ ảnh'**
  String get removePhoto;

  /// No description provided for @tagGroupCompanion.
  ///
  /// In vi, this message translates to:
  /// **'Đi cùng'**
  String get tagGroupCompanion;

  /// No description provided for @tagGroupPurpose.
  ///
  /// In vi, this message translates to:
  /// **'Mục đích'**
  String get tagGroupPurpose;

  /// No description provided for @tagGroupVibe.
  ///
  /// In vi, this message translates to:
  /// **'Không khí'**
  String get tagGroupVibe;

  /// No description provided for @ownerReply.
  ///
  /// In vi, this message translates to:
  /// **'Phản hồi từ chủ địa điểm'**
  String get ownerReply;

  /// No description provided for @hiddenBadge.
  ///
  /// In vi, this message translates to:
  /// **'Đã bị ẩn'**
  String get hiddenBadge;

  /// No description provided for @reviewPhoto.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh review'**
  String get reviewPhoto;

  /// No description provided for @saveToCollection.
  ///
  /// In vi, this message translates to:
  /// **'Lưu vào bộ sưu tập'**
  String get saveToCollection;

  /// No description provided for @newCollectionAction.
  ///
  /// In vi, this message translates to:
  /// **'Tạo bộ sưu tập mới'**
  String get newCollectionAction;

  /// No description provided for @noCollectionsYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có bộ sưu tập nào.'**
  String get noCollectionsYet;

  /// No description provided for @placeCountPublic.
  ///
  /// In vi, this message translates to:
  /// **'{count} địa điểm · Công khai'**
  String placeCountPublic(int count);

  /// No description provided for @placeCountPrivate.
  ///
  /// In vi, this message translates to:
  /// **'{count} địa điểm · Riêng tư'**
  String placeCountPrivate(int count);

  /// No description provided for @noPlacesShort.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có địa điểm'**
  String get noPlacesShort;

  /// No description provided for @collectionEmptyHint.
  ///
  /// In vi, this message translates to:
  /// **'Mở một địa điểm và chọn \"Lưu vào bộ sưu tập\".'**
  String get collectionEmptyHint;

  /// No description provided for @removeFromCollection.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ khỏi bộ sưu tập'**
  String get removeFromCollection;

  /// No description provided for @collectionOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn bộ sưu tập'**
  String get collectionOptions;

  /// No description provided for @deleteCollectionQ.
  ///
  /// In vi, this message translates to:
  /// **'Xoá bộ sưu tập?'**
  String get deleteCollectionQ;

  /// No description provided for @placesStayInApp.
  ///
  /// In vi, this message translates to:
  /// **'Các địa điểm vẫn còn trong ứng dụng.'**
  String get placesStayInApp;

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get edit;

  /// No description provided for @deleteCollection.
  ///
  /// In vi, this message translates to:
  /// **'Xoá bộ sưu tập'**
  String get deleteCollection;

  /// No description provided for @editCollection.
  ///
  /// In vi, this message translates to:
  /// **'Sửa bộ sưu tập'**
  String get editCollection;

  /// No description provided for @newCollection.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập mới'**
  String get newCollection;

  /// No description provided for @collectionName.
  ///
  /// In vi, this message translates to:
  /// **'Tên bộ sưu tập'**
  String get collectionName;

  /// No description provided for @nameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Hãy đặt tên'**
  String get nameRequired;

  /// No description provided for @descriptionOptional.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả (không bắt buộc)'**
  String get descriptionOptional;

  /// No description provided for @public.
  ///
  /// In vi, this message translates to:
  /// **'Công khai'**
  String get public;

  /// No description provided for @publicHint.
  ///
  /// In vi, this message translates to:
  /// **'Người khác xem được trên hồ sơ của bạn'**
  String get publicHint;

  /// No description provided for @saveAndPlan.
  ///
  /// In vi, this message translates to:
  /// **'Lưu và lên kế hoạch'**
  String get saveAndPlan;

  /// No description provided for @savedSignInPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để lưu địa điểm, tạo bộ sưu tập và lên lịch trình chuyến đi.'**
  String get savedSignInPrompt;

  /// No description provided for @trips.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi'**
  String get trips;

  /// No description provided for @noSavedPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu địa điểm nào'**
  String get noSavedPlaces;

  /// No description provided for @savePlaceHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm biểu tượng 🔖 trên trang địa điểm để lưu.'**
  String get savePlaceHint;

  /// No description provided for @noSavedReviews.
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu review nào'**
  String get noSavedReviews;

  /// No description provided for @noCollections.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bộ sưu tập'**
  String get noCollections;

  /// No description provided for @collectionsHint.
  ///
  /// In vi, this message translates to:
  /// **'Gom các địa điểm theo chủ đề: \"Cà phê làm việc\", \"Ăn vặt Hội An\"…'**
  String get collectionsHint;

  /// No description provided for @tripSuggestion.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý lịch trình'**
  String get tripSuggestion;

  /// No description provided for @tripSuggestionSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Chọn thành phố và số ngày, LocalGo lên kế hoạch'**
  String get tripSuggestionSubtitle;

  /// No description provided for @createTrip.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chuyến đi'**
  String get createTrip;

  /// No description provided for @noTrips.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có chuyến đi'**
  String get noTrips;

  /// No description provided for @noTripsHint.
  ///
  /// In vi, this message translates to:
  /// **'Tạo lịch trình, thêm địa điểm và sắp xếp theo từng ngày.'**
  String get noTripsHint;

  /// No description provided for @followers.
  ///
  /// In vi, this message translates to:
  /// **'Người theo dõi'**
  String get followers;

  /// No description provided for @noFollowers.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có người theo dõi'**
  String get noFollowers;

  /// No description provided for @notFollowingAnyone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa theo dõi ai'**
  String get notFollowingAnyone;

  /// No description provided for @topReviewers.
  ///
  /// In vi, this message translates to:
  /// **'Reviewer nổi bật'**
  String get topReviewers;

  /// No description provided for @points.
  ///
  /// In vi, this message translates to:
  /// **'{points} điểm'**
  String points(int points);

  /// No description provided for @profile.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ'**
  String get profile;

  /// No description provided for @reportUser.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo người dùng'**
  String get reportUser;

  /// No description provided for @contributionPoints.
  ///
  /// In vi, this message translates to:
  /// **'Điểm đóng góp'**
  String get contributionPoints;

  /// No description provided for @follow.
  ///
  /// In vi, this message translates to:
  /// **'Theo dõi'**
  String get follow;

  /// No description provided for @dayNWithDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày {day} ({date})'**
  String dayNWithDate(Object day, Object date);

  /// No description provided for @unscheduled.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xếp lịch'**
  String get unscheduled;

  /// No description provided for @planWithLocalGo.
  ///
  /// In vi, this message translates to:
  /// **'Lên kế hoạch bằng LocalGo'**
  String get planWithLocalGo;

  /// No description provided for @addedToTrip.
  ///
  /// In vi, this message translates to:
  /// **'Đã thêm vào \"{trip}\"'**
  String addedToTrip(Object trip);

  /// No description provided for @chooseDayFor.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày · {trip}'**
  String chooseDayFor(Object trip);

  /// No description provided for @dayN.
  ///
  /// In vi, this message translates to:
  /// **'Ngày {day}'**
  String dayN(Object day);

  /// No description provided for @createNewTrip.
  ///
  /// In vi, this message translates to:
  /// **'Tạo chuyến đi mới'**
  String get createNewTrip;

  /// No description provided for @noTripsYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có chuyến đi nào.'**
  String get noTripsYet;

  /// No description provided for @tripDatesAndCount.
  ///
  /// In vi, this message translates to:
  /// **'{start} – {end} · {count} địa điểm'**
  String tripDatesAndCount(Object start, Object end, int count);

  /// No description provided for @stopNoteHint.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú (giờ đến, món nên thử…)'**
  String get stopNoteHint;

  /// No description provided for @deleteTripQ.
  ///
  /// In vi, this message translates to:
  /// **'Xoá chuyến đi?'**
  String get deleteTripQ;

  /// No description provided for @viewItinerary.
  ///
  /// In vi, this message translates to:
  /// **'Xem lịch trình'**
  String get viewItinerary;

  /// No description provided for @viewOnMap.
  ///
  /// In vi, this message translates to:
  /// **'Xem trên bản đồ'**
  String get viewOnMap;

  /// No description provided for @share.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get share;

  /// No description provided for @tripOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn chuyến đi'**
  String get tripOptions;

  /// No description provided for @editDetails.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thông tin'**
  String get editDetails;

  /// No description provided for @deleteTrip.
  ///
  /// In vi, this message translates to:
  /// **'Xoá chuyến đi'**
  String get deleteTrip;

  /// No description provided for @private.
  ///
  /// In vi, this message translates to:
  /// **'Riêng tư'**
  String get private;

  /// No description provided for @stopOptions.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn điểm dừng'**
  String get stopOptions;

  /// No description provided for @moveToAnotherDay.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển sang ngày khác'**
  String get moveToAnotherDay;

  /// No description provided for @note.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get note;

  /// No description provided for @removeFromTrip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ khỏi chuyến đi'**
  String get removeFromTrip;

  /// No description provided for @add.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get add;

  /// No description provided for @noUnscheduledPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Không có địa điểm chờ xếp lịch.'**
  String get noUnscheduledPlaces;

  /// No description provided for @noPlacesForDay.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có địa điểm cho ngày này.'**
  String get noPlacesForDay;

  /// No description provided for @noPlacesToShow.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có địa điểm để hiển thị'**
  String get noPlacesToShow;

  /// No description provided for @chooseTripDates.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày đi và ngày về'**
  String get chooseTripDates;

  /// No description provided for @tripMaxDays.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi tối đa {max} ngày'**
  String tripMaxDays(Object max);

  /// No description provided for @pleaseChooseTripDates.
  ///
  /// In vi, this message translates to:
  /// **'Hãy chọn ngày đi và ngày về'**
  String get pleaseChooseTripDates;

  /// No description provided for @editTrip.
  ///
  /// In vi, this message translates to:
  /// **'Sửa chuyến đi'**
  String get editTrip;

  /// No description provided for @newTrip.
  ///
  /// In vi, this message translates to:
  /// **'Chuyến đi mới'**
  String get newTrip;

  /// No description provided for @tripName.
  ///
  /// In vi, this message translates to:
  /// **'Tên chuyến đi'**
  String get tripName;

  /// No description provided for @tripNameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Hãy đặt tên chuyến đi'**
  String get tripNameRequired;

  /// No description provided for @destinationOptional.
  ///
  /// In vi, this message translates to:
  /// **'Điểm đến (không bắt buộc)'**
  String get destinationOptional;

  /// No description provided for @chooseDatesRange.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày đi – ngày về'**
  String get chooseDatesRange;

  /// No description provided for @shortenTripWarning.
  ///
  /// In vi, this message translates to:
  /// **'Rút ngắn chuyến đi: địa điểm ở các ngày bị bỏ sẽ chuyển sang \"Chưa xếp lịch\".'**
  String get shortenTripWarning;

  /// No description provided for @tripTitleCityDays.
  ///
  /// In vi, this message translates to:
  /// **'{city} {days} ngày'**
  String tripTitleCityDays(Object city, int days);

  /// No description provided for @cityWithPlaceCount.
  ///
  /// In vi, this message translates to:
  /// **'{name} ({count} địa điểm)'**
  String cityWithPlaceCount(Object name, int count);

  /// No description provided for @numberOfDays.
  ///
  /// In vi, this message translates to:
  /// **'Số ngày'**
  String get numberOfDays;

  /// No description provided for @oneDayLess.
  ///
  /// In vi, this message translates to:
  /// **'Bớt một ngày'**
  String get oneDayLess;

  /// No description provided for @oneDayMore.
  ///
  /// In vi, this message translates to:
  /// **'Thêm một ngày'**
  String get oneDayMore;

  /// No description provided for @departureDate.
  ///
  /// In vi, this message translates to:
  /// **'Ngày khởi hành'**
  String get departureDate;

  /// No description provided for @interestsMax5.
  ///
  /// In vi, this message translates to:
  /// **'Sở thích (tối đa 5)'**
  String get interestsMax5;

  /// No description provided for @planningItinerary.
  ///
  /// In vi, this message translates to:
  /// **'Đang lên lịch trình…'**
  String get planningItinerary;

  /// No description provided for @morning.
  ///
  /// In vi, this message translates to:
  /// **'Buổi sáng'**
  String get morning;

  /// No description provided for @lunch.
  ///
  /// In vi, this message translates to:
  /// **'Bữa trưa'**
  String get lunch;

  /// No description provided for @afternoon.
  ///
  /// In vi, this message translates to:
  /// **'Buổi chiều'**
  String get afternoon;

  /// No description provided for @evening.
  ///
  /// In vi, this message translates to:
  /// **'Buổi tối'**
  String get evening;

  /// No description provided for @notEnoughPlaces.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ địa điểm để gợi ý'**
  String get notEnoughPlaces;

  /// No description provided for @notEnoughPlacesHint.
  ///
  /// In vi, this message translates to:
  /// **'Thành phố này chưa có địa điểm phù hợp. Hãy thử nơi khác.'**
  String get notEnoughPlacesHint;

  /// No description provided for @partialItinerary.
  ///
  /// In vi, this message translates to:
  /// **'{city} hiện chỉ đủ địa điểm cho {days} ngày. Các ngày còn lại để trống để bạn tự thêm.'**
  String partialItinerary(Object city, int days);

  /// No description provided for @saveAsTrip.
  ///
  /// In vi, this message translates to:
  /// **'Lưu thành chuyến đi'**
  String get saveAsTrip;

  /// No description provided for @language.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo ngôn ngữ của máy'**
  String get languageSystem;

  /// No description provided for @catAttraction.
  ///
  /// In vi, this message translates to:
  /// **'Điểm tham quan'**
  String get catAttraction;

  /// No description provided for @catBar.
  ///
  /// In vi, this message translates to:
  /// **'Bar & Pub'**
  String get catBar;

  /// No description provided for @catCafe.
  ///
  /// In vi, this message translates to:
  /// **'Quán cà phê'**
  String get catCafe;

  /// No description provided for @catEntertainment.
  ///
  /// In vi, this message translates to:
  /// **'Vui chơi giải trí'**
  String get catEntertainment;

  /// No description provided for @catHotel.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trú'**
  String get catHotel;

  /// No description provided for @catNature.
  ///
  /// In vi, this message translates to:
  /// **'Thiên nhiên'**
  String get catNature;

  /// No description provided for @catRestaurant.
  ///
  /// In vi, this message translates to:
  /// **'Nhà hàng'**
  String get catRestaurant;

  /// No description provided for @catShopping.
  ///
  /// In vi, this message translates to:
  /// **'Mua sắm'**
  String get catShopping;

  /// No description provided for @catStreetFood.
  ///
  /// In vi, this message translates to:
  /// **'Ẩm thực đường phố'**
  String get catStreetFood;

  /// No description provided for @tagBeautifulSpace.
  ///
  /// In vi, this message translates to:
  /// **'Không gian đẹp'**
  String get tagBeautifulSpace;

  /// No description provided for @tagBudget.
  ///
  /// In vi, this message translates to:
  /// **'Tiết kiệm'**
  String get tagBudget;

  /// No description provided for @tagCheap.
  ///
  /// In vi, this message translates to:
  /// **'Giá rẻ'**
  String get tagCheap;

  /// No description provided for @tagCheckIn.
  ///
  /// In vi, this message translates to:
  /// **'Check-in'**
  String get tagCheckIn;

  /// No description provided for @tagDate.
  ///
  /// In vi, this message translates to:
  /// **'Hẹn hò'**
  String get tagDate;

  /// No description provided for @tagFood.
  ///
  /// In vi, this message translates to:
  /// **'Ăn uống'**
  String get tagFood;

  /// No description provided for @tagGreatView.
  ///
  /// In vi, this message translates to:
  /// **'View đẹp'**
  String get tagGreatView;

  /// No description provided for @tagHiddenGem.
  ///
  /// In vi, this message translates to:
  /// **'Hidden Gem'**
  String get tagHiddenGem;

  /// No description provided for @tagLocalCulture.
  ///
  /// In vi, this message translates to:
  /// **'Văn hoá địa phương'**
  String get tagLocalCulture;

  /// No description provided for @tagQuiet.
  ///
  /// In vi, this message translates to:
  /// **'Yên tĩnh'**
  String get tagQuiet;

  /// No description provided for @tagSolo.
  ///
  /// In vi, this message translates to:
  /// **'Du lịch một mình'**
  String get tagSolo;

  /// No description provided for @tagTasty.
  ///
  /// In vi, this message translates to:
  /// **'Đồ ăn ngon'**
  String get tagTasty;

  /// No description provided for @tagWithFamily.
  ///
  /// In vi, this message translates to:
  /// **'Đi cùng gia đình'**
  String get tagWithFamily;

  /// No description provided for @tagWithFriends.
  ///
  /// In vi, this message translates to:
  /// **'Đi cùng bạn bè'**
  String get tagWithFriends;

  /// No description provided for @tagWorkFriendly.
  ///
  /// In vi, this message translates to:
  /// **'Thích hợp làm việc'**
  String get tagWorkFriendly;

  /// No description provided for @packageName.
  ///
  /// In vi, this message translates to:
  /// **'Nổi bật {days} ngày'**
  String packageName(int days);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
