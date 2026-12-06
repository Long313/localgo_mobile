// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navExplore => 'Explore';

  @override
  String get navMap => 'Map';

  @override
  String get navCreate => 'Create';

  @override
  String get navSaved => 'Saved';

  @override
  String get navProfile => 'Profile';

  @override
  String get adLabel => 'Ad';

  @override
  String get mapYourLocation => 'Your location';

  @override
  String get errTimeout => 'The connection timed out. Please try again.';

  @override
  String get errNetwork =>
      'Can\'t reach the server. Check your internet connection.';

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String get errInvalidResponse => 'The server sent an invalid response.';

  @override
  String get errWrongPassword => 'Incorrect password.';

  @override
  String get errSignInFailed => 'Sign-in failed. Please try again.';

  @override
  String get errSocialDisabled => 'This sign-in method isn\'t enabled.';

  @override
  String get errSocialUnavailable =>
      'Can\'t reach Google / Apple. Please try again later.';

  @override
  String get errSocialEmailRequired =>
      'Sharing your email is required to create a LocalGo account.';

  @override
  String get errRetry => 'Please try again.';

  @override
  String get errValidation =>
      'Some information is invalid. Please check and try again.';

  @override
  String get errEmailTaken => 'This email is already registered.';

  @override
  String get errInvalidCredentials => 'Incorrect email or password.';

  @override
  String get errAccountSuspended => 'This account has been suspended.';

  @override
  String get errInvalidCode => 'The code is incorrect or has expired.';

  @override
  String get errTooManyAttempts =>
      'Too many wrong attempts. Request a new code.';

  @override
  String get errResendWait =>
      'Please wait 1 minute before requesting another code.';

  @override
  String get errTooFast => 'You\'re going too fast. Please try again later.';

  @override
  String get errEmailNotVerified => 'Please verify your email first.';

  @override
  String get errImageType => 'Only JPEG, PNG or WebP images are supported.';

  @override
  String get errImageTooLarge => 'Image too large (max 10 MB).';

  @override
  String get errPlaceNotFound => 'Place not found.';

  @override
  String get errSignInRequired => 'Please sign in to continue.';

  @override
  String get errSessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get errReviewExists =>
      'You already reviewed this place. Edit your existing review instead.';

  @override
  String get errReviewDailyLimit => 'You\'ve reached today\'s review limit.';

  @override
  String get errReviewNotFound => 'Review not found.';

  @override
  String get errReviewEditForbidden => 'You can\'t edit this review.';

  @override
  String get errReviewDeleteForbidden => 'You can\'t delete this review.';

  @override
  String get errLikeOwnReview => 'You can\'t like your own review.';

  @override
  String get errInvalidVisitDate => 'Invalid visit date.';

  @override
  String get errInvalidTag => 'Invalid tag.';

  @override
  String get errTooManyTags => 'Choose up to 10 tags.';

  @override
  String get errInvalidImage => 'Invalid image.';

  @override
  String get errCommentNotFound => 'Comment not found.';

  @override
  String get errCommentDeleteForbidden => 'You can\'t delete this comment.';

  @override
  String get errCollectionNotFound => 'Collection not found.';

  @override
  String get errCollectionForbidden => 'You can\'t edit this collection.';

  @override
  String get errCollectionLimit =>
      'You already have the maximum of 50 collections.';

  @override
  String get errCollectionFull => 'This collection already has 500 places.';

  @override
  String get errTripNotFound => 'Trip not found.';

  @override
  String get errTripForbidden => 'You can\'t edit this trip.';

  @override
  String get errTripStopMissing => 'This place is no longer in the trip.';

  @override
  String get errTripDates =>
      'The return date must be on or after the start date.';

  @override
  String get errTripTooLong => 'A trip can last at most 30 days.';

  @override
  String get errTripFull => 'This trip already has 100 places.';

  @override
  String get errTripDayMissing => 'This trip doesn\'t have that day.';

  @override
  String get errTripChanged =>
      'The itinerary just changed. Reload and try again.';

  @override
  String get errFollowSelf => 'You can\'t follow yourself.';

  @override
  String get errUserNotFound => 'User not found.';

  @override
  String get errAlreadyReported => 'You already reported this content.';

  @override
  String get errContentGone => 'This content no longer exists.';

  @override
  String get errPlaceEditForbidden => 'You can\'t edit this place.';

  @override
  String get errPlaceManaged => 'This place is already managed by a business.';

  @override
  String get errClaimPending =>
      'You already sent a request for this place; it\'s awaiting review.';

  @override
  String get errClaimLimit => 'You have too many requests awaiting review.';

  @override
  String get errClaimNotFound => 'Request not found.';

  @override
  String get errClaimDecided => 'This request has already been processed.';

  @override
  String get errManagerNotFound => 'This user doesn\'t manage the place.';

  @override
  String get errReviewOwnPlace => 'You can\'t review a place you manage.';

  @override
  String get errReplyForbidden =>
      'Only a verified owner of the place can reply.';

  @override
  String get errReplyNotFound => 'This review has no reply.';

  @override
  String get errInvalidPackage => 'Invalid promotion package.';

  @override
  String get errPromotionDates =>
      'The start date must be between today and 60 days from now.';

  @override
  String get errPromotionOverlap =>
      'These dates overlap another campaign of this place.';

  @override
  String get errPromotionNotFound => 'Campaign not found.';

  @override
  String get errPromotionNotCancellable =>
      'The campaign has ended or was already processed.';

  @override
  String get errPromotionDecided => 'The campaign was already processed.';

  @override
  String get errPromotionExpired => 'The campaign\'s end date has passed.';

  @override
  String get errPromotionNotPayable =>
      'Only an approved campaign that hasn\'t ended can be paid.';

  @override
  String get errPromotionPaid => 'This campaign has already been paid.';

  @override
  String get errPaymentUnavailable =>
      'Online payment is temporarily unavailable.';

  @override
  String get errPaymentProvider =>
      'Can\'t reach the payment gateway. Please try again later.';

  @override
  String get errDuplicateImage => 'Duplicate image.';

  @override
  String get timeJustNow => 'just now';

  @override
  String timeMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes ago',
      one: '$minutes minute ago',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours ago',
      one: '$hours hour ago',
    );
    return '$_temp0';
  }

  @override
  String timeDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days ago',
      one: '$days day ago',
    );
    return '$_temp0';
  }

  @override
  String get valEmailRequired => 'Please enter your email';

  @override
  String get valEmailInvalid => 'Invalid email';

  @override
  String get valPasswordRequired => 'Please enter your password';

  @override
  String get valPasswordRule =>
      'At least 8 characters, with letters and numbers';

  @override
  String get valThisField => 'This field';

  @override
  String valRequired(Object label) {
    return '$label can\'t be empty';
  }

  @override
  String get valNameMin => 'Name must be at least 2 characters';

  @override
  String get valNameMax => 'Name can be at most 60 characters';

  @override
  String get valCodeSixDigits => 'The code has 6 digits';

  @override
  String avatarOf(Object name) {
    return 'Profile photo of $name';
  }

  @override
  String get loading => 'Loading';

  @override
  String get loadMoreFailed => 'Couldn\'t load more. Retry';

  @override
  String ratingOutOfFive(Object rating) {
    return '$rating out of 5 stars';
  }

  @override
  String get rating1 => 'Terrible';

  @override
  String get rating2 => 'Poor';

  @override
  String get rating3 => 'Okay';

  @override
  String get rating4 => 'Good';

  @override
  String get rating5 => 'Excellent';

  @override
  String get tapToRate => 'Tap to rate';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get retry => 'Try again';

  @override
  String errorPrefix(Object message) {
    return 'Error: $message';
  }

  @override
  String get signIn => 'Sign in';

  @override
  String get welcomeBack => 'Welcome back to LocalGo';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get forgotPasswordQ => 'Forgot password?';

  @override
  String get noAccountRegister => 'No account yet? Sign up';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get forgotPasswordHint =>
      'Enter your registered email and we\'ll send you a password reset code.';

  @override
  String get sendCode => 'Send code';

  @override
  String get passwordChanged => 'Password changed. Please sign in again.';

  @override
  String get resetPassword => 'Reset password';

  @override
  String resetCodeSent(Object email) {
    return 'If $email is registered, a 6-digit code has been sent to it.';
  }

  @override
  String get changePassword => 'Change password';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get newPassword => 'New password';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerSubtitle => 'Share experiences and discover local places';

  @override
  String get register => 'Sign up';

  @override
  String get displayName => 'Display name';

  @override
  String get haveAccountSignIn => 'Already have an account? Sign in';

  @override
  String get or => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get tagline => 'Wherever you go, a local shows you the way';

  @override
  String get emailVerified => 'Email verified';

  @override
  String get newCodeSent => 'A new code was sent to your email';

  @override
  String get yourEmail => 'your email';

  @override
  String get verifyEmail => 'Verify email';

  @override
  String enterCodeSentTo(Object email) {
    return 'Enter the 6-digit code sent to $email';
  }

  @override
  String get verify => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String get later => 'Later';

  @override
  String get bizNoPlaces => 'You don\'t manage any place yet';

  @override
  String get bizNoPlacesHint =>
      'Open your place\'s page and choose \"Are you the owner?\" to send a verification request.';

  @override
  String get bizMyPlaces => 'My places';

  @override
  String get bizVerificationRequests => 'Verification requests';

  @override
  String get business => 'Business';

  @override
  String photoOf(Object name) {
    return 'Photo of $name';
  }

  @override
  String get hidden => 'Hidden';

  @override
  String unrepliedReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unanswered reviews',
      one: '$count unanswered review',
    );
    return '$_temp0';
  }

  @override
  String get allReviewsAnswered => 'All reviews answered';

  @override
  String get placeGone => 'This place no longer exists';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · sent $date';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'LocalGo\'s feedback: $note';
  }

  @override
  String get withdrawRequest => 'Withdraw request';

  @override
  String get withdrawRequestQ => 'Withdraw the verification request?';

  @override
  String get no => 'No';

  @override
  String get replyToReviews => 'Reply to reviews';

  @override
  String get unanswered => 'Unanswered';

  @override
  String get all => 'All';

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get newReviewsToAnswerAppearHere =>
      'New reviews that need a reply will appear here.';

  @override
  String get guestReviewsAppearHere =>
      'Your guests\' reviews will appear here.';

  @override
  String get report => 'Report';

  @override
  String get deleteReply => 'Delete reply';

  @override
  String get editReply => 'Edit reply';

  @override
  String get reply => 'Reply';

  @override
  String get replyPosted => 'Reply posted';

  @override
  String get deleteReplyQ => 'Delete the reply?';

  @override
  String get guestReviewKept => 'The guest\'s review stays as it is.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get publicReply => 'Public reply';

  @override
  String get publicReplyHint =>
      'Everyone sees this reply under the review, labelled \"Reply from the owner\".';

  @override
  String get replyPlaceholder => 'Thank you for visiting…';

  @override
  String get postReply => 'Post reply';

  @override
  String get claimSent => 'Request sent. LocalGo will contact you to verify.';

  @override
  String get claimTitle => 'Confirm you own this place';

  @override
  String get claimExplainer =>
      'Once verified, you can update the place\'s info, reply to reviews and see its statistics. Businesses can\'t delete or hide reviews.';

  @override
  String get businessName => 'Business name';

  @override
  String get minTwoChars => 'At least 2 characters';

  @override
  String get yourRole => 'Your role';

  @override
  String get yourRoleHint => 'Owner, manager…';

  @override
  String get businessPhone => 'Business phone number';

  @override
  String get businessPhoneHint => 'LocalGo will call this number to verify';

  @override
  String get phone => 'Phone number';

  @override
  String get phoneInvalid => 'Invalid phone number';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get claimNoteHint => 'Business licence, best time to contact you…';

  @override
  String get sendVerificationRequest => 'Send verification request';

  @override
  String get editInfo => 'Edit information';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get hoursMustDiffer => 'Opening and closing times must differ';

  @override
  String get changesSaved => 'Changes saved';

  @override
  String get about => 'About';

  @override
  String get websiteScheme => 'Website must start with http:// or https://';

  @override
  String get priceLevel => 'Price level';

  @override
  String get unknown => 'Unknown';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get multiSlotWarning =>
      'Some days have several time slots. If you change the hours here, each day will keep only one slot.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String opensOn(Object day) {
    return 'Opening time on $day';
  }

  @override
  String closesOn(Object day) {
    return 'Closing time on $day';
  }

  @override
  String get closed => 'Closed';

  @override
  String get managePlace => 'Manage place';

  @override
  String get days7 => '7 days';

  @override
  String get days30 => '30 days';

  @override
  String get days90 => '90 days';

  @override
  String get views => 'Views';

  @override
  String get newSaves => 'New saves';

  @override
  String get newReviews => 'New reviews';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews reviews',
      one: '$reviews review',
    );
    String _temp1 = intl.Intl.pluralLogic(
      saves,
      locale: localeName,
      other: '$saves saves',
      one: '$saves save',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get viewsPerDay => 'Views per day';

  @override
  String get ratingDistribution => 'Rating breakdown';

  @override
  String get analyticsPrivacy =>
      'Anonymous aggregate figures — no personal user data.';

  @override
  String get noViewsInPeriod => 'No views in this period.';

  @override
  String viewsChartLabel(Object peak) {
    return 'Views chart, peak $peak views in a day';
  }

  @override
  String peakPerDay(Object peak) {
    return 'Peak: $peak views/day';
  }

  @override
  String get allAnswered => 'All answered';

  @override
  String unrepliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unanswered reviews',
      one: '$count unanswered review',
    );
    return '$_temp0';
  }

  @override
  String get editInfoSubtitle => 'About, contact, opening hours';

  @override
  String get promotion => 'Promotion';

  @override
  String get promotionSubtitle => 'Show up in the \"Sponsored\" section';

  @override
  String get viewPublicPage => 'View public page';

  @override
  String get paymentPageFailed => 'Couldn\'t open the payment page.';

  @override
  String get paymentReceived =>
      'Payment received. The campaign runs on the scheduled dates.';

  @override
  String get paymentNotReceived => 'Payment not received yet.';

  @override
  String get noTransactionYet => 'No transaction yet.';

  @override
  String get paymentCancelledOrExpired =>
      'The transaction was cancelled or expired. You can pay again.';

  @override
  String get requestPromotion => 'Request promotion';

  @override
  String get noCampaigns => 'No campaigns yet';

  @override
  String get noCampaignsHint =>
      'Choose a package so your place appears in \"Featured picks\".';

  @override
  String get promotionRequested =>
      'Request sent. You\'ll be notified when LocalGo reviews it.';

  @override
  String get promotionExplainer =>
      'Your place is shown in \"Featured picks\" on Explore, always labelled \"Sponsored\" and kept separate from reviews. Promotion doesn\'t affect ratings.';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo reviews the request first; once approved, you pay by QR bank transfer (PayOS) and the campaign runs on schedule.';

  @override
  String paidOn(Object date) {
    return 'Paid on $date';
  }

  @override
  String payAmount(Object amount) {
    return 'Pay $amount';
  }

  @override
  String get alreadyPaidCheck => 'Already paid? Check again';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'LocalGo\'s feedback: $note';
  }

  @override
  String get stopCampaign => 'Stop campaign';

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get stopCampaignQ => 'Stop the campaign?';

  @override
  String get cancelPromotionQ => 'Cancel the promotion request?';

  @override
  String get noAutoRefund =>
      'Payments already made aren\'t refunded automatically.';

  @override
  String get agree => 'OK';

  @override
  String get choosePackage => 'Choose a promotion package';

  @override
  String packageDaysPrice(int days, Object price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0 · $price';
  }

  @override
  String packageDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0';
  }

  @override
  String get startDate => 'Start date';

  @override
  String get sendRequest => 'Send request';

  @override
  String get sponsoredContent => 'Sponsored content';

  @override
  String get sponsored => 'Sponsored';

  @override
  String get featuredPicks => 'Featured picks';

  @override
  String get noRatingsYet => 'No ratings yet';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusRunning => 'Running';

  @override
  String get statusAwaitingPayment => 'Awaiting payment';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get shareExperience => 'Share an experience';

  @override
  String get createSignInPrompt =>
      'Sign in to write reviews and post photos of places you\'ve been.';

  @override
  String get createIntro =>
      'Honest reviews help the community choose the right places.';

  @override
  String get createVerifyPrompt =>
      'Verify your email to start writing reviews.';

  @override
  String get writeReview => 'Write a review';

  @override
  String get places => 'Places';

  @override
  String get feed => 'Feed';

  @override
  String get following => 'Following';

  @override
  String get placesEmptyHint =>
      'Places will appear here as the community adds them.';

  @override
  String get searchPlaces => 'Search places';

  @override
  String get searchHint => 'Search cafés, places, areas…';

  @override
  String get recentlyUpdated => 'Recently updated';

  @override
  String get noReviewsAtAll => 'No reviews yet';

  @override
  String get feedEmpty => 'Your feed is empty';

  @override
  String get communityReviewsAppearHere =>
      'Reviews from the community will appear here.';

  @override
  String get followReviewersHint =>
      'Follow reviewers to see their new reviews here.';

  @override
  String get yourFeed => 'Your feed';

  @override
  String get yourFeedSignIn =>
      'Sign in and follow reviewers to see their latest experiences.';

  @override
  String get locationNotGranted =>
      'No location permission. You can still search by city or move the map.';

  @override
  String get locationDeniedForever =>
      'Location access is turned off for LocalGo.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get turnOnGps =>
      'Please turn on location services (GPS) on your device.';

  @override
  String get locationFailed => 'Couldn\'t get your location. Please try again.';

  @override
  String get searchCityHint => 'Search a city, area…';

  @override
  String get filters => 'Filters';

  @override
  String get myLocation => 'My location';

  @override
  String get list => 'List';

  @override
  String get noPlacesInArea => 'No places in this area';

  @override
  String nearYouWithin(Object km) {
    return 'Near you · within $km km';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return 'Near the map centre · within $km km';
  }

  @override
  String get noPlacesNearby => 'No places nearby';

  @override
  String get noPlacesNearbyHint =>
      'Try a larger radius in Filters or choose another city.';

  @override
  String get noPlacesHereYet => 'No places in this area yet';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$_temp0';
  }

  @override
  String get nearbyRadius => '\"Nearby\" list radius';

  @override
  String get experienceAllRequired => 'Experiences (must match all)';

  @override
  String get reset => 'Reset';

  @override
  String get apply => 'Apply';

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get noNotifications => 'No notifications yet';

  @override
  String get noNotificationsHint =>
      'Likes, comments, new followers and updates from LocalGo will appear here.';

  @override
  String get unread => 'Unread';

  @override
  String get enablePushTitle => 'Turn on push notifications';

  @override
  String get enablePushBody =>
      'Know right away when someone likes, comments on or follows you, even when the app is closed.';

  @override
  String get enablePushDenied =>
      'You can turn on notifications in your device settings.';

  @override
  String get enablePush => 'Turn on notifications';

  @override
  String notificationsUnread(Object count) {
    return 'Notifications ($count unread)';
  }

  @override
  String get onboard1Title => 'Discover local places';

  @override
  String get onboard1Body => 'Find restaurants, cafés, sights and hidden gems.';

  @override
  String get onboard2Title => 'Real experiences';

  @override
  String get onboard2Body =>
      'Read and share reviews from people who\'ve actually been there.';

  @override
  String get onboard3Title => 'Save and plan';

  @override
  String get onboard3Body => 'Save your favourite places and plan your trips.';

  @override
  String get skip => 'Skip';

  @override
  String get startExploring => 'Start exploring';

  @override
  String get next => 'Continue';

  @override
  String get unsave => 'Remove from saved';

  @override
  String get savePlace => 'Save place';

  @override
  String get unsaved => 'Removed from saved';

  @override
  String get placeSaved => 'Place saved';

  @override
  String get collections => 'Collections';

  @override
  String get addToTrip => 'Add to trip';

  @override
  String get linkOpenFailed => 'Couldn\'t open the link';

  @override
  String get verifiedBusiness => 'Verified business';

  @override
  String get areYouOwner => 'Are you the owner of this place?';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return 'Photo $index/$total of $name';
  }

  @override
  String get placePendingNotice =>
      'This place is awaiting moderation — only you can see it.';

  @override
  String get placeRejectedNotice => 'This place was rejected.';

  @override
  String get placeHiddenNotice => 'This place is hidden.';

  @override
  String get sunday => 'Sunday';

  @override
  String seeAllCount(Object count) {
    return 'See all ($count)';
  }

  @override
  String get noReviewsBeFirst =>
      'No reviews yet. Be the first to share your experience!';

  @override
  String distanceFromYou(Object distance) {
    return '$distance from you';
  }

  @override
  String get directions => 'Directions';

  @override
  String get mapsOpenFailed => 'Couldn\'t open the maps app';

  @override
  String get whereTo => 'Where do you want to go?';

  @override
  String get searchTips =>
      'Type a place or area name — accents are optional, e.g. \"ca phe da nang\".';

  @override
  String get noMatchingPlaces => 'No matching places';

  @override
  String get noMatchingPlacesHint =>
      'Try other keywords or remove some filters.';

  @override
  String photoOfPlace(Object name) {
    return 'Photo of $name';
  }

  @override
  String get noPlacesYet => 'No places yet';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String deleteAccountWarning(Object email) {
    return 'The account $email will be permanently deleted and can\'t be recovered.';
  }

  @override
  String get deleteAccountWhat =>
      'Will be deleted: profile, profile photo, reviews and review photos, comments, likes, followers, saved items, collections, trips and place management rights.';

  @override
  String get deleteAccountPlacesKept =>
      'Places you contributed stay available to the community, but no longer show your name.';

  @override
  String get enterPasswordToConfirm => 'Enter your password to confirm';

  @override
  String typeEmailToConfirm(Object email) {
    return 'Type $email to confirm';
  }

  @override
  String get emailMismatch => 'Email doesn\'t match';

  @override
  String get deleteForever => 'Delete permanently';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get save => 'Save';

  @override
  String get changeAvatar => 'Change profile photo';

  @override
  String get city => 'City';

  @override
  String get max100Chars => 'At most 100 characters';

  @override
  String get account => 'Account';

  @override
  String get profileSignInPrompt =>
      'Sign in to manage your profile, reviews and itineraries.';

  @override
  String get emailNotVerified => 'Email not verified';

  @override
  String get verifyToContribute =>
      'Verify to post photos and contribute places.';

  @override
  String get publicProfile => 'Public profile';

  @override
  String get publicProfileSubtitle => 'Reviews, followers, contribution points';

  @override
  String get businessSubtitle => 'Places you manage, review replies, promotion';

  @override
  String get emailOnlyYou => 'Only you can see this email';

  @override
  String get signOut => 'Sign out';

  @override
  String get reportSpam => 'Spam / advertising';

  @override
  String get reportFake => 'Fake / dishonest review';

  @override
  String get reportOffensive => 'Offensive or harassing';

  @override
  String get reportInappropriate => 'Inappropriate content';

  @override
  String get reportOther => 'Other reason';

  @override
  String get findVisitedPlace => 'Find a place you\'ve been…';

  @override
  String get placeNotFound => 'Place not found';

  @override
  String get beFirstToShare => 'Be the first to share an experience.';

  @override
  String get reportThanks => 'Thank you. We\'ll look into it.';

  @override
  String get reportContent => 'Report content';

  @override
  String get reportDetails => 'More details (optional)';

  @override
  String get sendReport => 'Send report';

  @override
  String get options => 'Options';

  @override
  String get editReview => 'Edit review';

  @override
  String get deleteReview => 'Delete review';

  @override
  String get deleteReviewQ => 'Delete the review?';

  @override
  String get deleteReviewBody =>
      'The review will be removed from the place and your profile.';

  @override
  String get reviewDeleted => 'Review deleted';

  @override
  String get noCommentsBeFirst => 'No comments yet. Be the first!';

  @override
  String get edited => 'edited';

  @override
  String visitedOn(Object date) {
    return 'Visited $date';
  }

  @override
  String get reviewHiddenNotice =>
      'This review was hidden by a moderator — only you can see it.';

  @override
  String reviewPhotoN(Object index) {
    return 'Review photo $index';
  }

  @override
  String commentsCount(Object count) {
    return 'Comments ($count)';
  }

  @override
  String get unlike => 'Unlike';

  @override
  String get like => 'Like';

  @override
  String likesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count likes',
      one: '$count like',
    );
    return '$_temp0';
  }

  @override
  String get yourReviewTag => '(your review)';

  @override
  String get unsaveReview => 'Remove saved review';

  @override
  String get saveReview => 'Save review';

  @override
  String get commentOptions => 'Comment options';

  @override
  String get signInToComment => 'Sign in to comment';

  @override
  String get verifyToComment => 'Verify your email to comment';

  @override
  String get writeComment => 'Write a comment…';

  @override
  String get sendComment => 'Send comment';

  @override
  String get visitDate => 'Date of your visit';

  @override
  String get pleaseChoosePlace => 'Please choose a place';

  @override
  String get pleaseRate => 'Please rate from 1 to 5 stars';

  @override
  String contentMinChars(Object min) {
    return 'At least $min characters';
  }

  @override
  String get uploadingPhotos => 'Uploading photos, please wait';

  @override
  String get post => 'Post';

  @override
  String get choosePlace => 'Choose a place';

  @override
  String get yourRating => 'Your rating';

  @override
  String get titleOptional => 'Title (optional)';

  @override
  String get yourExperience => 'Your experience';

  @override
  String get experienceHint =>
      'Tell us about the atmosphere, food, prices, service… (at least 20 characters)';

  @override
  String get visitDateOptional => 'Visit date (optional)';

  @override
  String visitedOn2(Object date) {
    return 'Visited $date';
  }

  @override
  String get clearDate => 'Clear date';

  @override
  String photosCount(Object count, Object max) {
    return 'Photos ($count/$max)';
  }

  @override
  String get experienceSuits => 'This experience suits';

  @override
  String get postReview => 'Post review';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get retryUpload => 'Retry upload';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get tagGroupCompanion => 'Who with';

  @override
  String get tagGroupPurpose => 'Purpose';

  @override
  String get tagGroupVibe => 'Vibe';

  @override
  String get ownerReply => 'Reply from the owner';

  @override
  String get hiddenBadge => 'Hidden';

  @override
  String get reviewPhoto => 'Review photo';

  @override
  String get saveToCollection => 'Save to collection';

  @override
  String get newCollectionAction => 'Create a new collection';

  @override
  String get noCollectionsYet => 'You don\'t have any collections yet.';

  @override
  String placeCountPublic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$_temp0 · Public';
  }

  @override
  String placeCountPrivate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$_temp0 · Private';
  }

  @override
  String get noPlacesShort => 'No places yet';

  @override
  String get collectionEmptyHint =>
      'Open a place and choose \"Save to collection\".';

  @override
  String get removeFromCollection => 'Remove from collection';

  @override
  String get collectionOptions => 'Collection options';

  @override
  String get deleteCollectionQ => 'Delete the collection?';

  @override
  String get placesStayInApp => 'The places remain in the app.';

  @override
  String get edit => 'Edit';

  @override
  String get deleteCollection => 'Delete collection';

  @override
  String get editCollection => 'Edit collection';

  @override
  String get newCollection => 'New collection';

  @override
  String get collectionName => 'Collection name';

  @override
  String get nameRequired => 'Please enter a name';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get public => 'Public';

  @override
  String get publicHint => 'Others can see it on your profile';

  @override
  String get saveAndPlan => 'Save and plan';

  @override
  String get savedSignInPrompt =>
      'Sign in to save places, create collections and plan trips.';

  @override
  String get trips => 'Trips';

  @override
  String get noSavedPlaces => 'No saved places yet';

  @override
  String get savePlaceHint => 'Tap the 🔖 icon on a place page to save it.';

  @override
  String get noSavedReviews => 'No saved reviews yet';

  @override
  String get noCollections => 'No collections yet';

  @override
  String get collectionsHint =>
      'Group places by theme: \"Cafés to work from\", \"Hội An street food\"…';

  @override
  String get tripSuggestion => 'Itinerary suggestion';

  @override
  String get tripSuggestionSubtitle =>
      'Choose a city and number of days, LocalGo plans it';

  @override
  String get createTrip => 'Create trip';

  @override
  String get noTrips => 'No trips yet';

  @override
  String get noTripsHint =>
      'Create an itinerary, add places and arrange them day by day.';

  @override
  String get followers => 'Followers';

  @override
  String get noFollowers => 'No followers yet';

  @override
  String get notFollowingAnyone => 'Not following anyone yet';

  @override
  String get topReviewers => 'Top reviewers';

  @override
  String points(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points',
      one: '$points point',
    );
    return '$_temp0';
  }

  @override
  String get profile => 'Profile';

  @override
  String get reportUser => 'Report user';

  @override
  String get contributionPoints => 'Contribution points';

  @override
  String get follow => 'Follow';

  @override
  String dayNWithDate(Object day, Object date) {
    return 'Day $day ($date)';
  }

  @override
  String get unscheduled => 'Unscheduled';

  @override
  String get planWithLocalGo => 'Plan with LocalGo';

  @override
  String addedToTrip(Object trip) {
    return 'Added to \"$trip\"';
  }

  @override
  String chooseDayFor(Object trip) {
    return 'Choose a day · $trip';
  }

  @override
  String dayN(Object day) {
    return 'Day $day';
  }

  @override
  String get createNewTrip => 'Create a new trip';

  @override
  String get noTripsYet => 'You don\'t have any trips yet.';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$start – $end · $_temp0';
  }

  @override
  String get stopNoteHint => 'Note (arrival time, dishes to try…)';

  @override
  String get deleteTripQ => 'Delete the trip?';

  @override
  String get viewItinerary => 'Itinerary';

  @override
  String get viewOnMap => 'View on map';

  @override
  String get share => 'Share';

  @override
  String get tripOptions => 'Trip options';

  @override
  String get editDetails => 'Edit details';

  @override
  String get deleteTrip => 'Delete trip';

  @override
  String get private => 'Private';

  @override
  String get stopOptions => 'Stop options';

  @override
  String get moveToAnotherDay => 'Move to another day';

  @override
  String get note => 'Note';

  @override
  String get removeFromTrip => 'Remove from trip';

  @override
  String get add => 'Add';

  @override
  String get noUnscheduledPlaces => 'No places waiting to be scheduled.';

  @override
  String get noPlacesForDay => 'No places for this day yet.';

  @override
  String get noPlacesToShow => 'No places to show yet';

  @override
  String get chooseTripDates => 'Choose start and return dates';

  @override
  String tripMaxDays(Object max) {
    return 'A trip can last at most $max days';
  }

  @override
  String get pleaseChooseTripDates =>
      'Please choose the start and return dates';

  @override
  String get editTrip => 'Edit trip';

  @override
  String get newTrip => 'New trip';

  @override
  String get tripName => 'Trip name';

  @override
  String get tripNameRequired => 'Please name your trip';

  @override
  String get destinationOptional => 'Destination (optional)';

  @override
  String get chooseDatesRange => 'Choose start – return dates';

  @override
  String get shortenTripWarning =>
      'Shortening the trip: places on removed days will move to \"Unscheduled\".';

  @override
  String tripTitleCityDays(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$city in $_temp0';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$name ($_temp0)';
  }

  @override
  String get numberOfDays => 'Number of days';

  @override
  String get oneDayLess => 'One day less';

  @override
  String get oneDayMore => 'One day more';

  @override
  String get departureDate => 'Departure date';

  @override
  String get interestsMax5 => 'Interests (up to 5)';

  @override
  String get planningItinerary => 'Planning your itinerary…';

  @override
  String get morning => 'Morning';

  @override
  String get lunch => 'Lunch';

  @override
  String get afternoon => 'Afternoon';

  @override
  String get evening => 'Evening';

  @override
  String get notEnoughPlaces => 'Not enough places to suggest';

  @override
  String get notEnoughPlacesHint =>
      'This city has no suitable places yet. Try somewhere else.';

  @override
  String partialItinerary(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$city only has enough places for $_temp0. The remaining days are left empty for you to fill in.';
  }

  @override
  String get saveAsTrip => 'Save as a trip';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Device language';

  @override
  String get catAttraction => 'Attractions';

  @override
  String get catBar => 'Bars & pubs';

  @override
  String get catCafe => 'Cafés';

  @override
  String get catEntertainment => 'Entertainment';

  @override
  String get catHotel => 'Stays';

  @override
  String get catNature => 'Nature';

  @override
  String get catRestaurant => 'Restaurants';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catStreetFood => 'Street food';

  @override
  String get tagBeautifulSpace => 'Beautiful space';

  @override
  String get tagBudget => 'On a budget';

  @override
  String get tagCheap => 'Cheap';

  @override
  String get tagCheckIn => 'Photo spot';

  @override
  String get tagDate => 'Date';

  @override
  String get tagFood => 'Food & drink';

  @override
  String get tagGreatView => 'Great view';

  @override
  String get tagHiddenGem => 'Hidden gem';

  @override
  String get tagLocalCulture => 'Local culture';

  @override
  String get tagQuiet => 'Quiet';

  @override
  String get tagSolo => 'Solo travel';

  @override
  String get tagTasty => 'Tasty food';

  @override
  String get tagWithFamily => 'With family';

  @override
  String get tagWithFriends => 'With friends';

  @override
  String get tagWorkFriendly => 'Good for working';

  @override
  String packageName(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return 'Spotlight $_temp0';
  }
}
