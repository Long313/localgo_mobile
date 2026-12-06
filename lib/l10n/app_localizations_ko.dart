// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get navExplore => '탐색';

  @override
  String get navMap => '지도';

  @override
  String get navCreate => '만들기';

  @override
  String get navSaved => '저장됨';

  @override
  String get navProfile => '프로필';

  @override
  String get adLabel => '광고';

  @override
  String get mapYourLocation => '내 위치';

  @override
  String get errTimeout => '연결 시간이 초과되었습니다. 다시 시도해 주세요.';

  @override
  String get errNetwork => '서버에 연결할 수 없습니다. 인터넷 연결을 확인해 주세요.';

  @override
  String get errGeneric => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get errInvalidResponse => '서버 응답이 올바르지 않습니다.';

  @override
  String get errWrongPassword => '비밀번호가 올바르지 않습니다.';

  @override
  String get errSignInFailed => '로그인에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get errSocialDisabled => '이 로그인 방법은 사용할 수 없습니다.';

  @override
  String get errSocialUnavailable =>
      'Google / Apple에 연결할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get errSocialEmailRequired => 'LocalGo 계정을 만들려면 이메일을 공유해야 합니다.';

  @override
  String get errRetry => '다시 시도해 주세요.';

  @override
  String get errValidation => '입력한 정보가 올바르지 않습니다. 다시 확인해 주세요.';

  @override
  String get errEmailTaken => '이미 가입된 이메일입니다.';

  @override
  String get errInvalidCredentials => '이메일 또는 비밀번호가 올바르지 않습니다.';

  @override
  String get errAccountSuspended => '정지된 계정입니다.';

  @override
  String get errInvalidCode => '코드가 올바르지 않거나 만료되었습니다.';

  @override
  String get errTooManyAttempts => '잘못된 시도가 너무 많습니다. 새 코드를 요청하세요.';

  @override
  String get errResendWait => '코드를 다시 보내려면 1분 후에 시도해 주세요.';

  @override
  String get errTooFast => '요청이 너무 많습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get errEmailNotVerified => '먼저 이메일을 인증해 주세요.';

  @override
  String get errImageType => 'JPEG, PNG, WebP 이미지만 지원합니다.';

  @override
  String get errImageTooLarge => '이미지가 너무 큽니다(최대 10MB).';

  @override
  String get errPlaceNotFound => '장소를 찾을 수 없습니다.';

  @override
  String get errSignInRequired => '계속하려면 로그인해 주세요.';

  @override
  String get errSessionExpired => '세션이 만료되었습니다. 다시 로그인해 주세요.';

  @override
  String get errReviewExists => '이미 이 장소의 리뷰를 작성했습니다. 기존 리뷰를 수정해 주세요.';

  @override
  String get errReviewDailyLimit => '오늘 작성할 수 있는 리뷰 수를 초과했습니다.';

  @override
  String get errReviewNotFound => '리뷰를 찾을 수 없습니다.';

  @override
  String get errReviewEditForbidden => '이 리뷰를 수정할 수 없습니다.';

  @override
  String get errReviewDeleteForbidden => '이 리뷰를 삭제할 수 없습니다.';

  @override
  String get errLikeOwnReview => '내 리뷰에는 좋아요를 누를 수 없습니다.';

  @override
  String get errInvalidVisitDate => '방문 날짜가 올바르지 않습니다.';

  @override
  String get errInvalidTag => '올바르지 않은 태그입니다.';

  @override
  String get errTooManyTags => '태그는 최대 10개까지 선택할 수 있습니다.';

  @override
  String get errInvalidImage => '올바르지 않은 이미지입니다.';

  @override
  String get errCommentNotFound => '댓글을 찾을 수 없습니다.';

  @override
  String get errCommentDeleteForbidden => '이 댓글을 삭제할 수 없습니다.';

  @override
  String get errCollectionNotFound => '컬렉션을 찾을 수 없습니다.';

  @override
  String get errCollectionForbidden => '이 컬렉션을 수정할 수 없습니다.';

  @override
  String get errCollectionLimit => '컬렉션은 최대 50개까지 만들 수 있습니다.';

  @override
  String get errCollectionFull => '이 컬렉션에는 이미 장소가 500개 있습니다.';

  @override
  String get errTripNotFound => '여행을 찾을 수 없습니다.';

  @override
  String get errTripForbidden => '이 여행을 수정할 수 없습니다.';

  @override
  String get errTripStopMissing => '이 장소는 더 이상 여행에 없습니다.';

  @override
  String get errTripDates => '돌아오는 날짜는 출발일과 같거나 이후여야 합니다.';

  @override
  String get errTripTooLong => '여행은 최대 30일까지 가능합니다.';

  @override
  String get errTripFull => '이 여행에는 이미 장소가 100개 있습니다.';

  @override
  String get errTripDayMissing => '이 여행에는 해당 날짜가 없습니다.';

  @override
  String get errTripChanged => '일정이 방금 변경되었습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get errFollowSelf => '자기 자신은 팔로우할 수 없습니다.';

  @override
  String get errUserNotFound => '사용자를 찾을 수 없습니다.';

  @override
  String get errAlreadyReported => '이미 신고한 콘텐츠입니다.';

  @override
  String get errContentGone => '더 이상 존재하지 않는 콘텐츠입니다.';

  @override
  String get errPlaceEditForbidden => '이 장소를 수정할 수 없습니다.';

  @override
  String get errPlaceManaged => '이미 사업자가 관리하는 장소입니다.';

  @override
  String get errClaimPending => '이 장소에 대한 요청을 이미 보냈습니다. 검토 중입니다.';

  @override
  String get errClaimLimit => '검토 대기 중인 요청이 너무 많습니다.';

  @override
  String get errClaimNotFound => '요청을 찾을 수 없습니다.';

  @override
  String get errClaimDecided => '이미 처리된 요청입니다.';

  @override
  String get errManagerNotFound => '이 사용자는 장소를 관리하지 않습니다.';

  @override
  String get errReviewOwnPlace => '내가 관리하는 장소는 리뷰할 수 없습니다.';

  @override
  String get errReplyForbidden => '인증된 장소 소유자만 답글을 달 수 있습니다.';

  @override
  String get errReplyNotFound => '이 리뷰에는 답글이 없습니다.';

  @override
  String get errInvalidPackage => '올바르지 않은 프로모션 패키지입니다.';

  @override
  String get errPromotionDates => '시작일은 오늘부터 60일 이내여야 합니다.';

  @override
  String get errPromotionOverlap => '이 장소의 다른 캠페인과 기간이 겹칩니다.';

  @override
  String get errPromotionNotFound => '캠페인을 찾을 수 없습니다.';

  @override
  String get errPromotionNotCancellable => '캠페인이 종료되었거나 이미 처리되었습니다.';

  @override
  String get errPromotionDecided => '이미 처리된 캠페인입니다.';

  @override
  String get errPromotionExpired => '캠페인 종료일이 지났습니다.';

  @override
  String get errPromotionNotPayable => '승인되었고 종료되지 않은 캠페인만 결제할 수 있습니다.';

  @override
  String get errPromotionPaid => '이미 결제된 캠페인입니다.';

  @override
  String get errPaymentUnavailable => '온라인 결제를 일시적으로 사용할 수 없습니다.';

  @override
  String get errPaymentProvider => '결제 게이트웨이에 연결할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get errDuplicateImage => '중복된 이미지입니다.';

  @override
  String get timeJustNow => '방금 전';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String timeDaysAgo(int days) {
    return '$days일 전';
  }

  @override
  String get valEmailRequired => '이메일을 입력해 주세요';

  @override
  String get valEmailInvalid => '올바르지 않은 이메일입니다';

  @override
  String get valPasswordRequired => '비밀번호를 입력해 주세요';

  @override
  String get valPasswordRule => '영문과 숫자를 포함해 8자 이상';

  @override
  String get valThisField => '이 항목';

  @override
  String valRequired(Object label) {
    return '$label을(를) 입력해 주세요';
  }

  @override
  String get valNameMin => '이름은 2자 이상이어야 합니다';

  @override
  String get valNameMax => '이름은 최대 60자입니다';

  @override
  String get valCodeSixDigits => '코드는 6자리 숫자입니다';

  @override
  String avatarOf(Object name) {
    return '$name님의 프로필 사진';
  }

  @override
  String get loading => '불러오는 중';

  @override
  String get loadMoreFailed => '더 불러오지 못했습니다. 다시 시도';

  @override
  String ratingOutOfFive(Object rating) {
    return '별 5개 중 $rating개';
  }

  @override
  String get rating1 => '최악이에요';

  @override
  String get rating2 => '별로예요';

  @override
  String get rating3 => '보통이에요';

  @override
  String get rating4 => '좋아요';

  @override
  String get rating5 => '최고예요';

  @override
  String get tapToRate => '눌러서 평가하기';

  @override
  String get errorTitle => '문제가 발생했습니다';

  @override
  String get retry => '다시 시도';

  @override
  String errorPrefix(Object message) {
    return '오류: $message';
  }

  @override
  String get signIn => '로그인';

  @override
  String get welcomeBack => 'LocalGo에 다시 오신 것을 환영합니다';

  @override
  String get password => '비밀번호';

  @override
  String get showPassword => '비밀번호 표시';

  @override
  String get hidePassword => '비밀번호 숨기기';

  @override
  String get forgotPasswordQ => '비밀번호를 잊으셨나요?';

  @override
  String get noAccountRegister => '계정이 없으신가요? 회원가입';

  @override
  String get forgotPassword => '비밀번호 찾기';

  @override
  String get forgotPasswordHint => '가입한 이메일을 입력하면 비밀번호 재설정 코드를 보내 드립니다.';

  @override
  String get sendCode => '코드 보내기';

  @override
  String get passwordChanged => '비밀번호가 변경되었습니다. 다시 로그인해 주세요.';

  @override
  String get resetPassword => '비밀번호 재설정';

  @override
  String resetCodeSent(Object email) {
    return '$email이(가) 가입된 이메일이라면 6자리 코드가 전송되었습니다.';
  }

  @override
  String get changePassword => '비밀번호 변경';

  @override
  String get verificationCode => '인증 코드';

  @override
  String get newPassword => '새 비밀번호';

  @override
  String get createAccount => '계정 만들기';

  @override
  String get registerSubtitle => '경험을 나누고 현지 명소를 발견하세요';

  @override
  String get register => '회원가입';

  @override
  String get displayName => '표시 이름';

  @override
  String get haveAccountSignIn => '이미 계정이 있으신가요? 로그인';

  @override
  String get or => '또는';

  @override
  String get continueWithGoogle => 'Google로 계속하기';

  @override
  String get continueWithApple => 'Apple로 계속하기';

  @override
  String get tagline => '어디를 가든 현지인이 길을 안내합니다';

  @override
  String get emailVerified => '이메일 인증 완료';

  @override
  String get newCodeSent => '새 코드를 이메일로 보냈습니다';

  @override
  String get yourEmail => '회원님의 이메일';

  @override
  String get verifyEmail => '이메일 인증';

  @override
  String enterCodeSentTo(Object email) {
    return '$email(으)로 보낸 6자리 코드를 입력하세요';
  }

  @override
  String get verify => '인증';

  @override
  String get resendCode => '코드 다시 보내기';

  @override
  String get later => '나중에';

  @override
  String get bizNoPlaces => '아직 관리하는 장소가 없습니다';

  @override
  String get bizNoPlacesHint => '내 장소 페이지에서 \"이 장소의 소유자이신가요?\"를 눌러 인증을 요청하세요.';

  @override
  String get bizMyPlaces => '내 장소';

  @override
  String get bizVerificationRequests => '인증 요청';

  @override
  String get business => '비즈니스';

  @override
  String photoOf(Object name) {
    return '$name 사진';
  }

  @override
  String get hidden => '숨김';

  @override
  String unrepliedReviews(int count) {
    return '답변하지 않은 리뷰 $count개';
  }

  @override
  String get allReviewsAnswered => '모든 리뷰에 답변했습니다';

  @override
  String get placeGone => '더 이상 존재하지 않는 장소입니다';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · $date 신청';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'LocalGo 의견: $note';
  }

  @override
  String get withdrawRequest => '요청 철회';

  @override
  String get withdrawRequestQ => '인증 요청을 철회할까요?';

  @override
  String get no => '아니요';

  @override
  String get replyToReviews => '리뷰 답변';

  @override
  String get unanswered => '미답변';

  @override
  String get all => '전체';

  @override
  String get noReviewsYet => '아직 리뷰가 없습니다';

  @override
  String get newReviewsToAnswerAppearHere => '답변이 필요한 새 리뷰가 여기에 표시됩니다.';

  @override
  String get guestReviewsAppearHere => '고객 리뷰가 여기에 표시됩니다.';

  @override
  String get report => '신고';

  @override
  String get deleteReply => '답글 삭제';

  @override
  String get editReply => '답글 수정';

  @override
  String get reply => '답글';

  @override
  String get replyPosted => '답글을 게시했습니다';

  @override
  String get deleteReplyQ => '답글을 삭제할까요?';

  @override
  String get guestReviewKept => '고객 리뷰는 그대로 유지됩니다.';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get publicReply => '공개 답글';

  @override
  String get publicReplyHint => '이 답글은 리뷰 아래에 \"사장님 답글\" 표시와 함께 모두에게 보입니다.';

  @override
  String get replyPlaceholder => '방문해 주셔서 감사합니다…';

  @override
  String get postReply => '답글 게시';

  @override
  String get claimSent => '요청을 보냈습니다. LocalGo가 인증을 위해 연락드립니다.';

  @override
  String get claimTitle => '장소 소유자 인증';

  @override
  String get claimExplainer =>
      '인증 후에는 장소 정보를 수정하고, 리뷰에 답글을 달고, 통계를 볼 수 있습니다. 사업자는 리뷰를 삭제하거나 숨길 수 없습니다.';

  @override
  String get businessName => '상호명';

  @override
  String get minTwoChars => '2자 이상';

  @override
  String get yourRole => '직책';

  @override
  String get yourRoleHint => '사장, 매니저…';

  @override
  String get businessPhone => '사업장 전화번호';

  @override
  String get businessPhoneHint => 'LocalGo가 인증을 위해 이 번호로 전화합니다';

  @override
  String get phone => '전화번호';

  @override
  String get phoneInvalid => '올바르지 않은 전화번호입니다';

  @override
  String get noteOptional => '메모(선택)';

  @override
  String get claimNoteHint => '사업자 등록증, 연락 가능한 시간…';

  @override
  String get sendVerificationRequest => '인증 요청 보내기';

  @override
  String get editInfo => '정보 수정';

  @override
  String get monday => '월요일';

  @override
  String get tuesday => '화요일';

  @override
  String get wednesday => '수요일';

  @override
  String get thursday => '목요일';

  @override
  String get friday => '금요일';

  @override
  String get saturday => '토요일';

  @override
  String get hoursMustDiffer => '여는 시간과 닫는 시간은 달라야 합니다';

  @override
  String get changesSaved => '변경 사항을 저장했습니다';

  @override
  String get about => '소개';

  @override
  String get websiteScheme => '웹사이트는 http:// 또는 https://로 시작해야 합니다';

  @override
  String get priceLevel => '가격대';

  @override
  String get unknown => '알 수 없음';

  @override
  String get openingHours => '영업시간';

  @override
  String get multiSlotWarning =>
      '일부 요일에 여러 시간대가 있습니다. 여기서 변경하면 요일마다 한 개의 시간대만 남습니다.';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String opensOn(Object day) {
    return '$day 여는 시간';
  }

  @override
  String closesOn(Object day) {
    return '$day 닫는 시간';
  }

  @override
  String get closed => '휴무';

  @override
  String get managePlace => '장소 관리';

  @override
  String get days7 => '7일';

  @override
  String get days30 => '30일';

  @override
  String get days90 => '90일';

  @override
  String get views => '조회수';

  @override
  String get newSaves => '새 저장';

  @override
  String get newReviews => '새 리뷰';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    return '리뷰 $reviews개 · 저장 $saves회';
  }

  @override
  String get viewsPerDay => '일별 조회수';

  @override
  String get ratingDistribution => '평점 분포';

  @override
  String get analyticsPrivacy => '익명 집계 수치이며 개인정보는 포함되지 않습니다.';

  @override
  String get noViewsInPeriod => '이 기간에는 조회가 없습니다.';

  @override
  String viewsChartLabel(Object peak) {
    return '조회수 차트, 하루 최고 $peak회';
  }

  @override
  String peakPerDay(Object peak) {
    return '최고: 하루 $peak회';
  }

  @override
  String get allAnswered => '모두 답변함';

  @override
  String unrepliedCount(int count) {
    return '답변하지 않은 리뷰 $count개';
  }

  @override
  String get editInfoSubtitle => '소개, 연락처, 영업시간';

  @override
  String get promotion => '프로모션';

  @override
  String get promotionSubtitle => '\"스폰서\" 영역에 노출';

  @override
  String get viewPublicPage => '공개 페이지 보기';

  @override
  String get paymentPageFailed => '결제 페이지를 열 수 없습니다.';

  @override
  String get paymentReceived => '결제가 완료되었습니다. 캠페인은 예약한 일정에 진행됩니다.';

  @override
  String get paymentNotReceived => '아직 결제가 확인되지 않았습니다.';

  @override
  String get noTransactionYet => '아직 거래가 없습니다.';

  @override
  String get paymentCancelledOrExpired => '거래가 취소되었거나 만료되었습니다. 다시 결제할 수 있습니다.';

  @override
  String get requestPromotion => '프로모션 신청';

  @override
  String get noCampaigns => '아직 캠페인이 없습니다';

  @override
  String get noCampaignsHint => '패키지를 신청하면 장소가 \"추천 명소\"에 노출됩니다.';

  @override
  String get promotionRequested => '신청을 보냈습니다. LocalGo가 검토하면 알림을 보내 드립니다.';

  @override
  String get promotionExplainer =>
      '장소가 탐색의 \"추천 명소\"에 표시되며, 항상 \"스폰서\" 표시와 함께 리뷰와 분리됩니다. 프로모션은 평점에 영향을 주지 않습니다.';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo가 먼저 신청을 검토합니다. 승인 후 QR 계좌이체(PayOS)로 결제하면 일정에 맞춰 캠페인이 진행됩니다.';

  @override
  String paidOn(Object date) {
    return '$date 결제 완료';
  }

  @override
  String payAmount(Object amount) {
    return '$amount 결제하기';
  }

  @override
  String get alreadyPaidCheck => '이미 결제하셨나요? 다시 확인';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'LocalGo 의견: $note';
  }

  @override
  String get stopCampaign => '캠페인 중지';

  @override
  String get cancelRequest => '신청 취소';

  @override
  String get stopCampaignQ => '캠페인을 중지할까요?';

  @override
  String get cancelPromotionQ => '프로모션 신청을 취소할까요?';

  @override
  String get noAutoRefund => '이미 결제한 금액은 자동으로 환불되지 않습니다.';

  @override
  String get agree => '확인';

  @override
  String get choosePackage => '프로모션 패키지 선택';

  @override
  String packageDaysPrice(int days, Object price) {
    return '$days일 · $price';
  }

  @override
  String packageDays(int days) {
    return '$days일';
  }

  @override
  String get startDate => '시작일';

  @override
  String get sendRequest => '신청 보내기';

  @override
  String get sponsoredContent => '스폰서 콘텐츠';

  @override
  String get sponsored => '스폰서';

  @override
  String get featuredPicks => '추천 명소';

  @override
  String get noRatingsYet => '아직 평점이 없습니다';

  @override
  String get statusPending => '검토 중';

  @override
  String get statusRunning => '진행 중';

  @override
  String get statusAwaitingPayment => '결제 대기';

  @override
  String get statusApproved => '승인됨';

  @override
  String get statusRejected => '거절됨';

  @override
  String get statusCancelled => '취소됨';

  @override
  String get shareExperience => '경험 공유하기';

  @override
  String get createSignInPrompt => '로그인하고 다녀온 곳의 리뷰와 사진을 올려 보세요.';

  @override
  String get createIntro => '진솔한 리뷰는 커뮤니티가 좋은 곳을 고르는 데 도움이 됩니다.';

  @override
  String get createVerifyPrompt => '이메일을 인증하고 리뷰 작성을 시작하세요.';

  @override
  String get writeReview => '리뷰 쓰기';

  @override
  String get places => '장소';

  @override
  String get feed => '피드';

  @override
  String get following => '팔로잉';

  @override
  String get placesEmptyHint => '커뮤니티가 장소를 추가하면 여기에 표시됩니다.';

  @override
  String get searchPlaces => '장소 검색';

  @override
  String get searchHint => '카페, 장소, 지역 검색…';

  @override
  String get recentlyUpdated => '최근 업데이트';

  @override
  String get noReviewsAtAll => '아직 리뷰가 없습니다';

  @override
  String get feedEmpty => '피드가 비어 있습니다';

  @override
  String get communityReviewsAppearHere => '커뮤니티의 리뷰가 여기에 표시됩니다.';

  @override
  String get followReviewersHint => '리뷰어를 팔로우하면 새 리뷰가 여기에 표시됩니다.';

  @override
  String get yourFeed => '내 피드';

  @override
  String get yourFeedSignIn => '로그인하고 리뷰어를 팔로우해 최신 경험을 확인하세요.';

  @override
  String get locationNotGranted => '위치 권한이 없습니다. 도시로 검색하거나 지도를 움직여 보세요.';

  @override
  String get locationDeniedForever => 'LocalGo의 위치 권한이 꺼져 있습니다.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get turnOnGps => '기기의 위치 서비스(GPS)를 켜 주세요.';

  @override
  String get locationFailed => '위치를 가져오지 못했습니다. 다시 시도해 주세요.';

  @override
  String get searchCityHint => '도시, 지역 검색…';

  @override
  String get filters => '필터';

  @override
  String get myLocation => '내 위치';

  @override
  String get list => '목록';

  @override
  String get noPlacesInArea => '이 지역에 장소가 없습니다';

  @override
  String nearYouWithin(Object km) {
    return '내 주변 · ${km}km 이내';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return '지도 중심 주변 · ${km}km 이내';
  }

  @override
  String get noPlacesNearby => '주변에 장소가 없습니다';

  @override
  String get noPlacesNearbyHint => '필터에서 반경을 넓히거나 다른 도시를 선택해 보세요.';

  @override
  String get noPlacesHereYet => '이 지역에는 아직 장소가 없습니다';

  @override
  String placeCount(int count) {
    return '장소 $count곳';
  }

  @override
  String get nearbyRadius => '\"주변\" 목록 반경';

  @override
  String get experienceAllRequired => '경험 (모두 일치)';

  @override
  String get reset => '초기화';

  @override
  String get apply => '적용';

  @override
  String get notifications => '알림';

  @override
  String get markAllRead => '모두 읽음으로 표시';

  @override
  String get noNotifications => '아직 알림이 없습니다';

  @override
  String get noNotificationsHint => '좋아요, 댓글, 새 팔로워, LocalGo 소식이 여기에 표시됩니다.';

  @override
  String get unread => '읽지 않음';

  @override
  String get enablePushTitle => '푸시 알림 켜기';

  @override
  String get enablePushBody => '앱을 열지 않아도 누군가 좋아요, 댓글, 팔로우를 하면 바로 알려 드립니다.';

  @override
  String get enablePushDenied => '기기 설정에서 알림을 켤 수 있습니다.';

  @override
  String get enablePush => '알림 켜기';

  @override
  String notificationsUnread(Object count) {
    return '알림 (읽지 않음 $count개)';
  }

  @override
  String get onboard1Title => '현지 명소 탐색';

  @override
  String get onboard1Body => '맛집, 카페, 관광지, 숨은 명소를 찾아보세요.';

  @override
  String get onboard2Title => '진짜 경험';

  @override
  String get onboard2Body => '직접 다녀온 사람들의 리뷰를 읽고 공유하세요.';

  @override
  String get onboard3Title => '저장하고 일정 짜기';

  @override
  String get onboard3Body => '좋아하는 장소를 저장하고 여행을 계획하세요.';

  @override
  String get skip => '건너뛰기';

  @override
  String get startExploring => '탐색 시작하기';

  @override
  String get next => '계속';

  @override
  String get unsave => '저장 취소';

  @override
  String get savePlace => '장소 저장';

  @override
  String get unsaved => '저장을 취소했습니다';

  @override
  String get placeSaved => '장소를 저장했습니다';

  @override
  String get collections => '컬렉션';

  @override
  String get addToTrip => '여행에 추가';

  @override
  String get linkOpenFailed => '링크를 열 수 없습니다';

  @override
  String get verifiedBusiness => '인증된 사업자';

  @override
  String get areYouOwner => '이 장소의 소유자이신가요?';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return '$name 사진 $index/$total';
  }

  @override
  String get placePendingNotice => '검토 대기 중인 장소입니다. 나만 볼 수 있습니다.';

  @override
  String get placeRejectedNotice => '거절된 장소입니다.';

  @override
  String get placeHiddenNotice => '숨겨진 장소입니다.';

  @override
  String get sunday => '일요일';

  @override
  String seeAllCount(Object count) {
    return '전체 보기 ($count)';
  }

  @override
  String get noReviewsBeFirst => '아직 리뷰가 없습니다. 첫 번째로 경험을 공유해 보세요!';

  @override
  String distanceFromYou(Object distance) {
    return '나에게서 $distance';
  }

  @override
  String get directions => '길찾기';

  @override
  String get mapsOpenFailed => '지도 앱을 열 수 없습니다';

  @override
  String get whereTo => '어디로 가고 싶으세요?';

  @override
  String get searchTips =>
      '장소나 지역 이름을 입력하세요. 성조 표기 없이도 됩니다. 예: \"ca phe da nang\".';

  @override
  String get noMatchingPlaces => '일치하는 장소가 없습니다';

  @override
  String get noMatchingPlacesHint => '다른 키워드로 검색하거나 필터를 줄여 보세요.';

  @override
  String photoOfPlace(Object name) {
    return '$name 사진';
  }

  @override
  String get noPlacesYet => '아직 장소가 없습니다';

  @override
  String get accountDeleted => '계정이 삭제되었습니다';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String deleteAccountWarning(Object email) {
    return '$email 계정이 영구 삭제되며 복구할 수 없습니다.';
  }

  @override
  String get deleteAccountWhat =>
      '삭제 대상: 프로필, 프로필 사진, 리뷰와 리뷰 사진, 댓글, 좋아요, 팔로워, 저장 항목, 컬렉션, 여행, 장소 관리 권한.';

  @override
  String get deleteAccountPlacesKept =>
      '내가 등록한 장소는 커뮤니티를 위해 남지만 내 이름은 표시되지 않습니다.';

  @override
  String get enterPasswordToConfirm => '확인을 위해 비밀번호를 입력하세요';

  @override
  String typeEmailToConfirm(Object email) {
    return '확인을 위해 $email을(를) 입력하세요';
  }

  @override
  String get emailMismatch => '이메일이 일치하지 않습니다';

  @override
  String get deleteForever => '영구 삭제';

  @override
  String get editProfile => '프로필 수정';

  @override
  String get save => '저장';

  @override
  String get changeAvatar => '프로필 사진 변경';

  @override
  String get city => '도시';

  @override
  String get max100Chars => '최대 100자';

  @override
  String get account => '계정';

  @override
  String get profileSignInPrompt => '로그인하고 프로필, 리뷰, 일정을 관리하세요.';

  @override
  String get emailNotVerified => '이메일 미인증';

  @override
  String get verifyToContribute => '인증하면 사진을 올리고 장소를 등록할 수 있습니다.';

  @override
  String get publicProfile => '공개 프로필';

  @override
  String get publicProfileSubtitle => '리뷰, 팔로워, 기여 점수';

  @override
  String get businessSubtitle => '관리하는 장소, 리뷰 답글, 프로모션';

  @override
  String get emailOnlyYou => '나만 볼 수 있는 이메일입니다';

  @override
  String get signOut => '로그아웃';

  @override
  String get reportSpam => '스팸 / 광고';

  @override
  String get reportFake => '허위 / 조작 리뷰';

  @override
  String get reportOffensive => '모욕 / 괴롭힘';

  @override
  String get reportInappropriate => '부적절한 콘텐츠';

  @override
  String get reportOther => '기타 사유';

  @override
  String get findVisitedPlace => '다녀온 장소 찾기…';

  @override
  String get placeNotFound => '장소를 찾을 수 없습니다';

  @override
  String get beFirstToShare => '첫 번째로 경험을 공유해 보세요.';

  @override
  String get reportThanks => '감사합니다. 검토하겠습니다.';

  @override
  String get reportContent => '콘텐츠 신고';

  @override
  String get reportDetails => '추가 설명(선택)';

  @override
  String get sendReport => '신고 보내기';

  @override
  String get options => '옵션';

  @override
  String get editReview => '리뷰 수정';

  @override
  String get deleteReview => '리뷰 삭제';

  @override
  String get deleteReviewQ => '리뷰를 삭제할까요?';

  @override
  String get deleteReviewBody => '리뷰가 장소와 내 프로필에서 삭제됩니다.';

  @override
  String get reviewDeleted => '리뷰를 삭제했습니다';

  @override
  String get noCommentsBeFirst => '아직 댓글이 없습니다. 첫 댓글을 남겨 보세요!';

  @override
  String get edited => '수정됨';

  @override
  String visitedOn(Object date) {
    return '$date 방문';
  }

  @override
  String get reviewHiddenNotice => '관리자가 숨긴 리뷰입니다. 나만 볼 수 있습니다.';

  @override
  String reviewPhotoN(Object index) {
    return '리뷰 사진 $index';
  }

  @override
  String commentsCount(Object count) {
    return '댓글 ($count)';
  }

  @override
  String get unlike => '좋아요 취소';

  @override
  String get like => '좋아요';

  @override
  String likesCount(int count) {
    return '좋아요 $count개';
  }

  @override
  String get yourReviewTag => '(내 리뷰)';

  @override
  String get unsaveReview => '리뷰 저장 취소';

  @override
  String get saveReview => '리뷰 저장';

  @override
  String get commentOptions => '댓글 옵션';

  @override
  String get signInToComment => '로그인하고 댓글 달기';

  @override
  String get verifyToComment => '이메일 인증 후 댓글을 달 수 있습니다';

  @override
  String get writeComment => '댓글 쓰기…';

  @override
  String get sendComment => '댓글 보내기';

  @override
  String get visitDate => '방문 날짜';

  @override
  String get pleaseChoosePlace => '장소를 선택해 주세요';

  @override
  String get pleaseRate => '별점을 1~5개 중에서 선택해 주세요';

  @override
  String contentMinChars(Object min) {
    return '최소 $min자 이상 입력해 주세요';
  }

  @override
  String get uploadingPhotos => '사진 업로드 중입니다. 잠시 기다려 주세요';

  @override
  String get post => '게시';

  @override
  String get choosePlace => '장소 선택';

  @override
  String get yourRating => '내 평점';

  @override
  String get titleOptional => '제목(선택)';

  @override
  String get yourExperience => '나의 경험';

  @override
  String get experienceHint => '분위기, 음식, 가격, 서비스 등을 들려주세요… (최소 20자)';

  @override
  String get visitDateOptional => '방문 날짜(선택)';

  @override
  String visitedOn2(Object date) {
    return '$date 방문';
  }

  @override
  String get clearDate => '날짜 지우기';

  @override
  String photosCount(Object count, Object max) {
    return '사진 ($count/$max)';
  }

  @override
  String get experienceSuits => '이런 분께 추천해요';

  @override
  String get postReview => '리뷰 게시';

  @override
  String get addPhoto => '사진 추가';

  @override
  String get retryUpload => '다시 업로드';

  @override
  String get removePhoto => '사진 삭제';

  @override
  String get tagGroupCompanion => '동행';

  @override
  String get tagGroupPurpose => '목적';

  @override
  String get tagGroupVibe => '분위기';

  @override
  String get ownerReply => '사장님 답글';

  @override
  String get hiddenBadge => '숨김';

  @override
  String get reviewPhoto => '리뷰 사진';

  @override
  String get saveToCollection => '컬렉션에 저장';

  @override
  String get newCollectionAction => '새 컬렉션 만들기';

  @override
  String get noCollectionsYet => '아직 컬렉션이 없습니다.';

  @override
  String placeCountPublic(int count) {
    return '장소 $count곳 · 공개';
  }

  @override
  String placeCountPrivate(int count) {
    return '장소 $count곳 · 비공개';
  }

  @override
  String get noPlacesShort => '장소 없음';

  @override
  String get collectionEmptyHint => '장소를 열고 \"컬렉션에 저장\"을 선택하세요.';

  @override
  String get removeFromCollection => '컬렉션에서 삭제';

  @override
  String get collectionOptions => '컬렉션 옵션';

  @override
  String get deleteCollectionQ => '컬렉션을 삭제할까요?';

  @override
  String get placesStayInApp => '장소는 앱에 그대로 남습니다.';

  @override
  String get edit => '수정';

  @override
  String get deleteCollection => '컬렉션 삭제';

  @override
  String get editCollection => '컬렉션 수정';

  @override
  String get newCollection => '새 컬렉션';

  @override
  String get collectionName => '컬렉션 이름';

  @override
  String get nameRequired => '이름을 입력해 주세요';

  @override
  String get descriptionOptional => '설명(선택)';

  @override
  String get public => '공개';

  @override
  String get publicHint => '다른 사람이 내 프로필에서 볼 수 있습니다';

  @override
  String get saveAndPlan => '저장하고 계획하기';

  @override
  String get savedSignInPrompt => '로그인하고 장소를 저장하고, 컬렉션을 만들고, 여행을 계획하세요.';

  @override
  String get trips => '여행';

  @override
  String get noSavedPlaces => '저장한 장소가 없습니다';

  @override
  String get savePlaceHint => '장소 페이지의 🔖 아이콘을 눌러 저장하세요.';

  @override
  String get noSavedReviews => '저장한 리뷰가 없습니다';

  @override
  String get noCollections => '컬렉션이 없습니다';

  @override
  String get collectionsHint =>
      '주제별로 장소를 모아 보세요: \"작업하기 좋은 카페\", \"호이안 길거리 음식\"…';

  @override
  String get tripSuggestion => '일정 추천';

  @override
  String get tripSuggestionSubtitle => '도시와 일수를 고르면 LocalGo가 계획해 드립니다';

  @override
  String get createTrip => '여행 만들기';

  @override
  String get noTrips => '아직 여행이 없습니다';

  @override
  String get noTripsHint => '일정을 만들고 장소를 추가해 날짜별로 정리하세요.';

  @override
  String get followers => '팔로워';

  @override
  String get noFollowers => '아직 팔로워가 없습니다';

  @override
  String get notFollowingAnyone => '아직 팔로우한 사람이 없습니다';

  @override
  String get topReviewers => '인기 리뷰어';

  @override
  String points(int points) {
    return '$points점';
  }

  @override
  String get profile => '프로필';

  @override
  String get reportUser => '사용자 신고';

  @override
  String get contributionPoints => '기여 점수';

  @override
  String get follow => '팔로우';

  @override
  String dayNWithDate(Object day, Object date) {
    return '$day일차 ($date)';
  }

  @override
  String get unscheduled => '일정 미정';

  @override
  String get planWithLocalGo => 'LocalGo로 계획하기';

  @override
  String addedToTrip(Object trip) {
    return '\"$trip\"에 추가했습니다';
  }

  @override
  String chooseDayFor(Object trip) {
    return '날짜 선택 · $trip';
  }

  @override
  String dayN(Object day) {
    return '$day일차';
  }

  @override
  String get createNewTrip => '새 여행 만들기';

  @override
  String get noTripsYet => '아직 여행이 없습니다.';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    return '$start – $end · 장소 $count곳';
  }

  @override
  String get stopNoteHint => '메모 (도착 시간, 추천 메뉴…)';

  @override
  String get deleteTripQ => '여행을 삭제할까요?';

  @override
  String get viewItinerary => '일정 보기';

  @override
  String get viewOnMap => '지도에서 보기';

  @override
  String get share => '공유';

  @override
  String get tripOptions => '여행 옵션';

  @override
  String get editDetails => '정보 수정';

  @override
  String get deleteTrip => '여행 삭제';

  @override
  String get private => '비공개';

  @override
  String get stopOptions => '장소 옵션';

  @override
  String get moveToAnotherDay => '다른 날로 이동';

  @override
  String get note => '메모';

  @override
  String get removeFromTrip => '여행에서 삭제';

  @override
  String get add => '추가';

  @override
  String get noUnscheduledPlaces => '일정을 정할 장소가 없습니다.';

  @override
  String get noPlacesForDay => '이 날에는 아직 장소가 없습니다.';

  @override
  String get noPlacesToShow => '표시할 장소가 없습니다';

  @override
  String get chooseTripDates => '출발일과 귀가일을 선택하세요';

  @override
  String tripMaxDays(Object max) {
    return '여행은 최대 $max일까지 가능합니다';
  }

  @override
  String get pleaseChooseTripDates => '출발일과 귀가일을 선택해 주세요';

  @override
  String get editTrip => '여행 수정';

  @override
  String get newTrip => '새 여행';

  @override
  String get tripName => '여행 이름';

  @override
  String get tripNameRequired => '여행 이름을 입력해 주세요';

  @override
  String get destinationOptional => '목적지(선택)';

  @override
  String get chooseDatesRange => '출발일 – 귀가일 선택';

  @override
  String get shortenTripWarning => '여행을 줄이면 삭제된 날의 장소는 \"일정 미정\"으로 이동합니다.';

  @override
  String tripTitleCityDays(Object city, int days) {
    return '$city $days일';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    return '$name (장소 $count곳)';
  }

  @override
  String get numberOfDays => '일수';

  @override
  String get oneDayLess => '하루 줄이기';

  @override
  String get oneDayMore => '하루 늘리기';

  @override
  String get departureDate => '출발일';

  @override
  String get interestsMax5 => '관심사(최대 5개)';

  @override
  String get planningItinerary => '일정을 짜는 중…';

  @override
  String get morning => '오전';

  @override
  String get lunch => '점심';

  @override
  String get afternoon => '오후';

  @override
  String get evening => '저녁';

  @override
  String get notEnoughPlaces => '추천할 장소가 부족합니다';

  @override
  String get notEnoughPlacesHint => '이 도시에는 아직 알맞은 장소가 없습니다. 다른 곳을 시도해 보세요.';

  @override
  String partialItinerary(Object city, int days) {
    return '$city에는 $days일 분량의 장소만 있습니다. 나머지 날은 직접 채울 수 있도록 비워 두었습니다.';
  }

  @override
  String get saveAsTrip => '여행으로 저장';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '기기 언어';

  @override
  String get catAttraction => '관광지';

  @override
  String get catBar => '바 & 펍';

  @override
  String get catCafe => '카페';

  @override
  String get catEntertainment => '엔터테인먼트';

  @override
  String get catHotel => '숙소';

  @override
  String get catNature => '자연';

  @override
  String get catRestaurant => '레스토랑';

  @override
  String get catShopping => '쇼핑';

  @override
  String get catStreetFood => '길거리 음식';

  @override
  String get tagBeautifulSpace => '예쁜 공간';

  @override
  String get tagBudget => '가성비 여행';

  @override
  String get tagCheap => '저렴함';

  @override
  String get tagCheckIn => '인생샷';

  @override
  String get tagDate => '데이트';

  @override
  String get tagFood => '먹거리';

  @override
  String get tagGreatView => '뷰 맛집';

  @override
  String get tagHiddenGem => '숨은 명소';

  @override
  String get tagLocalCulture => '현지 문화';

  @override
  String get tagQuiet => '조용함';

  @override
  String get tagSolo => '혼자 여행';

  @override
  String get tagTasty => '음식이 맛있음';

  @override
  String get tagWithFamily => '가족과 함께';

  @override
  String get tagWithFriends => '친구와 함께';

  @override
  String get tagWorkFriendly => '작업하기 좋음';

  @override
  String packageName(int days) {
    return '$days일 추천 노출';
  }
}
