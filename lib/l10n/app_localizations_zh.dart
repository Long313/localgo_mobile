// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navExplore => '探索';

  @override
  String get navMap => '地图';

  @override
  String get navCreate => '创建';

  @override
  String get navSaved => '已保存';

  @override
  String get navProfile => '我的';

  @override
  String get adLabel => '广告';

  @override
  String get mapYourLocation => '你的位置';

  @override
  String get errTimeout => '连接超时，请重试。';

  @override
  String get errNetwork => '无法连接服务器，请检查网络连接。';

  @override
  String get errGeneric => '出了点问题，请重试。';

  @override
  String get errInvalidResponse => '服务器响应无效。';

  @override
  String get errWrongPassword => '密码错误。';

  @override
  String get errSignInFailed => '登录失败，请重试。';

  @override
  String get errSocialDisabled => '此登录方式尚未启用。';

  @override
  String get errSocialUnavailable => '无法连接 Google / Apple，请稍后重试。';

  @override
  String get errSocialEmailRequired => '需要共享邮箱才能创建 LocalGo 账号。';

  @override
  String get errRetry => '请重试。';

  @override
  String get errValidation => '信息有误，请检查后重试。';

  @override
  String get errEmailTaken => '该邮箱已注册。';

  @override
  String get errInvalidCredentials => '邮箱或密码错误。';

  @override
  String get errAccountSuspended => '该账号已被停用。';

  @override
  String get errInvalidCode => '验证码错误或已过期。';

  @override
  String get errTooManyAttempts => '错误次数过多，请重新获取验证码。';

  @override
  String get errResendWait => '请等待 1 分钟后再重新发送验证码。';

  @override
  String get errTooFast => '操作过于频繁，请稍后重试。';

  @override
  String get errEmailNotVerified => '请先验证邮箱。';

  @override
  String get errImageType => '仅支持 JPEG、PNG 或 WebP 图片。';

  @override
  String get errImageTooLarge => '图片过大（最大 10MB）。';

  @override
  String get errPlaceNotFound => '未找到该地点。';

  @override
  String get errSignInRequired => '请登录后继续。';

  @override
  String get errSessionExpired => '登录已过期，请重新登录。';

  @override
  String get errReviewExists => '你已评价过该地点，请编辑原有评价。';

  @override
  String get errReviewDailyLimit => '你已达到今日评价上限。';

  @override
  String get errReviewNotFound => '未找到该评价。';

  @override
  String get errReviewEditForbidden => '你无法编辑此评价。';

  @override
  String get errReviewDeleteForbidden => '你无法删除此评价。';

  @override
  String get errLikeOwnReview => '不能给自己的评价点赞。';

  @override
  String get errInvalidVisitDate => '到访日期无效。';

  @override
  String get errInvalidTag => '标签无效。';

  @override
  String get errTooManyTags => '最多选择 10 个标签。';

  @override
  String get errInvalidImage => '图片无效。';

  @override
  String get errCommentNotFound => '未找到该评论。';

  @override
  String get errCommentDeleteForbidden => '你无法删除此评论。';

  @override
  String get errCollectionNotFound => '未找到该收藏夹。';

  @override
  String get errCollectionForbidden => '你无法编辑此收藏夹。';

  @override
  String get errCollectionLimit => '收藏夹已达上限 50 个。';

  @override
  String get errCollectionFull => '该收藏夹已有 500 个地点。';

  @override
  String get errTripNotFound => '未找到该行程。';

  @override
  String get errTripForbidden => '你无法编辑此行程。';

  @override
  String get errTripStopMissing => '该地点已不在行程中。';

  @override
  String get errTripDates => '返程日期必须不早于出发日期。';

  @override
  String get errTripTooLong => '行程最长 30 天。';

  @override
  String get errTripFull => '该行程已有 100 个地点。';

  @override
  String get errTripDayMissing => '该行程没有这一天。';

  @override
  String get errTripChanged => '行程刚刚有变动，请刷新后重试。';

  @override
  String get errFollowSelf => '不能关注自己。';

  @override
  String get errUserNotFound => '未找到该用户。';

  @override
  String get errAlreadyReported => '你已举报过此内容。';

  @override
  String get errContentGone => '该内容已不存在。';

  @override
  String get errPlaceEditForbidden => '你无法编辑此地点。';

  @override
  String get errPlaceManaged => '该地点已有商家管理。';

  @override
  String get errClaimPending => '你已为该地点提交申请，正在审核中。';

  @override
  String get errClaimLimit => '待审核的申请过多。';

  @override
  String get errClaimNotFound => '未找到该申请。';

  @override
  String get errClaimDecided => '该申请已处理。';

  @override
  String get errManagerNotFound => '该用户不管理此地点。';

  @override
  String get errReviewOwnPlace => '不能评价自己管理的地点。';

  @override
  String get errReplyForbidden => '只有已认证的店主才能回复。';

  @override
  String get errReplyNotFound => '该评价暂无回复。';

  @override
  String get errInvalidPackage => '推广套餐无效。';

  @override
  String get errPromotionDates => '开始日期须在今天至 60 天内。';

  @override
  String get errPromotionOverlap => '时间与该地点的另一推广活动重叠。';

  @override
  String get errPromotionNotFound => '未找到该推广活动。';

  @override
  String get errPromotionNotCancellable => '推广已结束或已处理。';

  @override
  String get errPromotionDecided => '推广已处理。';

  @override
  String get errPromotionExpired => '推广已过结束日期。';

  @override
  String get errPromotionNotPayable => '只能为已批准且未结束的推广付款。';

  @override
  String get errPromotionPaid => '该推广已付款。';

  @override
  String get errPaymentUnavailable => '在线支付暂时不可用。';

  @override
  String get errPaymentProvider => '无法连接支付网关，请稍后重试。';

  @override
  String get errDuplicateImage => '图片重复。';

  @override
  String get timeJustNow => '刚刚';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes 分钟前';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours 小时前';
  }

  @override
  String timeDaysAgo(int days) {
    return '$days 天前';
  }

  @override
  String get valEmailRequired => '请输入邮箱';

  @override
  String get valEmailInvalid => '邮箱格式无效';

  @override
  String get valPasswordRequired => '请输入密码';

  @override
  String get valPasswordRule => '至少 8 位，包含字母和数字';

  @override
  String get valThisField => '此项';

  @override
  String valRequired(Object label) {
    return '$label不能为空';
  }

  @override
  String get valNameMin => '名称至少 2 个字符';

  @override
  String get valNameMax => '名称最多 60 个字符';

  @override
  String get valCodeSixDigits => '验证码为 6 位数字';

  @override
  String avatarOf(Object name) {
    return '$name的头像';
  }

  @override
  String get loading => '加载中';

  @override
  String get loadMoreFailed => '加载失败，重试';

  @override
  String ratingOutOfFive(Object rating) {
    return '$rating 星（满分 5 星）';
  }

  @override
  String get rating1 => '很差';

  @override
  String get rating2 => '较差';

  @override
  String get rating3 => '一般';

  @override
  String get rating4 => '不错';

  @override
  String get rating5 => '非常棒';

  @override
  String get tapToRate => '点击评分';

  @override
  String get errorTitle => '出错了';

  @override
  String get retry => '重试';

  @override
  String errorPrefix(Object message) {
    return '错误：$message';
  }

  @override
  String get signIn => '登录';

  @override
  String get welcomeBack => '欢迎回到 LocalGo';

  @override
  String get password => '密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get forgotPasswordQ => '忘记密码？';

  @override
  String get noAccountRegister => '还没有账号？注册';

  @override
  String get forgotPassword => '忘记密码';

  @override
  String get forgotPasswordHint => '输入注册邮箱，我们会发送重置密码的验证码。';

  @override
  String get sendCode => '发送验证码';

  @override
  String get passwordChanged => '密码已修改，请重新登录。';

  @override
  String get resetPassword => '重置密码';

  @override
  String resetCodeSent(Object email) {
    return '如果 $email 已注册，6 位验证码已发送至该邮箱。';
  }

  @override
  String get changePassword => '修改密码';

  @override
  String get verificationCode => '验证码';

  @override
  String get newPassword => '新密码';

  @override
  String get createAccount => '创建账号';

  @override
  String get registerSubtitle => '分享体验，发现本地好去处';

  @override
  String get register => '注册';

  @override
  String get displayName => '昵称';

  @override
  String get haveAccountSignIn => '已有账号？登录';

  @override
  String get or => '或';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get continueWithApple => '使用 Apple 继续';

  @override
  String get tagline => '无论去哪儿，都有当地人带路';

  @override
  String get emailVerified => '邮箱已验证';

  @override
  String get newCodeSent => '新验证码已发送到你的邮箱';

  @override
  String get yourEmail => '你的邮箱';

  @override
  String get verifyEmail => '验证邮箱';

  @override
  String enterCodeSentTo(Object email) {
    return '请输入发送至 $email 的 6 位验证码';
  }

  @override
  String get verify => '验证';

  @override
  String get resendCode => '重新发送验证码';

  @override
  String get later => '稍后';

  @override
  String get bizNoPlaces => '你还没有管理任何地点';

  @override
  String get bizNoPlacesHint => '打开你的地点页面，选择“你是店主吗？”提交认证申请。';

  @override
  String get bizMyPlaces => '我的地点';

  @override
  String get bizVerificationRequests => '认证申请';

  @override
  String get business => '商家';

  @override
  String photoOf(Object name) {
    return '$name的照片';
  }

  @override
  String get hidden => '已隐藏';

  @override
  String unrepliedReviews(int count) {
    return '$count 条评价未回复';
  }

  @override
  String get allReviewsAnswered => '所有评价均已回复';

  @override
  String get placeGone => '该地点已不存在';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · 提交于 $date';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'LocalGo 反馈：$note';
  }

  @override
  String get withdrawRequest => '撤回申请';

  @override
  String get withdrawRequestQ => '撤回认证申请？';

  @override
  String get no => '否';

  @override
  String get replyToReviews => '回复评价';

  @override
  String get unanswered => '未回复';

  @override
  String get all => '全部';

  @override
  String get noReviewsYet => '暂无评价';

  @override
  String get newReviewsToAnswerAppearHere => '需要回复的新评价会显示在这里。';

  @override
  String get guestReviewsAppearHere => '顾客的评价会显示在这里。';

  @override
  String get report => '举报';

  @override
  String get deleteReply => '删除回复';

  @override
  String get editReply => '编辑回复';

  @override
  String get reply => '回复';

  @override
  String get replyPosted => '回复已发布';

  @override
  String get deleteReplyQ => '删除回复？';

  @override
  String get guestReviewKept => '顾客的评价会保留。';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get publicReply => '公开回复';

  @override
  String get publicReplyHint => '所有人都能在评价下方看到此回复，并标注“店主回复”。';

  @override
  String get replyPlaceholder => '感谢您的光临…';

  @override
  String get postReply => '发布回复';

  @override
  String get claimSent => '申请已提交，LocalGo 将联系你进行认证。';

  @override
  String get claimTitle => '认证店主身份';

  @override
  String get claimExplainer => '认证后，你可以更新地点信息、回复评价并查看统计数据。商家无法删除或隐藏评价。';

  @override
  String get businessName => '商家名称';

  @override
  String get minTwoChars => '至少 2 个字符';

  @override
  String get yourRole => '你的身份';

  @override
  String get yourRoleHint => '店主、经理…';

  @override
  String get businessPhone => '商家电话';

  @override
  String get businessPhoneHint => 'LocalGo 会拨打此号码进行认证';

  @override
  String get phone => '电话号码';

  @override
  String get phoneInvalid => '电话号码无效';

  @override
  String get noteOptional => '备注（可选）';

  @override
  String get claimNoteHint => '营业执照、方便联系的时间…';

  @override
  String get sendVerificationRequest => '提交认证申请';

  @override
  String get editInfo => '编辑信息';

  @override
  String get monday => '周一';

  @override
  String get tuesday => '周二';

  @override
  String get wednesday => '周三';

  @override
  String get thursday => '周四';

  @override
  String get friday => '周五';

  @override
  String get saturday => '周六';

  @override
  String get hoursMustDiffer => '营业时间和打烊时间不能相同';

  @override
  String get changesSaved => '已保存更改';

  @override
  String get about => '简介';

  @override
  String get websiteScheme => '网址必须以 http:// 或 https:// 开头';

  @override
  String get priceLevel => '价格水平';

  @override
  String get unknown => '未知';

  @override
  String get openingHours => '营业时间';

  @override
  String get multiSlotWarning => '部分日期有多个时段。在此修改后，每天只保留一个时段。';

  @override
  String get saveChanges => '保存更改';

  @override
  String opensOn(Object day) {
    return '$day开门时间';
  }

  @override
  String closesOn(Object day) {
    return '$day打烊时间';
  }

  @override
  String get closed => '休息';

  @override
  String get managePlace => '管理地点';

  @override
  String get days7 => '7 天';

  @override
  String get days30 => '30 天';

  @override
  String get days90 => '90 天';

  @override
  String get views => '浏览量';

  @override
  String get newSaves => '新增收藏';

  @override
  String get newReviews => '新评价';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    return '$reviews 条评价 · $saves 次收藏';
  }

  @override
  String get viewsPerDay => '每日浏览量';

  @override
  String get ratingDistribution => '评分分布';

  @override
  String get analyticsPrivacy => '匿名汇总数据，不含用户个人信息。';

  @override
  String get noViewsInPeriod => '此期间暂无浏览。';

  @override
  String viewsChartLabel(Object peak) {
    return '浏览量图表，单日最高 $peak 次';
  }

  @override
  String peakPerDay(Object peak) {
    return '最高：$peak 次/天';
  }

  @override
  String get allAnswered => '全部已回复';

  @override
  String unrepliedCount(int count) {
    return '$count 条评价未回复';
  }

  @override
  String get editInfoSubtitle => '简介、联系方式、营业时间';

  @override
  String get promotion => '推广';

  @override
  String get promotionSubtitle => '在“赞助”栏目中展示';

  @override
  String get viewPublicPage => '查看公开页面';

  @override
  String get paymentPageFailed => '无法打开支付页面。';

  @override
  String get paymentReceived => '已收到付款，推广将按计划日期进行。';

  @override
  String get paymentNotReceived => '尚未收到付款。';

  @override
  String get noTransactionYet => '暂无交易。';

  @override
  String get paymentCancelledOrExpired => '交易已取消或过期，你可以重新付款。';

  @override
  String get requestPromotion => '申请推广';

  @override
  String get noCampaigns => '暂无推广活动';

  @override
  String get noCampaignsHint => '选择套餐，让你的地点出现在“精选推荐”中。';

  @override
  String get promotionRequested => '申请已提交，LocalGo 审核后会通知你。';

  @override
  String get promotionExplainer =>
      '你的地点会出现在“探索”的“精选推荐”中，始终标注“赞助”，并与评价分开。推广不影响评分。';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo 会先审核申请；通过后，你可通过二维码转账（PayOS）付款，推广将按计划进行。';

  @override
  String paidOn(Object date) {
    return '已于 $date 付款';
  }

  @override
  String payAmount(Object amount) {
    return '支付 $amount';
  }

  @override
  String get alreadyPaidCheck => '已付款？重新检查';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'LocalGo 反馈：$note';
  }

  @override
  String get stopCampaign => '停止推广';

  @override
  String get cancelRequest => '取消申请';

  @override
  String get stopCampaignQ => '停止推广？';

  @override
  String get cancelPromotionQ => '取消推广申请？';

  @override
  String get noAutoRefund => '已支付的款项不会自动退还。';

  @override
  String get agree => '确定';

  @override
  String get choosePackage => '选择推广套餐';

  @override
  String packageDaysPrice(int days, Object price) {
    return '$days 天 · $price';
  }

  @override
  String packageDays(int days) {
    return '$days 天';
  }

  @override
  String get startDate => '开始日期';

  @override
  String get sendRequest => '提交申请';

  @override
  String get sponsoredContent => '赞助内容';

  @override
  String get sponsored => '赞助';

  @override
  String get featuredPicks => '精选推荐';

  @override
  String get noRatingsYet => '暂无评分';

  @override
  String get statusPending => '待审核';

  @override
  String get statusRunning => '进行中';

  @override
  String get statusAwaitingPayment => '待付款';

  @override
  String get statusApproved => '已批准';

  @override
  String get statusRejected => '已拒绝';

  @override
  String get statusCancelled => '已取消';

  @override
  String get shareExperience => '分享体验';

  @override
  String get createSignInPrompt => '登录后即可撰写评价、上传你去过的地方的照片。';

  @override
  String get createIntro => '真实的评价帮助大家选对地方。';

  @override
  String get createVerifyPrompt => '验证邮箱后即可开始写评价。';

  @override
  String get writeReview => '写评价';

  @override
  String get places => '地点';

  @override
  String get feed => '动态';

  @override
  String get following => '关注';

  @override
  String get placesEmptyHint => '社区添加地点后会显示在这里。';

  @override
  String get searchPlaces => '搜索地点';

  @override
  String get searchHint => '搜索咖啡馆、地点、区域…';

  @override
  String get recentlyUpdated => '最近更新';

  @override
  String get noReviewsAtAll => '还没有评价';

  @override
  String get feedEmpty => '动态为空';

  @override
  String get communityReviewsAppearHere => '社区的评价会显示在这里。';

  @override
  String get followReviewersHint => '关注评价达人，即可在此查看他们的新评价。';

  @override
  String get yourFeed => '你的动态';

  @override
  String get yourFeedSignIn => '登录并关注评价达人，查看他们的最新体验。';

  @override
  String get locationNotGranted => '未获得位置权限。你仍可按城市搜索或拖动地图。';

  @override
  String get locationDeniedForever => 'LocalGo 的位置权限已关闭。';

  @override
  String get openSettings => '打开设置';

  @override
  String get turnOnGps => '请开启设备的定位服务（GPS）。';

  @override
  String get locationFailed => '无法获取位置，请重试。';

  @override
  String get searchCityHint => '搜索城市、区域…';

  @override
  String get filters => '筛选';

  @override
  String get myLocation => '我的位置';

  @override
  String get list => '列表';

  @override
  String get noPlacesInArea => '该区域暂无地点';

  @override
  String nearYouWithin(Object km) {
    return '你附近 · $km 公里内';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return '地图中心附近 · $km 公里内';
  }

  @override
  String get noPlacesNearby => '附近暂无地点';

  @override
  String get noPlacesNearbyHint => '试试在筛选中扩大范围或选择其他城市。';

  @override
  String get noPlacesHereYet => '该区域还没有地点';

  @override
  String placeCount(int count) {
    return '$count 个地点';
  }

  @override
  String get nearbyRadius => '“附近”列表范围';

  @override
  String get experienceAllRequired => '体验（须全部满足）';

  @override
  String get reset => '重置';

  @override
  String get apply => '应用';

  @override
  String get notifications => '通知';

  @override
  String get markAllRead => '全部标为已读';

  @override
  String get noNotifications => '暂无通知';

  @override
  String get noNotificationsHint => '点赞、评论、新粉丝和 LocalGo 的消息会显示在这里。';

  @override
  String get unread => '未读';

  @override
  String get enablePushTitle => '开启推送通知';

  @override
  String get enablePushBody => '即使未打开应用，也能第一时间知道有人点赞、评论或关注你。';

  @override
  String get enablePushDenied => '你可以在设备设置中开启通知。';

  @override
  String get enablePush => '开启通知';

  @override
  String notificationsUnread(Object count) {
    return '通知（$count 条未读）';
  }

  @override
  String get onboard1Title => '发现本地好去处';

  @override
  String get onboard1Body => '寻找餐厅、咖啡馆、景点和小众秘境。';

  @override
  String get onboard2Title => '真实体验';

  @override
  String get onboard2Body => '阅读并分享真正去过的人写的评价。';

  @override
  String get onboard3Title => '收藏并规划行程';

  @override
  String get onboard3Body => '收藏喜欢的地点，安排你的旅程。';

  @override
  String get skip => '跳过';

  @override
  String get startExploring => '开始探索';

  @override
  String get next => '继续';

  @override
  String get unsave => '取消收藏';

  @override
  String get savePlace => '收藏地点';

  @override
  String get unsaved => '已取消收藏';

  @override
  String get placeSaved => '已收藏地点';

  @override
  String get collections => '收藏夹';

  @override
  String get addToTrip => '加入行程';

  @override
  String get linkOpenFailed => '无法打开链接';

  @override
  String get verifiedBusiness => '已认证商家';

  @override
  String get areYouOwner => '你是这家店的店主吗？';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return '$name的第 $index/$total 张照片';
  }

  @override
  String get placePendingNotice => '该地点正在审核中，仅你可见。';

  @override
  String get placeRejectedNotice => '该地点未通过审核。';

  @override
  String get placeHiddenNotice => '该地点已隐藏。';

  @override
  String get sunday => '周日';

  @override
  String seeAllCount(Object count) {
    return '查看全部（$count）';
  }

  @override
  String get noReviewsBeFirst => '还没有评价，快来分享第一条体验吧！';

  @override
  String distanceFromYou(Object distance) {
    return '距你 $distance';
  }

  @override
  String get directions => '导航';

  @override
  String get mapsOpenFailed => '无法打开地图应用';

  @override
  String get whereTo => '想去哪里？';

  @override
  String get searchTips => '输入地点或区域名称，越南语可不带声调，如“ca phe da nang”。';

  @override
  String get noMatchingPlaces => '没有找到相符的地点';

  @override
  String get noMatchingPlacesHint => '试试其他关键词或减少筛选条件。';

  @override
  String photoOfPlace(Object name) {
    return '$name的照片';
  }

  @override
  String get noPlacesYet => '还没有地点';

  @override
  String get accountDeleted => '账号已删除';

  @override
  String get deleteAccount => '删除账号';

  @override
  String deleteAccountWarning(Object email) {
    return '账号 $email 将被永久删除，无法恢复。';
  }

  @override
  String get deleteAccountWhat =>
      '将被删除：个人资料、头像、评价及其照片、评论、点赞、粉丝、收藏、收藏夹、行程以及地点管理权限。';

  @override
  String get deleteAccountPlacesKept => '你贡献的地点会保留给社区，但不再显示你的名字。';

  @override
  String get enterPasswordToConfirm => '输入密码以确认';

  @override
  String typeEmailToConfirm(Object email) {
    return '输入 $email 以确认';
  }

  @override
  String get emailMismatch => '邮箱不一致';

  @override
  String get deleteForever => '永久删除';

  @override
  String get editProfile => '编辑资料';

  @override
  String get save => '保存';

  @override
  String get changeAvatar => '更换头像';

  @override
  String get city => '城市';

  @override
  String get max100Chars => '最多 100 个字符';

  @override
  String get account => '账号';

  @override
  String get profileSignInPrompt => '登录以管理你的资料、评价和行程。';

  @override
  String get emailNotVerified => '邮箱未验证';

  @override
  String get verifyToContribute => '验证后即可上传照片和添加地点。';

  @override
  String get publicProfile => '公开主页';

  @override
  String get publicProfileSubtitle => '评价、粉丝、贡献积分';

  @override
  String get businessSubtitle => '你管理的地点、回复评价、推广';

  @override
  String get emailOnlyYou => '仅你可见此邮箱';

  @override
  String get signOut => '退出登录';

  @override
  String get reportSpam => '垃圾信息 / 广告';

  @override
  String get reportFake => '虚假 / 不实评价';

  @override
  String get reportOffensive => '侮辱、骚扰';

  @override
  String get reportInappropriate => '不当内容';

  @override
  String get reportOther => '其他原因';

  @override
  String get findVisitedPlace => '搜索你去过的地点…';

  @override
  String get placeNotFound => '未找到地点';

  @override
  String get beFirstToShare => '快来分享第一条体验吧。';

  @override
  String get reportThanks => '谢谢，我们会尽快处理。';

  @override
  String get reportContent => '举报内容';

  @override
  String get reportDetails => '补充说明（可选）';

  @override
  String get sendReport => '提交举报';

  @override
  String get options => '选项';

  @override
  String get editReview => '编辑评价';

  @override
  String get deleteReview => '删除评价';

  @override
  String get deleteReviewQ => '删除评价？';

  @override
  String get deleteReviewBody => '该评价将从地点和你的主页中移除。';

  @override
  String get reviewDeleted => '评价已删除';

  @override
  String get noCommentsBeFirst => '还没有评论，快来抢沙发！';

  @override
  String get edited => '已编辑';

  @override
  String visitedOn(Object date) {
    return '到访于 $date';
  }

  @override
  String get reviewHiddenNotice => '该评价已被管理员隐藏，仅你可见。';

  @override
  String reviewPhotoN(Object index) {
    return '评价照片 $index';
  }

  @override
  String commentsCount(Object count) {
    return '评论（$count）';
  }

  @override
  String get unlike => '取消点赞';

  @override
  String get like => '点赞';

  @override
  String likesCount(int count) {
    return '$count 个赞';
  }

  @override
  String get yourReviewTag => '（你的评价）';

  @override
  String get unsaveReview => '取消收藏评价';

  @override
  String get saveReview => '收藏评价';

  @override
  String get commentOptions => '评论选项';

  @override
  String get signInToComment => '登录后评论';

  @override
  String get verifyToComment => '验证邮箱后才能评论';

  @override
  String get writeComment => '写评论…';

  @override
  String get sendComment => '发送评论';

  @override
  String get visitDate => '到访日期';

  @override
  String get pleaseChoosePlace => '请选择地点';

  @override
  String get pleaseRate => '请打 1 到 5 星';

  @override
  String contentMinChars(Object min) {
    return '内容至少 $min 个字符';
  }

  @override
  String get uploadingPhotos => '正在上传照片，请稍候';

  @override
  String get post => '发布';

  @override
  String get choosePlace => '选择地点';

  @override
  String get yourRating => '你的评分';

  @override
  String get titleOptional => '标题（可选）';

  @override
  String get yourExperience => '你的体验';

  @override
  String get experienceHint => '说说环境、菜品、价格、服务……（至少 20 字）';

  @override
  String get visitDateOptional => '到访日期（可选）';

  @override
  String visitedOn2(Object date) {
    return '到访于 $date';
  }

  @override
  String get clearDate => '清除日期';

  @override
  String photosCount(Object count, Object max) {
    return '照片（$count/$max）';
  }

  @override
  String get experienceSuits => '适合';

  @override
  String get postReview => '发布评价';

  @override
  String get addPhoto => '添加照片';

  @override
  String get retryUpload => '重新上传';

  @override
  String get removePhoto => '移除照片';

  @override
  String get tagGroupCompanion => '同行';

  @override
  String get tagGroupPurpose => '目的';

  @override
  String get tagGroupVibe => '氛围';

  @override
  String get ownerReply => '店主回复';

  @override
  String get hiddenBadge => '已隐藏';

  @override
  String get reviewPhoto => '评价照片';

  @override
  String get saveToCollection => '保存到收藏夹';

  @override
  String get newCollectionAction => '新建收藏夹';

  @override
  String get noCollectionsYet => '你还没有收藏夹。';

  @override
  String placeCountPublic(int count) {
    return '$count 个地点 · 公开';
  }

  @override
  String placeCountPrivate(int count) {
    return '$count 个地点 · 私密';
  }

  @override
  String get noPlacesShort => '暂无地点';

  @override
  String get collectionEmptyHint => '打开一个地点并选择“保存到收藏夹”。';

  @override
  String get removeFromCollection => '从收藏夹移除';

  @override
  String get collectionOptions => '收藏夹选项';

  @override
  String get deleteCollectionQ => '删除收藏夹？';

  @override
  String get placesStayInApp => '地点仍保留在应用中。';

  @override
  String get edit => '编辑';

  @override
  String get deleteCollection => '删除收藏夹';

  @override
  String get editCollection => '编辑收藏夹';

  @override
  String get newCollection => '新收藏夹';

  @override
  String get collectionName => '收藏夹名称';

  @override
  String get nameRequired => '请输入名称';

  @override
  String get descriptionOptional => '描述（可选）';

  @override
  String get public => '公开';

  @override
  String get publicHint => '其他人可在你的主页看到';

  @override
  String get saveAndPlan => '收藏与规划';

  @override
  String get savedSignInPrompt => '登录后即可收藏地点、创建收藏夹和规划行程。';

  @override
  String get trips => '行程';

  @override
  String get noSavedPlaces => '还没有收藏地点';

  @override
  String get savePlaceHint => '在地点页面点击 🔖 图标即可收藏。';

  @override
  String get noSavedReviews => '还没有收藏评价';

  @override
  String get noCollections => '还没有收藏夹';

  @override
  String get collectionsHint => '按主题整理地点：“适合办公的咖啡馆”“会安小吃”……';

  @override
  String get tripSuggestion => '行程推荐';

  @override
  String get tripSuggestionSubtitle => '选择城市和天数，LocalGo 帮你规划';

  @override
  String get createTrip => '创建行程';

  @override
  String get noTrips => '还没有行程';

  @override
  String get noTripsHint => '创建行程，添加地点并按天安排。';

  @override
  String get followers => '粉丝';

  @override
  String get noFollowers => '还没有粉丝';

  @override
  String get notFollowingAnyone => '还没有关注任何人';

  @override
  String get topReviewers => '热门评价达人';

  @override
  String points(int points) {
    return '$points 分';
  }

  @override
  String get profile => '个人主页';

  @override
  String get reportUser => '举报用户';

  @override
  String get contributionPoints => '贡献积分';

  @override
  String get follow => '关注';

  @override
  String dayNWithDate(Object day, Object date) {
    return '第 $day 天（$date）';
  }

  @override
  String get unscheduled => '未安排';

  @override
  String get planWithLocalGo => '用 LocalGo 规划';

  @override
  String addedToTrip(Object trip) {
    return '已加入“$trip”';
  }

  @override
  String chooseDayFor(Object trip) {
    return '选择日期 · $trip';
  }

  @override
  String dayN(Object day) {
    return '第 $day 天';
  }

  @override
  String get createNewTrip => '新建行程';

  @override
  String get noTripsYet => '你还没有行程。';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    return '$start – $end · $count 个地点';
  }

  @override
  String get stopNoteHint => '备注（到达时间、推荐菜……）';

  @override
  String get deleteTripQ => '删除行程？';

  @override
  String get viewItinerary => '查看行程';

  @override
  String get viewOnMap => '在地图上查看';

  @override
  String get share => '分享';

  @override
  String get tripOptions => '行程选项';

  @override
  String get editDetails => '编辑信息';

  @override
  String get deleteTrip => '删除行程';

  @override
  String get private => '私密';

  @override
  String get stopOptions => '站点选项';

  @override
  String get moveToAnotherDay => '移到其他日期';

  @override
  String get note => '备注';

  @override
  String get removeFromTrip => '从行程移除';

  @override
  String get add => '添加';

  @override
  String get noUnscheduledPlaces => '没有待安排的地点。';

  @override
  String get noPlacesForDay => '这一天还没有地点。';

  @override
  String get noPlacesToShow => '暂无可显示的地点';

  @override
  String get chooseTripDates => '选择出发和返程日期';

  @override
  String tripMaxDays(Object max) {
    return '行程最长 $max 天';
  }

  @override
  String get pleaseChooseTripDates => '请选择出发和返程日期';

  @override
  String get editTrip => '编辑行程';

  @override
  String get newTrip => '新行程';

  @override
  String get tripName => '行程名称';

  @override
  String get tripNameRequired => '请为行程命名';

  @override
  String get destinationOptional => '目的地（可选）';

  @override
  String get chooseDatesRange => '选择出发 – 返程日期';

  @override
  String get shortenTripWarning => '缩短行程后，被删除日期的地点会移到“未安排”。';

  @override
  String tripTitleCityDays(Object city, int days) {
    return '$city $days 日游';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    return '$name（$count 个地点）';
  }

  @override
  String get numberOfDays => '天数';

  @override
  String get oneDayLess => '减少一天';

  @override
  String get oneDayMore => '增加一天';

  @override
  String get departureDate => '出发日期';

  @override
  String get interestsMax5 => '兴趣（最多 5 个）';

  @override
  String get planningItinerary => '正在规划行程…';

  @override
  String get morning => '上午';

  @override
  String get lunch => '午餐';

  @override
  String get afternoon => '下午';

  @override
  String get evening => '晚上';

  @override
  String get notEnoughPlaces => '地点不足，无法推荐';

  @override
  String get notEnoughPlacesHint => '该城市暂无合适的地点，试试其他地方吧。';

  @override
  String partialItinerary(Object city, int days) {
    return '$city目前只有够 $days 天的地点，其余日期留空供你自行添加。';
  }

  @override
  String get saveAsTrip => '保存为行程';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get catAttraction => '景点';

  @override
  String get catBar => '酒吧';

  @override
  String get catCafe => '咖啡馆';

  @override
  String get catEntertainment => '娱乐';

  @override
  String get catHotel => '住宿';

  @override
  String get catNature => '自然';

  @override
  String get catRestaurant => '餐厅';

  @override
  String get catShopping => '购物';

  @override
  String get catStreetFood => '街头小吃';

  @override
  String get tagBeautifulSpace => '环境优美';

  @override
  String get tagBudget => '省钱';

  @override
  String get tagCheap => '便宜';

  @override
  String get tagCheckIn => '打卡';

  @override
  String get tagDate => '约会';

  @override
  String get tagFood => '吃喝';

  @override
  String get tagGreatView => '风景好';

  @override
  String get tagHiddenGem => '小众宝藏';

  @override
  String get tagLocalCulture => '本地文化';

  @override
  String get tagQuiet => '安静';

  @override
  String get tagSolo => '独自旅行';

  @override
  String get tagTasty => '好吃';

  @override
  String get tagWithFamily => '家庭出游';

  @override
  String get tagWithFriends => '与朋友同行';

  @override
  String get tagWorkFriendly => '适合办公';

  @override
  String packageName(int days) {
    return '$days 天精选推荐';
  }
}
