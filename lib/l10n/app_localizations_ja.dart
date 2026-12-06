// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get navExplore => '探す';

  @override
  String get navMap => '地図';

  @override
  String get navCreate => '作成';

  @override
  String get navSaved => '保存済み';

  @override
  String get navProfile => 'マイページ';

  @override
  String get adLabel => '広告';

  @override
  String get mapYourLocation => '現在地';

  @override
  String get errTimeout => '接続がタイムアウトしました。もう一度お試しください。';

  @override
  String get errNetwork => 'サーバーに接続できません。ネットワーク接続を確認してください。';

  @override
  String get errGeneric => '問題が発生しました。もう一度お試しください。';

  @override
  String get errInvalidResponse => 'サーバーの応答が正しくありません。';

  @override
  String get errWrongPassword => 'パスワードが正しくありません。';

  @override
  String get errSignInFailed => 'ログインに失敗しました。もう一度お試しください。';

  @override
  String get errSocialDisabled => 'このログイン方法は有効になっていません。';

  @override
  String get errSocialUnavailable => 'Google / Apple に接続できません。しばらくしてからお試しください。';

  @override
  String get errSocialEmailRequired => 'LocalGo アカウントを作成するにはメールアドレスの共有が必要です。';

  @override
  String get errRetry => 'もう一度お試しください。';

  @override
  String get errValidation => '入力内容に誤りがあります。確認してください。';

  @override
  String get errEmailTaken => 'このメールアドレスは登録済みです。';

  @override
  String get errInvalidCredentials => 'メールアドレスまたはパスワードが正しくありません。';

  @override
  String get errAccountSuspended => 'このアカウントは停止されています。';

  @override
  String get errInvalidCode => 'コードが正しくないか、有効期限が切れています。';

  @override
  String get errTooManyAttempts => '誤りが多すぎます。新しいコードをリクエストしてください。';

  @override
  String get errResendWait => 'コードを再送するには1分お待ちください。';

  @override
  String get errTooFast => '操作が速すぎます。しばらくしてからお試しください。';

  @override
  String get errEmailNotVerified => '先にメールアドレスを認証してください。';

  @override
  String get errImageType => 'JPEG、PNG、WebP 画像のみ対応しています。';

  @override
  String get errImageTooLarge => '画像が大きすぎます（最大10MB）。';

  @override
  String get errPlaceNotFound => 'スポットが見つかりません。';

  @override
  String get errSignInRequired => '続けるにはログインしてください。';

  @override
  String get errSessionExpired => 'セッションの有効期限が切れました。再度ログインしてください。';

  @override
  String get errReviewExists => 'このスポットのレビューは投稿済みです。既存のレビューを編集してください。';

  @override
  String get errReviewDailyLimit => '本日のレビュー投稿上限に達しました。';

  @override
  String get errReviewNotFound => 'レビューが見つかりません。';

  @override
  String get errReviewEditForbidden => 'このレビューは編集できません。';

  @override
  String get errReviewDeleteForbidden => 'このレビューは削除できません。';

  @override
  String get errLikeOwnReview => '自分のレビューにはいいねできません。';

  @override
  String get errInvalidVisitDate => '訪問日が正しくありません。';

  @override
  String get errInvalidTag => 'タグが正しくありません。';

  @override
  String get errTooManyTags => 'タグは最大10個まで選べます。';

  @override
  String get errInvalidImage => '画像が正しくありません。';

  @override
  String get errCommentNotFound => 'コメントが見つかりません。';

  @override
  String get errCommentDeleteForbidden => 'このコメントは削除できません。';

  @override
  String get errCollectionNotFound => 'コレクションが見つかりません。';

  @override
  String get errCollectionForbidden => 'このコレクションは編集できません。';

  @override
  String get errCollectionLimit => 'コレクションは最大50個です。';

  @override
  String get errCollectionFull => 'このコレクションはすでに500件です。';

  @override
  String get errTripNotFound => '旅行が見つかりません。';

  @override
  String get errTripForbidden => 'この旅行は編集できません。';

  @override
  String get errTripStopMissing => 'このスポットはもう旅行に含まれていません。';

  @override
  String get errTripDates => '帰着日は出発日以降にしてください。';

  @override
  String get errTripTooLong => '旅行は最長30日です。';

  @override
  String get errTripFull => 'この旅行はすでに100件です。';

  @override
  String get errTripDayMissing => 'この旅行にその日はありません。';

  @override
  String get errTripChanged => '旅程が変更されました。再読み込みしてからお試しください。';

  @override
  String get errFollowSelf => '自分自身はフォローできません。';

  @override
  String get errUserNotFound => 'ユーザーが見つかりません。';

  @override
  String get errAlreadyReported => 'このコンテンツは報告済みです。';

  @override
  String get errContentGone => 'このコンテンツは存在しません。';

  @override
  String get errPlaceEditForbidden => 'このスポットは編集できません。';

  @override
  String get errPlaceManaged => 'このスポットはすでに事業者が管理しています。';

  @override
  String get errClaimPending => 'このスポットへの申請は送信済みで、審査中です。';

  @override
  String get errClaimLimit => '審査待ちの申請が多すぎます。';

  @override
  String get errClaimNotFound => '申請が見つかりません。';

  @override
  String get errClaimDecided => 'この申請はすでに処理されています。';

  @override
  String get errManagerNotFound => 'このユーザーはスポットを管理していません。';

  @override
  String get errReviewOwnPlace => '管理しているスポットにはレビューできません。';

  @override
  String get errReplyForbidden => '認証済みのオーナーのみ返信できます。';

  @override
  String get errReplyNotFound => 'このレビューには返信がありません。';

  @override
  String get errInvalidPackage => 'プロモーションプランが正しくありません。';

  @override
  String get errPromotionDates => '開始日は今日から60日以内にしてください。';

  @override
  String get errPromotionOverlap => 'このスポットの別のキャンペーンと期間が重なっています。';

  @override
  String get errPromotionNotFound => 'キャンペーンが見つかりません。';

  @override
  String get errPromotionNotCancellable => 'キャンペーンは終了したか、すでに処理されています。';

  @override
  String get errPromotionDecided => 'キャンペーンはすでに処理されています。';

  @override
  String get errPromotionExpired => 'キャンペーンの終了日を過ぎています。';

  @override
  String get errPromotionNotPayable => '承認済みで終了していないキャンペーンのみ支払えます。';

  @override
  String get errPromotionPaid => 'このキャンペーンは支払い済みです。';

  @override
  String get errPaymentUnavailable => 'オンライン決済は一時的に利用できません。';

  @override
  String get errPaymentProvider => '決済サービスに接続できません。しばらくしてからお試しください。';

  @override
  String get errDuplicateImage => '画像が重複しています。';

  @override
  String get timeJustNow => 'たった今';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes分前';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours時間前';
  }

  @override
  String timeDaysAgo(int days) {
    return '$days日前';
  }

  @override
  String get valEmailRequired => 'メールアドレスを入力してください';

  @override
  String get valEmailInvalid => 'メールアドレスが正しくありません';

  @override
  String get valPasswordRequired => 'パスワードを入力してください';

  @override
  String get valPasswordRule => '英字と数字を含む8文字以上';

  @override
  String get valThisField => 'この項目';

  @override
  String valRequired(Object label) {
    return '$labelを入力してください';
  }

  @override
  String get valNameMin => '名前は2文字以上にしてください';

  @override
  String get valNameMax => '名前は60文字以内にしてください';

  @override
  String get valCodeSixDigits => 'コードは6桁の数字です';

  @override
  String avatarOf(Object name) {
    return '$nameさんのプロフィール写真';
  }

  @override
  String get loading => '読み込み中';

  @override
  String get loadMoreFailed => '読み込みに失敗しました。再試行';

  @override
  String ratingOutOfFive(Object rating) {
    return '5つ星中 $rating';
  }

  @override
  String get rating1 => '最悪';

  @override
  String get rating2 => 'いまいち';

  @override
  String get rating3 => 'ふつう';

  @override
  String get rating4 => '良い';

  @override
  String get rating5 => '最高';

  @override
  String get tapToRate => 'タップして評価';

  @override
  String get errorTitle => 'エラーが発生しました';

  @override
  String get retry => '再試行';

  @override
  String errorPrefix(Object message) {
    return 'エラー: $message';
  }

  @override
  String get signIn => 'ログイン';

  @override
  String get welcomeBack => 'LocalGo へおかえりなさい';

  @override
  String get password => 'パスワード';

  @override
  String get showPassword => 'パスワードを表示';

  @override
  String get hidePassword => 'パスワードを隠す';

  @override
  String get forgotPasswordQ => 'パスワードをお忘れですか？';

  @override
  String get noAccountRegister => 'アカウントをお持ちでない方は登録';

  @override
  String get forgotPassword => 'パスワードを忘れた場合';

  @override
  String get forgotPasswordHint => '登録したメールアドレスを入力すると、パスワード再設定コードを送信します。';

  @override
  String get sendCode => 'コードを送信';

  @override
  String get passwordChanged => 'パスワードを変更しました。再度ログインしてください。';

  @override
  String get resetPassword => 'パスワードを再設定';

  @override
  String resetCodeSent(Object email) {
    return '$email が登録済みの場合、6桁のコードを送信しました。';
  }

  @override
  String get changePassword => 'パスワードを変更';

  @override
  String get verificationCode => '認証コード';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get createAccount => 'アカウント作成';

  @override
  String get registerSubtitle => '体験をシェアして地元のスポットを発見しよう';

  @override
  String get register => '登録';

  @override
  String get displayName => '表示名';

  @override
  String get haveAccountSignIn => 'アカウントをお持ちの方はログイン';

  @override
  String get or => 'または';

  @override
  String get continueWithGoogle => 'Google で続ける';

  @override
  String get continueWithApple => 'Apple で続ける';

  @override
  String get tagline => 'どこへ行っても地元の人が案内してくれる';

  @override
  String get emailVerified => 'メール認証が完了しました';

  @override
  String get newCodeSent => '新しいコードをメールで送信しました';

  @override
  String get yourEmail => 'お使いのメールアドレス';

  @override
  String get verifyEmail => 'メール認証';

  @override
  String enterCodeSentTo(Object email) {
    return '$email に送信した6桁のコードを入力してください';
  }

  @override
  String get verify => '認証する';

  @override
  String get resendCode => 'コードを再送';

  @override
  String get later => '後で';

  @override
  String get bizNoPlaces => '管理しているスポットはまだありません';

  @override
  String get bizNoPlacesHint => 'スポットのページで「オーナーですか？」を選んで認証を申請してください。';

  @override
  String get bizMyPlaces => 'マイスポット';

  @override
  String get bizVerificationRequests => '認証申請';

  @override
  String get business => 'ビジネス';

  @override
  String photoOf(Object name) {
    return '$nameの写真';
  }

  @override
  String get hidden => '非表示';

  @override
  String unrepliedReviews(int count) {
    return '未返信のレビュー $count件';
  }

  @override
  String get allReviewsAnswered => 'すべてのレビューに返信済み';

  @override
  String get placeGone => 'このスポットはもう存在しません';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business・$date 申請';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'LocalGo からのコメント: $note';
  }

  @override
  String get withdrawRequest => '申請を取り下げる';

  @override
  String get withdrawRequestQ => '認証申請を取り下げますか？';

  @override
  String get no => 'いいえ';

  @override
  String get replyToReviews => 'レビューに返信';

  @override
  String get unanswered => '未返信';

  @override
  String get all => 'すべて';

  @override
  String get noReviewsYet => 'まだレビューはありません';

  @override
  String get newReviewsToAnswerAppearHere => '返信が必要な新しいレビューがここに表示されます。';

  @override
  String get guestReviewsAppearHere => 'お客様のレビューがここに表示されます。';

  @override
  String get report => '報告';

  @override
  String get deleteReply => '返信を削除';

  @override
  String get editReply => '返信を編集';

  @override
  String get reply => '返信';

  @override
  String get replyPosted => '返信を投稿しました';

  @override
  String get deleteReplyQ => '返信を削除しますか？';

  @override
  String get guestReviewKept => 'お客様のレビューはそのまま残ります。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get publicReply => '公開返信';

  @override
  String get publicReplyHint => 'この返信は「オーナーからの返信」としてレビューの下に公開されます。';

  @override
  String get replyPlaceholder => 'ご来店ありがとうございます…';

  @override
  String get postReply => '返信を投稿';

  @override
  String get claimSent => '申請を送信しました。確認のため LocalGo からご連絡します。';

  @override
  String get claimTitle => 'オーナーであることを確認';

  @override
  String get claimExplainer =>
      '認証後は、スポット情報の更新、レビューへの返信、統計の確認ができます。事業者はレビューを削除・非表示にできません。';

  @override
  String get businessName => '事業者名';

  @override
  String get minTwoChars => '2文字以上';

  @override
  String get yourRole => '役職';

  @override
  String get yourRoleHint => 'オーナー、店長…';

  @override
  String get businessPhone => '事業者の電話番号';

  @override
  String get businessPhoneHint => '確認のため LocalGo からこの番号にお電話します';

  @override
  String get phone => '電話番号';

  @override
  String get phoneInvalid => '電話番号が正しくありません';

  @override
  String get noteOptional => 'メモ（任意）';

  @override
  String get claimNoteHint => '営業許可、連絡可能な時間帯…';

  @override
  String get sendVerificationRequest => '認証を申請';

  @override
  String get editInfo => '情報を編集';

  @override
  String get monday => '月曜日';

  @override
  String get tuesday => '火曜日';

  @override
  String get wednesday => '水曜日';

  @override
  String get thursday => '木曜日';

  @override
  String get friday => '金曜日';

  @override
  String get saturday => '土曜日';

  @override
  String get hoursMustDiffer => '開店時間と閉店時間は別の時刻にしてください';

  @override
  String get changesSaved => '変更を保存しました';

  @override
  String get about => '紹介';

  @override
  String get websiteScheme => 'ウェブサイトは http:// または https:// で始めてください';

  @override
  String get priceLevel => '価格帯';

  @override
  String get unknown => '不明';

  @override
  String get openingHours => '営業時間';

  @override
  String get multiSlotWarning => '複数の時間帯がある曜日があります。ここで変更すると各曜日1つの時間帯になります。';

  @override
  String get saveChanges => '変更を保存';

  @override
  String opensOn(Object day) {
    return '$dayの開店時間';
  }

  @override
  String closesOn(Object day) {
    return '$dayの閉店時間';
  }

  @override
  String get closed => '定休日';

  @override
  String get managePlace => 'スポットを管理';

  @override
  String get days7 => '7日間';

  @override
  String get days30 => '30日間';

  @override
  String get days90 => '90日間';

  @override
  String get views => '閲覧数';

  @override
  String get newSaves => '新規保存';

  @override
  String get newReviews => '新しいレビュー';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    return 'レビュー $reviews件・保存 $saves件';
  }

  @override
  String get viewsPerDay => '日別閲覧数';

  @override
  String get ratingDistribution => '評価の内訳';

  @override
  String get analyticsPrivacy => '匿名の集計データで、個人情報は含まれません。';

  @override
  String get noViewsInPeriod => 'この期間の閲覧はありません。';

  @override
  String viewsChartLabel(Object peak) {
    return '閲覧数グラフ、1日の最高 $peak回';
  }

  @override
  String peakPerDay(Object peak) {
    return '最高: $peak回/日';
  }

  @override
  String get allAnswered => 'すべて返信済み';

  @override
  String unrepliedCount(int count) {
    return '未返信のレビュー $count件';
  }

  @override
  String get editInfoSubtitle => '紹介・連絡先・営業時間';

  @override
  String get promotion => 'プロモーション';

  @override
  String get promotionSubtitle => '「スポンサー」枠に表示';

  @override
  String get viewPublicPage => '公開ページを見る';

  @override
  String get paymentPageFailed => '支払いページを開けませんでした。';

  @override
  String get paymentReceived => 'お支払いを確認しました。キャンペーンは予定どおり掲載されます。';

  @override
  String get paymentNotReceived => 'まだお支払いが確認できません。';

  @override
  String get noTransactionYet => 'まだ取引はありません。';

  @override
  String get paymentCancelledOrExpired => '取引はキャンセルまたは期限切れです。再度お支払いいただけます。';

  @override
  String get requestPromotion => 'プロモーションを申請';

  @override
  String get noCampaigns => 'キャンペーンはまだありません';

  @override
  String get noCampaignsHint => 'プランを申し込むとスポットが「注目スポット」に表示されます。';

  @override
  String get promotionRequested => '申請を送信しました。LocalGo の審査後にお知らせします。';

  @override
  String get promotionExplainer =>
      'スポットは「探す」の「注目スポット」に表示され、常に「スポンサー」と明記されレビューとは区別されます。評価には影響しません。';

  @override
  String get promotionPaymentExplainer =>
      'まず LocalGo が申請を審査します。承認後、QR振込（PayOS）でお支払いいただくと予定どおり掲載されます。';

  @override
  String paidOn(Object date) {
    return '$date 支払い済み';
  }

  @override
  String payAmount(Object amount) {
    return '$amountを支払う';
  }

  @override
  String get alreadyPaidCheck => '支払い済みですか？再確認';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'LocalGo からのコメント: $note';
  }

  @override
  String get stopCampaign => 'キャンペーンを停止';

  @override
  String get cancelRequest => '申請を取り消す';

  @override
  String get stopCampaignQ => 'キャンペーンを停止しますか？';

  @override
  String get cancelPromotionQ => 'プロモーション申請を取り消しますか？';

  @override
  String get noAutoRefund => 'お支払い済みの金額は自動では返金されません。';

  @override
  String get agree => 'OK';

  @override
  String get choosePackage => 'プロモーションプランを選択';

  @override
  String packageDaysPrice(int days, Object price) {
    return '$days日間・$price';
  }

  @override
  String packageDays(int days) {
    return '$days日間';
  }

  @override
  String get startDate => '開始日';

  @override
  String get sendRequest => '申請を送信';

  @override
  String get sponsoredContent => 'スポンサーコンテンツ';

  @override
  String get sponsored => 'スポンサー';

  @override
  String get featuredPicks => '注目スポット';

  @override
  String get noRatingsYet => 'まだ評価はありません';

  @override
  String get statusPending => '審査中';

  @override
  String get statusRunning => '掲載中';

  @override
  String get statusAwaitingPayment => '支払い待ち';

  @override
  String get statusApproved => '承認済み';

  @override
  String get statusRejected => '却下';

  @override
  String get statusCancelled => '取り消し';

  @override
  String get shareExperience => '体験をシェア';

  @override
  String get createSignInPrompt => 'ログインして、訪れた場所のレビューや写真を投稿しましょう。';

  @override
  String get createIntro => '本物のレビューがみんなの場所選びに役立ちます。';

  @override
  String get createVerifyPrompt => 'メール認証をするとレビューを書けるようになります。';

  @override
  String get writeReview => 'レビューを書く';

  @override
  String get places => 'スポット';

  @override
  String get feed => 'フィード';

  @override
  String get following => 'フォロー中';

  @override
  String get placesEmptyHint => 'コミュニティが追加したスポットがここに表示されます。';

  @override
  String get searchPlaces => 'スポットを検索';

  @override
  String get searchHint => 'カフェ、スポット、エリアを検索…';

  @override
  String get recentlyUpdated => '最近の更新';

  @override
  String get noReviewsAtAll => 'まだレビューはありません';

  @override
  String get feedEmpty => 'フィードは空です';

  @override
  String get communityReviewsAppearHere => 'コミュニティのレビューがここに表示されます。';

  @override
  String get followReviewersHint => 'レビュアーをフォローすると新しいレビューがここに表示されます。';

  @override
  String get yourFeed => 'あなたのフィード';

  @override
  String get yourFeedSignIn => 'ログインしてレビュアーをフォローし、最新の体験をチェックしましょう。';

  @override
  String get locationNotGranted => '位置情報の権限がありません。都市名で検索するか地図を動かしてください。';

  @override
  String get locationDeniedForever => 'LocalGo の位置情報がオフになっています。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get turnOnGps => '端末の位置情報サービス（GPS）をオンにしてください。';

  @override
  String get locationFailed => '位置情報を取得できませんでした。もう一度お試しください。';

  @override
  String get searchCityHint => '都市・エリアを検索…';

  @override
  String get filters => '絞り込み';

  @override
  String get myLocation => '現在地';

  @override
  String get list => 'リスト';

  @override
  String get noPlacesInArea => 'このエリアにスポットはありません';

  @override
  String nearYouWithin(Object km) {
    return '現在地周辺・${km}km以内';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return '地図の中心周辺・${km}km以内';
  }

  @override
  String get noPlacesNearby => '近くにスポットはありません';

  @override
  String get noPlacesNearbyHint => '絞り込みで半径を広げるか、別の都市を選んでください。';

  @override
  String get noPlacesHereYet => 'このエリアにはまだスポットがありません';

  @override
  String placeCount(int count) {
    return '$count件のスポット';
  }

  @override
  String get nearbyRadius => '「近く」リストの半径';

  @override
  String get experienceAllRequired => '体験（すべて一致）';

  @override
  String get reset => 'リセット';

  @override
  String get apply => '適用';

  @override
  String get notifications => 'お知らせ';

  @override
  String get markAllRead => 'すべて既読にする';

  @override
  String get noNotifications => 'お知らせはまだありません';

  @override
  String get noNotificationsHint =>
      'いいね、コメント、新しいフォロワー、LocalGo からのお知らせがここに表示されます。';

  @override
  String get unread => '未読';

  @override
  String get enablePushTitle => 'プッシュ通知をオンにする';

  @override
  String get enablePushBody => 'アプリを閉じていても、いいね・コメント・フォローをすぐにお知らせします。';

  @override
  String get enablePushDenied => '端末の設定から通知をオンにできます。';

  @override
  String get enablePush => '通知をオンにする';

  @override
  String notificationsUnread(Object count) {
    return 'お知らせ（未読 $count件）';
  }

  @override
  String get onboard1Title => '地元の魅力を発見';

  @override
  String get onboard1Body => 'レストラン、カフェ、観光地、穴場を見つけよう。';

  @override
  String get onboard2Title => 'リアルな体験';

  @override
  String get onboard2Body => '実際に訪れた人のレビューを読んでシェアしよう。';

  @override
  String get onboard3Title => '保存して旅を計画';

  @override
  String get onboard3Body => 'お気に入りのスポットを保存して旅を計画しよう。';

  @override
  String get skip => 'スキップ';

  @override
  String get startExploring => '探索を始める';

  @override
  String get next => '次へ';

  @override
  String get unsave => '保存を解除';

  @override
  String get savePlace => 'スポットを保存';

  @override
  String get unsaved => '保存を解除しました';

  @override
  String get placeSaved => 'スポットを保存しました';

  @override
  String get collections => 'コレクション';

  @override
  String get addToTrip => '旅行に追加';

  @override
  String get linkOpenFailed => 'リンクを開けませんでした';

  @override
  String get verifiedBusiness => '認証済み事業者';

  @override
  String get areYouOwner => 'このスポットのオーナーですか？';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return '$nameの写真 $index/$total';
  }

  @override
  String get placePendingNotice => 'このスポットは審査中です。あなたにだけ表示されています。';

  @override
  String get placeRejectedNotice => 'このスポットは却下されました。';

  @override
  String get placeHiddenNotice => 'このスポットは非表示です。';

  @override
  String get sunday => '日曜日';

  @override
  String seeAllCount(Object count) {
    return 'すべて見る（$count）';
  }

  @override
  String get noReviewsBeFirst => 'まだレビューはありません。最初の体験をシェアしよう！';

  @override
  String distanceFromYou(Object distance) {
    return '現在地から $distance';
  }

  @override
  String get directions => '経路';

  @override
  String get mapsOpenFailed => '地図アプリを開けませんでした';

  @override
  String get whereTo => 'どこへ行きたいですか？';

  @override
  String get searchTips =>
      'スポット名やエリア名を入力してください。声調記号なしでも検索できます（例: \"ca phe da nang\"）。';

  @override
  String get noMatchingPlaces => '該当するスポットはありません';

  @override
  String get noMatchingPlacesHint => '別のキーワードを試すか、絞り込みを減らしてください。';

  @override
  String photoOfPlace(Object name) {
    return '$nameの写真';
  }

  @override
  String get noPlacesYet => 'まだスポットはありません';

  @override
  String get accountDeleted => 'アカウントを削除しました';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String deleteAccountWarning(Object email) {
    return 'アカウント $email は完全に削除され、復元できません。';
  }

  @override
  String get deleteAccountWhat =>
      '削除されるもの: プロフィール、プロフィール写真、レビューとその写真、コメント、いいね、フォロワー、保存、コレクション、旅行、スポット管理権限。';

  @override
  String get deleteAccountPlacesKept =>
      '投稿したスポットはコミュニティに残りますが、あなたの名前は表示されなくなります。';

  @override
  String get enterPasswordToConfirm => '確認のためパスワードを入力してください';

  @override
  String typeEmailToConfirm(Object email) {
    return '確認のため $email と入力してください';
  }

  @override
  String get emailMismatch => 'メールアドレスが一致しません';

  @override
  String get deleteForever => '完全に削除';

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get save => '保存';

  @override
  String get changeAvatar => 'プロフィール写真を変更';

  @override
  String get city => '都市';

  @override
  String get max100Chars => '100文字以内';

  @override
  String get account => 'アカウント';

  @override
  String get profileSignInPrompt => 'ログインしてプロフィール、レビュー、旅程を管理しましょう。';

  @override
  String get emailNotVerified => 'メール未認証';

  @override
  String get verifyToContribute => '認証すると写真の投稿やスポットの追加ができます。';

  @override
  String get publicProfile => '公開プロフィール';

  @override
  String get publicProfileSubtitle => 'レビュー・フォロワー・貢献ポイント';

  @override
  String get businessSubtitle => '管理スポット・レビュー返信・プロモーション';

  @override
  String get emailOnlyYou => 'このメールアドレスはあなたにだけ表示されます';

  @override
  String get signOut => 'ログアウト';

  @override
  String get reportSpam => 'スパム・宣伝';

  @override
  String get reportFake => '偽の・不正なレビュー';

  @override
  String get reportOffensive => '攻撃的・嫌がらせ';

  @override
  String get reportInappropriate => '不適切なコンテンツ';

  @override
  String get reportOther => 'その他の理由';

  @override
  String get findVisitedPlace => '訪れたスポットを検索…';

  @override
  String get placeNotFound => 'スポットが見つかりません';

  @override
  String get beFirstToShare => '最初の体験をシェアしよう。';

  @override
  String get reportThanks => 'ありがとうございます。確認いたします。';

  @override
  String get reportContent => 'コンテンツを報告';

  @override
  String get reportDetails => '詳細（任意）';

  @override
  String get sendReport => '報告を送信';

  @override
  String get options => 'オプション';

  @override
  String get editReview => 'レビューを編集';

  @override
  String get deleteReview => 'レビューを削除';

  @override
  String get deleteReviewQ => 'レビューを削除しますか？';

  @override
  String get deleteReviewBody => 'レビューはスポットとプロフィールから削除されます。';

  @override
  String get reviewDeleted => 'レビューを削除しました';

  @override
  String get noCommentsBeFirst => 'まだコメントはありません。最初のコメントを書こう！';

  @override
  String get edited => '編集済み';

  @override
  String visitedOn(Object date) {
    return '$date 訪問';
  }

  @override
  String get reviewHiddenNotice => 'このレビューは管理者により非表示にされました。あなたにだけ表示されています。';

  @override
  String reviewPhotoN(Object index) {
    return 'レビュー写真 $index';
  }

  @override
  String commentsCount(Object count) {
    return 'コメント（$count）';
  }

  @override
  String get unlike => 'いいねを取り消す';

  @override
  String get like => 'いいね';

  @override
  String likesCount(int count) {
    return 'いいね $count件';
  }

  @override
  String get yourReviewTag => '（あなたのレビュー）';

  @override
  String get unsaveReview => 'レビューの保存を解除';

  @override
  String get saveReview => 'レビューを保存';

  @override
  String get commentOptions => 'コメントのオプション';

  @override
  String get signInToComment => 'ログインしてコメント';

  @override
  String get verifyToComment => 'メール認証をするとコメントできます';

  @override
  String get writeComment => 'コメントを書く…';

  @override
  String get sendComment => 'コメントを送信';

  @override
  String get visitDate => '訪問日';

  @override
  String get pleaseChoosePlace => 'スポットを選んでください';

  @override
  String get pleaseRate => '星1〜5で評価してください';

  @override
  String contentMinChars(Object min) {
    return '$min文字以上入力してください';
  }

  @override
  String get uploadingPhotos => '写真をアップロード中です。お待ちください';

  @override
  String get post => '投稿';

  @override
  String get choosePlace => 'スポットを選ぶ';

  @override
  String get yourRating => 'あなたの評価';

  @override
  String get titleOptional => 'タイトル（任意）';

  @override
  String get yourExperience => 'あなたの体験';

  @override
  String get experienceHint => '雰囲気、料理、価格、サービスなどを教えてください…（20文字以上）';

  @override
  String get visitDateOptional => '訪問日（任意）';

  @override
  String visitedOn2(Object date) {
    return '$date 訪問';
  }

  @override
  String get clearDate => '日付をクリア';

  @override
  String photosCount(Object count, Object max) {
    return '写真（$count/$max）';
  }

  @override
  String get experienceSuits => 'この体験がおすすめな人';

  @override
  String get postReview => 'レビューを投稿';

  @override
  String get addPhoto => '写真を追加';

  @override
  String get retryUpload => '再アップロード';

  @override
  String get removePhoto => '写真を削除';

  @override
  String get tagGroupCompanion => '同行者';

  @override
  String get tagGroupPurpose => '目的';

  @override
  String get tagGroupVibe => '雰囲気';

  @override
  String get ownerReply => 'オーナーからの返信';

  @override
  String get hiddenBadge => '非表示';

  @override
  String get reviewPhoto => 'レビュー写真';

  @override
  String get saveToCollection => 'コレクションに保存';

  @override
  String get newCollectionAction => '新しいコレクションを作成';

  @override
  String get noCollectionsYet => 'コレクションはまだありません。';

  @override
  String placeCountPublic(int count) {
    return '$count件・公開';
  }

  @override
  String placeCountPrivate(int count) {
    return '$count件・非公開';
  }

  @override
  String get noPlacesShort => 'スポットなし';

  @override
  String get collectionEmptyHint => 'スポットを開いて「コレクションに保存」を選んでください。';

  @override
  String get removeFromCollection => 'コレクションから削除';

  @override
  String get collectionOptions => 'コレクションのオプション';

  @override
  String get deleteCollectionQ => 'コレクションを削除しますか？';

  @override
  String get placesStayInApp => 'スポットはアプリに残ります。';

  @override
  String get edit => '編集';

  @override
  String get deleteCollection => 'コレクションを削除';

  @override
  String get editCollection => 'コレクションを編集';

  @override
  String get newCollection => '新しいコレクション';

  @override
  String get collectionName => 'コレクション名';

  @override
  String get nameRequired => '名前を入力してください';

  @override
  String get descriptionOptional => '説明（任意）';

  @override
  String get public => '公開';

  @override
  String get publicHint => '他の人があなたのプロフィールで見られます';

  @override
  String get saveAndPlan => '保存して計画';

  @override
  String get savedSignInPrompt => 'ログインしてスポットの保存、コレクション作成、旅行計画をしましょう。';

  @override
  String get trips => '旅行';

  @override
  String get noSavedPlaces => '保存したスポットはありません';

  @override
  String get savePlaceHint => 'スポットページの 🔖 アイコンをタップして保存します。';

  @override
  String get noSavedReviews => '保存したレビューはありません';

  @override
  String get noCollections => 'コレクションはありません';

  @override
  String get collectionsHint => 'テーマ別にまとめよう：「作業向きカフェ」「ホイアンの屋台グルメ」…';

  @override
  String get tripSuggestion => '旅程の提案';

  @override
  String get tripSuggestionSubtitle => '都市と日数を選ぶと LocalGo がプランを作成します';

  @override
  String get createTrip => '旅行を作成';

  @override
  String get noTrips => '旅行はまだありません';

  @override
  String get noTripsHint => '旅程を作成し、スポットを追加して日ごとに並べましょう。';

  @override
  String get followers => 'フォロワー';

  @override
  String get noFollowers => 'フォロワーはまだいません';

  @override
  String get notFollowingAnyone => 'まだ誰もフォローしていません';

  @override
  String get topReviewers => '人気レビュアー';

  @override
  String points(int points) {
    return '$pointsポイント';
  }

  @override
  String get profile => 'プロフィール';

  @override
  String get reportUser => 'ユーザーを報告';

  @override
  String get contributionPoints => '貢献ポイント';

  @override
  String get follow => 'フォロー';

  @override
  String dayNWithDate(Object day, Object date) {
    return '$day日目（$date）';
  }

  @override
  String get unscheduled => '未定';

  @override
  String get planWithLocalGo => 'LocalGo で計画';

  @override
  String addedToTrip(Object trip) {
    return '「$trip」に追加しました';
  }

  @override
  String chooseDayFor(Object trip) {
    return '日を選択・$trip';
  }

  @override
  String dayN(Object day) {
    return '$day日目';
  }

  @override
  String get createNewTrip => '新しい旅行を作成';

  @override
  String get noTripsYet => '旅行はまだありません。';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    return '$start – $end・$count件';
  }

  @override
  String get stopNoteHint => 'メモ（到着時間、おすすめ料理…）';

  @override
  String get deleteTripQ => '旅行を削除しますか？';

  @override
  String get viewItinerary => '旅程を見る';

  @override
  String get viewOnMap => '地図で見る';

  @override
  String get share => '共有';

  @override
  String get tripOptions => '旅行のオプション';

  @override
  String get editDetails => '情報を編集';

  @override
  String get deleteTrip => '旅行を削除';

  @override
  String get private => '非公開';

  @override
  String get stopOptions => 'スポットのオプション';

  @override
  String get moveToAnotherDay => '別の日に移動';

  @override
  String get note => 'メモ';

  @override
  String get removeFromTrip => '旅行から削除';

  @override
  String get add => '追加';

  @override
  String get noUnscheduledPlaces => '未定のスポットはありません。';

  @override
  String get noPlacesForDay => 'この日のスポットはまだありません。';

  @override
  String get noPlacesToShow => '表示できるスポットはありません';

  @override
  String get chooseTripDates => '出発日と帰着日を選択';

  @override
  String tripMaxDays(Object max) {
    return '旅行は最長$max日です';
  }

  @override
  String get pleaseChooseTripDates => '出発日と帰着日を選択してください';

  @override
  String get editTrip => '旅行を編集';

  @override
  String get newTrip => '新しい旅行';

  @override
  String get tripName => '旅行名';

  @override
  String get tripNameRequired => '旅行名を入力してください';

  @override
  String get destinationOptional => '目的地（任意）';

  @override
  String get chooseDatesRange => '出発日〜帰着日を選択';

  @override
  String get shortenTripWarning => '旅行を短くすると、削除された日のスポットは「未定」に移動します。';

  @override
  String tripTitleCityDays(Object city, int days) {
    return '$city $days日間';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    return '$name（$count件）';
  }

  @override
  String get numberOfDays => '日数';

  @override
  String get oneDayLess => '1日減らす';

  @override
  String get oneDayMore => '1日増やす';

  @override
  String get departureDate => '出発日';

  @override
  String get interestsMax5 => '興味（最大5つ）';

  @override
  String get planningItinerary => '旅程を作成中…';

  @override
  String get morning => '午前';

  @override
  String get lunch => 'ランチ';

  @override
  String get afternoon => '午後';

  @override
  String get evening => '夜';

  @override
  String get notEnoughPlaces => '提案できるスポットが足りません';

  @override
  String get notEnoughPlacesHint => 'この都市にはまだ条件に合うスポットがありません。別の場所をお試しください。';

  @override
  String partialItinerary(Object city, int days) {
    return '$cityは$days日分のスポットしかありません。残りの日は空けてあるので自由に追加してください。';
  }

  @override
  String get saveAsTrip => '旅行として保存';

  @override
  String get language => '言語';

  @override
  String get languageSystem => '端末の言語';

  @override
  String get catAttraction => '観光スポット';

  @override
  String get catBar => 'バー・パブ';

  @override
  String get catCafe => 'カフェ';

  @override
  String get catEntertainment => 'エンタメ';

  @override
  String get catHotel => '宿泊';

  @override
  String get catNature => '自然';

  @override
  String get catRestaurant => 'レストラン';

  @override
  String get catShopping => 'ショッピング';

  @override
  String get catStreetFood => '屋台グルメ';

  @override
  String get tagBeautifulSpace => '素敵な空間';

  @override
  String get tagBudget => '節約旅';

  @override
  String get tagCheap => '安い';

  @override
  String get tagCheckIn => '映えスポット';

  @override
  String get tagDate => 'デート';

  @override
  String get tagFood => 'グルメ';

  @override
  String get tagGreatView => '眺めが良い';

  @override
  String get tagHiddenGem => '穴場';

  @override
  String get tagLocalCulture => '地元文化';

  @override
  String get tagQuiet => '静か';

  @override
  String get tagSolo => '一人旅';

  @override
  String get tagTasty => '料理が美味しい';

  @override
  String get tagWithFamily => '家族と';

  @override
  String get tagWithFriends => '友達と';

  @override
  String get tagWorkFriendly => '作業向き';

  @override
  String packageName(int days) {
    return '$days日間の注目掲載';
  }
}
