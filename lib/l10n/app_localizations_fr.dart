// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navExplore => 'Explorer';

  @override
  String get navMap => 'Carte';

  @override
  String get navCreate => 'Créer';

  @override
  String get navSaved => 'Enregistrés';

  @override
  String get navProfile => 'Profil';

  @override
  String get adLabel => 'Publicité';

  @override
  String get mapYourLocation => 'Votre position';

  @override
  String get errTimeout => 'La connexion a expiré. Veuillez réessayer.';

  @override
  String get errNetwork =>
      'Impossible de joindre le serveur. Vérifiez votre connexion.';

  @override
  String get errGeneric => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get errInvalidResponse => 'Le serveur a renvoyé une réponse invalide.';

  @override
  String get errWrongPassword => 'Mot de passe incorrect.';

  @override
  String get errSignInFailed => 'La connexion a échoué. Veuillez réessayer.';

  @override
  String get errSocialDisabled => 'Ce mode de connexion n\'est pas activé.';

  @override
  String get errSocialUnavailable =>
      'Impossible de joindre Google / Apple. Réessayez plus tard.';

  @override
  String get errSocialEmailRequired =>
      'Le partage de votre e-mail est nécessaire pour créer un compte LocalGo.';

  @override
  String get errRetry => 'Veuillez réessayer.';

  @override
  String get errValidation =>
      'Certaines informations sont invalides. Veuillez vérifier.';

  @override
  String get errEmailTaken => 'Cet e-mail est déjà enregistré.';

  @override
  String get errInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get errAccountSuspended => 'Ce compte a été suspendu.';

  @override
  String get errInvalidCode => 'Le code est incorrect ou a expiré.';

  @override
  String get errTooManyAttempts =>
      'Trop de tentatives incorrectes. Demandez un nouveau code.';

  @override
  String get errResendWait =>
      'Veuillez patienter 1 minute avant de renvoyer le code.';

  @override
  String get errTooFast => 'Vous allez trop vite. Réessayez plus tard.';

  @override
  String get errEmailNotVerified => 'Veuillez d\'abord vérifier votre e-mail.';

  @override
  String get errImageType =>
      'Seules les images JPEG, PNG ou WebP sont acceptées.';

  @override
  String get errImageTooLarge => 'Image trop lourde (10 Mo max).';

  @override
  String get errPlaceNotFound => 'Lieu introuvable.';

  @override
  String get errSignInRequired => 'Veuillez vous connecter pour continuer.';

  @override
  String get errSessionExpired =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get errReviewExists =>
      'Vous avez déjà évalué ce lieu. Modifiez votre avis existant.';

  @override
  String get errReviewDailyLimit =>
      'Vous avez atteint la limite d\'avis du jour.';

  @override
  String get errReviewNotFound => 'Avis introuvable.';

  @override
  String get errReviewEditForbidden => 'Vous ne pouvez pas modifier cet avis.';

  @override
  String get errReviewDeleteForbidden =>
      'Vous ne pouvez pas supprimer cet avis.';

  @override
  String get errLikeOwnReview => 'Vous ne pouvez pas aimer votre propre avis.';

  @override
  String get errInvalidVisitDate => 'Date de visite invalide.';

  @override
  String get errInvalidTag => 'Tag invalide.';

  @override
  String get errTooManyTags => 'Choisissez au maximum 10 tags.';

  @override
  String get errInvalidImage => 'Image invalide.';

  @override
  String get errCommentNotFound => 'Commentaire introuvable.';

  @override
  String get errCommentDeleteForbidden =>
      'Vous ne pouvez pas supprimer ce commentaire.';

  @override
  String get errCollectionNotFound => 'Collection introuvable.';

  @override
  String get errCollectionForbidden =>
      'Vous ne pouvez pas modifier cette collection.';

  @override
  String get errCollectionLimit =>
      'Vous avez déjà atteint le maximum de 50 collections.';

  @override
  String get errCollectionFull => 'Cette collection contient déjà 500 lieux.';

  @override
  String get errTripNotFound => 'Voyage introuvable.';

  @override
  String get errTripForbidden => 'Vous ne pouvez pas modifier ce voyage.';

  @override
  String get errTripStopMissing => 'Ce lieu ne fait plus partie du voyage.';

  @override
  String get errTripDates =>
      'La date de retour doit être égale ou postérieure à la date de départ.';

  @override
  String get errTripTooLong => 'Un voyage dure au maximum 30 jours.';

  @override
  String get errTripFull => 'Ce voyage contient déjà 100 lieux.';

  @override
  String get errTripDayMissing => 'Ce voyage ne comporte pas ce jour.';

  @override
  String get errTripChanged =>
      'L\'itinéraire vient de changer. Rechargez et réessayez.';

  @override
  String get errFollowSelf => 'Vous ne pouvez pas vous suivre vous-même.';

  @override
  String get errUserNotFound => 'Utilisateur introuvable.';

  @override
  String get errAlreadyReported => 'Vous avez déjà signalé ce contenu.';

  @override
  String get errContentGone => 'Ce contenu n\'existe plus.';

  @override
  String get errPlaceEditForbidden => 'Vous ne pouvez pas modifier ce lieu.';

  @override
  String get errPlaceManaged => 'Ce lieu est déjà géré par un établissement.';

  @override
  String get errClaimPending =>
      'Vous avez déjà envoyé une demande pour ce lieu ; elle est en cours d\'examen.';

  @override
  String get errClaimLimit => 'Vous avez trop de demandes en attente.';

  @override
  String get errClaimNotFound => 'Demande introuvable.';

  @override
  String get errClaimDecided => 'Cette demande a déjà été traitée.';

  @override
  String get errManagerNotFound => 'Cet utilisateur ne gère pas ce lieu.';

  @override
  String get errReviewOwnPlace =>
      'Vous ne pouvez pas évaluer un lieu que vous gérez.';

  @override
  String get errReplyForbidden =>
      'Seul un propriétaire vérifié du lieu peut répondre.';

  @override
  String get errReplyNotFound => 'Cet avis n\'a pas de réponse.';

  @override
  String get errInvalidPackage => 'Formule de promotion invalide.';

  @override
  String get errPromotionDates =>
      'La date de début doit être comprise entre aujourd\'hui et dans 60 jours.';

  @override
  String get errPromotionOverlap =>
      'Ces dates chevauchent une autre campagne de ce lieu.';

  @override
  String get errPromotionNotFound => 'Campagne introuvable.';

  @override
  String get errPromotionNotCancellable =>
      'La campagne est terminée ou a déjà été traitée.';

  @override
  String get errPromotionDecided => 'La campagne a déjà été traitée.';

  @override
  String get errPromotionExpired =>
      'La date de fin de la campagne est dépassée.';

  @override
  String get errPromotionNotPayable =>
      'Seule une campagne approuvée et non terminée peut être payée.';

  @override
  String get errPromotionPaid => 'Cette campagne a déjà été payée.';

  @override
  String get errPaymentUnavailable =>
      'Le paiement en ligne est temporairement indisponible.';

  @override
  String get errPaymentProvider =>
      'Impossible de joindre la passerelle de paiement. Réessayez plus tard.';

  @override
  String get errDuplicateImage => 'Image en double.';

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'il y a $minutes minutes',
      one: 'il y a $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'il y a $hours heures',
      one: 'il y a $hours heure',
    );
    return '$_temp0';
  }

  @override
  String timeDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'il y a $days jours',
      one: 'il y a $days jour',
    );
    return '$_temp0';
  }

  @override
  String get valEmailRequired => 'Veuillez saisir votre e-mail';

  @override
  String get valEmailInvalid => 'E-mail invalide';

  @override
  String get valPasswordRequired => 'Veuillez saisir votre mot de passe';

  @override
  String get valPasswordRule =>
      'Au moins 8 caractères, avec lettres et chiffres';

  @override
  String get valThisField => 'Ce champ';

  @override
  String valRequired(Object label) {
    return '$label ne peut pas être vide';
  }

  @override
  String get valNameMin => 'Le nom doit comporter au moins 2 caractères';

  @override
  String get valNameMax => 'Le nom peut comporter au maximum 60 caractères';

  @override
  String get valCodeSixDigits => 'Le code comporte 6 chiffres';

  @override
  String avatarOf(Object name) {
    return 'Photo de profil de $name';
  }

  @override
  String get loading => 'Chargement';

  @override
  String get loadMoreFailed => 'Échec du chargement. Réessayer';

  @override
  String ratingOutOfFive(Object rating) {
    return '$rating sur 5 étoiles';
  }

  @override
  String get rating1 => 'Très mauvais';

  @override
  String get rating2 => 'Mauvais';

  @override
  String get rating3 => 'Correct';

  @override
  String get rating4 => 'Bien';

  @override
  String get rating5 => 'Excellent';

  @override
  String get tapToRate => 'Touchez pour noter';

  @override
  String get errorTitle => 'Une erreur s\'est produite';

  @override
  String get retry => 'Réessayer';

  @override
  String errorPrefix(Object message) {
    return 'Erreur : $message';
  }

  @override
  String get signIn => 'Se connecter';

  @override
  String get welcomeBack => 'Bon retour sur LocalGo';

  @override
  String get password => 'Mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get forgotPasswordQ => 'Mot de passe oublié ?';

  @override
  String get noAccountRegister => 'Pas encore de compte ? Inscrivez-vous';

  @override
  String get forgotPassword => 'Mot de passe oublié';

  @override
  String get forgotPasswordHint =>
      'Saisissez votre e-mail d\'inscription, nous vous enverrons un code de réinitialisation.';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get passwordChanged =>
      'Mot de passe modifié. Veuillez vous reconnecter.';

  @override
  String get resetPassword => 'Réinitialiser le mot de passe';

  @override
  String resetCodeSent(Object email) {
    return 'Si $email est enregistré, un code à 6 chiffres y a été envoyé.';
  }

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get verificationCode => 'Code de vérification';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get registerSubtitle =>
      'Partagez vos expériences et découvrez des lieux locaux';

  @override
  String get register => 'S\'inscrire';

  @override
  String get displayName => 'Nom affiché';

  @override
  String get haveAccountSignIn => 'Déjà un compte ? Connectez-vous';

  @override
  String get or => 'ou';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get tagline => 'Où que vous alliez, un local vous guide';

  @override
  String get emailVerified => 'E-mail vérifié';

  @override
  String get newCodeSent => 'Un nouveau code a été envoyé à votre e-mail';

  @override
  String get yourEmail => 'votre e-mail';

  @override
  String get verifyEmail => 'Vérifier l\'e-mail';

  @override
  String enterCodeSentTo(Object email) {
    return 'Saisissez le code à 6 chiffres envoyé à $email';
  }

  @override
  String get verify => 'Vérifier';

  @override
  String get resendCode => 'Renvoyer le code';

  @override
  String get later => 'Plus tard';

  @override
  String get bizNoPlaces => 'Vous ne gérez encore aucun lieu';

  @override
  String get bizNoPlacesHint =>
      'Ouvrez la page de votre lieu et choisissez « Vous êtes le propriétaire ? » pour envoyer une demande de vérification.';

  @override
  String get bizMyPlaces => 'Mes lieux';

  @override
  String get bizVerificationRequests => 'Demandes de vérification';

  @override
  String get business => 'Professionnels';

  @override
  String photoOf(Object name) {
    return 'Photo de $name';
  }

  @override
  String get hidden => 'Masqué';

  @override
  String unrepliedReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis sans réponse',
      one: '$count avis sans réponse',
    );
    return '$_temp0';
  }

  @override
  String get allReviewsAnswered => 'Tous les avis ont une réponse';

  @override
  String get placeGone => 'Ce lieu n\'existe plus';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · envoyée le $date';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'Retour de LocalGo : $note';
  }

  @override
  String get withdrawRequest => 'Retirer la demande';

  @override
  String get withdrawRequestQ => 'Retirer la demande de vérification ?';

  @override
  String get no => 'Non';

  @override
  String get replyToReviews => 'Répondre aux avis';

  @override
  String get unanswered => 'Sans réponse';

  @override
  String get all => 'Tous';

  @override
  String get noReviewsYet => 'Pas encore d\'avis';

  @override
  String get newReviewsToAnswerAppearHere =>
      'Les nouveaux avis à traiter apparaîtront ici.';

  @override
  String get guestReviewsAppearHere =>
      'Les avis de vos clients apparaîtront ici.';

  @override
  String get report => 'Signaler';

  @override
  String get deleteReply => 'Supprimer la réponse';

  @override
  String get editReply => 'Modifier la réponse';

  @override
  String get reply => 'Répondre';

  @override
  String get replyPosted => 'Réponse publiée';

  @override
  String get deleteReplyQ => 'Supprimer la réponse ?';

  @override
  String get guestReviewKept => 'L\'avis du client reste inchangé.';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get publicReply => 'Réponse publique';

  @override
  String get publicReplyHint =>
      'Tout le monde voit cette réponse sous l\'avis, avec la mention « Réponse du propriétaire ».';

  @override
  String get replyPlaceholder => 'Merci de votre visite…';

  @override
  String get postReply => 'Publier la réponse';

  @override
  String get claimSent =>
      'Demande envoyée. LocalGo vous contactera pour la vérification.';

  @override
  String get claimTitle => 'Confirmez que vous êtes propriétaire';

  @override
  String get claimExplainer =>
      'Une fois vérifié, vous pourrez mettre à jour les informations, répondre aux avis et consulter les statistiques. Les établissements ne peuvent ni supprimer ni masquer les avis.';

  @override
  String get businessName => 'Nom de l\'établissement';

  @override
  String get minTwoChars => 'Au moins 2 caractères';

  @override
  String get yourRole => 'Votre rôle';

  @override
  String get yourRoleHint => 'Propriétaire, gérant…';

  @override
  String get businessPhone => 'Téléphone de l\'établissement';

  @override
  String get businessPhoneHint => 'LocalGo appellera ce numéro pour vérifier';

  @override
  String get phone => 'Numéro de téléphone';

  @override
  String get phoneInvalid => 'Numéro de téléphone invalide';

  @override
  String get noteOptional => 'Note (facultatif)';

  @override
  String get claimNoteHint =>
      'Licence commerciale, meilleur moment pour vous joindre…';

  @override
  String get sendVerificationRequest => 'Envoyer la demande de vérification';

  @override
  String get editInfo => 'Modifier les informations';

  @override
  String get monday => 'Lundi';

  @override
  String get tuesday => 'Mardi';

  @override
  String get wednesday => 'Mercredi';

  @override
  String get thursday => 'Jeudi';

  @override
  String get friday => 'Vendredi';

  @override
  String get saturday => 'Samedi';

  @override
  String get hoursMustDiffer =>
      'Les heures d\'ouverture et de fermeture doivent être différentes';

  @override
  String get changesSaved => 'Modifications enregistrées';

  @override
  String get about => 'Présentation';

  @override
  String get websiteScheme =>
      'Le site web doit commencer par http:// ou https://';

  @override
  String get priceLevel => 'Niveau de prix';

  @override
  String get unknown => 'Inconnu';

  @override
  String get openingHours => 'Horaires d\'ouverture';

  @override
  String get multiSlotWarning =>
      'Certains jours ont plusieurs créneaux. Si vous modifiez les horaires ici, chaque jour n\'en gardera qu\'un.';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String opensOn(Object day) {
    return 'Heure d\'ouverture le $day';
  }

  @override
  String closesOn(Object day) {
    return 'Heure de fermeture le $day';
  }

  @override
  String get closed => 'Fermé';

  @override
  String get managePlace => 'Gérer le lieu';

  @override
  String get days7 => '7 jours';

  @override
  String get days30 => '30 jours';

  @override
  String get days90 => '90 jours';

  @override
  String get views => 'Vues';

  @override
  String get newSaves => 'Nouveaux enregistrements';

  @override
  String get newReviews => 'Nouveaux avis';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews avis',
      one: '$reviews avis',
    );
    String _temp1 = intl.Intl.pluralLogic(
      saves,
      locale: localeName,
      other: '$saves enregistrements',
      one: '$saves enregistrement',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get viewsPerDay => 'Vues par jour';

  @override
  String get ratingDistribution => 'Répartition des notes';

  @override
  String get analyticsPrivacy =>
      'Chiffres agrégés anonymes, sans données personnelles.';

  @override
  String get noViewsInPeriod => 'Aucune vue sur cette période.';

  @override
  String viewsChartLabel(Object peak) {
    return 'Graphique des vues, pic de $peak vues en un jour';
  }

  @override
  String peakPerDay(Object peak) {
    return 'Pic : $peak vues/jour';
  }

  @override
  String get allAnswered => 'Tout est traité';

  @override
  String unrepliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis sans réponse',
      one: '$count avis sans réponse',
    );
    return '$_temp0';
  }

  @override
  String get editInfoSubtitle => 'Présentation, contact, horaires';

  @override
  String get promotion => 'Promotion';

  @override
  String get promotionSubtitle => 'Apparaître dans la rubrique « Sponsorisé »';

  @override
  String get viewPublicPage => 'Voir la page publique';

  @override
  String get paymentPageFailed => 'Impossible d\'ouvrir la page de paiement.';

  @override
  String get paymentReceived =>
      'Paiement reçu. La campagne sera diffusée aux dates prévues.';

  @override
  String get paymentNotReceived => 'Paiement pas encore reçu.';

  @override
  String get noTransactionYet => 'Aucune transaction pour le moment.';

  @override
  String get paymentCancelledOrExpired =>
      'La transaction a été annulée ou a expiré. Vous pouvez payer à nouveau.';

  @override
  String get requestPromotion => 'Demander une promotion';

  @override
  String get noCampaigns => 'Aucune campagne pour le moment';

  @override
  String get noCampaignsHint =>
      'Choisissez une formule pour que votre lieu apparaisse dans « Coups de cœur ».';

  @override
  String get promotionRequested =>
      'Demande envoyée. Vous serez averti dès que LocalGo l\'aura examinée.';

  @override
  String get promotionExplainer =>
      'Votre lieu apparaît dans « Coups de cœur » sur Explorer, toujours avec la mention « Sponsorisé » et séparé des avis. La promotion n\'influence pas les notes.';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo examine d\'abord la demande ; une fois approuvée, vous payez par virement QR (PayOS) et la campagne est diffusée comme prévu.';

  @override
  String paidOn(Object date) {
    return 'Payé le $date';
  }

  @override
  String payAmount(Object amount) {
    return 'Payer $amount';
  }

  @override
  String get alreadyPaidCheck => 'Déjà payé ? Vérifier';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'Retour de LocalGo : $note';
  }

  @override
  String get stopCampaign => 'Arrêter la campagne';

  @override
  String get cancelRequest => 'Annuler la demande';

  @override
  String get stopCampaignQ => 'Arrêter la campagne ?';

  @override
  String get cancelPromotionQ => 'Annuler la demande de promotion ?';

  @override
  String get noAutoRefund =>
      'Les montants déjà payés ne sont pas remboursés automatiquement.';

  @override
  String get agree => 'D\'accord';

  @override
  String get choosePackage => 'Choisissez une formule';

  @override
  String packageDaysPrice(int days, Object price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$_temp0 · $price';
  }

  @override
  String packageDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$_temp0';
  }

  @override
  String get startDate => 'Date de début';

  @override
  String get sendRequest => 'Envoyer la demande';

  @override
  String get sponsoredContent => 'Contenu sponsorisé';

  @override
  String get sponsored => 'Sponsorisé';

  @override
  String get featuredPicks => 'Coups de cœur';

  @override
  String get noRatingsYet => 'Pas encore de note';

  @override
  String get statusPending => 'En attente';

  @override
  String get statusRunning => 'En cours';

  @override
  String get statusAwaitingPayment => 'En attente de paiement';

  @override
  String get statusApproved => 'Approuvée';

  @override
  String get statusRejected => 'Refusée';

  @override
  String get statusCancelled => 'Annulée';

  @override
  String get shareExperience => 'Partager une expérience';

  @override
  String get createSignInPrompt =>
      'Connectez-vous pour écrire des avis et publier des photos des lieux visités.';

  @override
  String get createIntro =>
      'Des avis authentiques aident la communauté à bien choisir.';

  @override
  String get createVerifyPrompt =>
      'Vérifiez votre e-mail pour commencer à écrire des avis.';

  @override
  String get writeReview => 'Écrire un avis';

  @override
  String get places => 'Lieux';

  @override
  String get feed => 'Fil';

  @override
  String get following => 'Abonnements';

  @override
  String get placesEmptyHint =>
      'Les lieux apparaîtront ici au fil des contributions de la communauté.';

  @override
  String get searchPlaces => 'Rechercher des lieux';

  @override
  String get searchHint => 'Cafés, lieux, quartiers…';

  @override
  String get recentlyUpdated => 'Récemment mis à jour';

  @override
  String get noReviewsAtAll => 'Aucun avis pour le moment';

  @override
  String get feedEmpty => 'Votre fil est vide';

  @override
  String get communityReviewsAppearHere =>
      'Les avis de la communauté apparaîtront ici.';

  @override
  String get followReviewersHint =>
      'Suivez des contributeurs pour voir leurs nouveaux avis ici.';

  @override
  String get yourFeed => 'Votre fil';

  @override
  String get yourFeedSignIn =>
      'Connectez-vous et suivez des contributeurs pour voir leurs dernières expériences.';

  @override
  String get locationNotGranted =>
      'Pas d\'accès à la position. Vous pouvez chercher par ville ou déplacer la carte.';

  @override
  String get locationDeniedForever =>
      'L\'accès à la position est désactivé pour LocalGo.';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get turnOnGps =>
      'Activez les services de localisation (GPS) de votre appareil.';

  @override
  String get locationFailed =>
      'Impossible d\'obtenir votre position. Veuillez réessayer.';

  @override
  String get searchCityHint => 'Ville, quartier…';

  @override
  String get filters => 'Filtres';

  @override
  String get myLocation => 'Ma position';

  @override
  String get list => 'Liste';

  @override
  String get noPlacesInArea => 'Aucun lieu dans cette zone';

  @override
  String nearYouWithin(Object km) {
    return 'Près de vous · dans un rayon de $km km';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return 'Près du centre de la carte · dans un rayon de $km km';
  }

  @override
  String get noPlacesNearby => 'Aucun lieu à proximité';

  @override
  String get noPlacesNearbyHint =>
      'Augmentez le rayon dans Filtres ou choisissez une autre ville.';

  @override
  String get noPlacesHereYet => 'Pas encore de lieu dans cette zone';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$_temp0';
  }

  @override
  String get nearbyRadius => 'Rayon de la liste « À proximité »';

  @override
  String get experienceAllRequired => 'Expériences (toutes requises)';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get apply => 'Appliquer';

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllRead => 'Tout marquer comme lu';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get noNotificationsHint =>
      'Les mentions J\'aime, commentaires, nouveaux abonnés et messages de LocalGo apparaîtront ici.';

  @override
  String get unread => 'Non lu';

  @override
  String get enablePushTitle => 'Activer les notifications push';

  @override
  String get enablePushBody =>
      'Soyez averti dès que quelqu\'un aime, commente ou vous suit, même application fermée.';

  @override
  String get enablePushDenied =>
      'Vous pouvez activer les notifications dans les réglages de l\'appareil.';

  @override
  String get enablePush => 'Activer les notifications';

  @override
  String notificationsUnread(Object count) {
    return 'Notifications ($count non lues)';
  }

  @override
  String get onboard1Title => 'Découvrez les lieux locaux';

  @override
  String get onboard1Body =>
      'Trouvez restaurants, cafés, sites à visiter et pépites méconnues.';

  @override
  String get onboard2Title => 'Des expériences vraies';

  @override
  String get onboard2Body =>
      'Lisez et partagez les avis de personnes qui y sont vraiment allées.';

  @override
  String get onboard3Title => 'Enregistrez et planifiez';

  @override
  String get onboard3Body =>
      'Enregistrez vos lieux préférés et organisez vos voyages.';

  @override
  String get skip => 'Passer';

  @override
  String get startExploring => 'Commencer à explorer';

  @override
  String get next => 'Continuer';

  @override
  String get unsave => 'Retirer des enregistrements';

  @override
  String get savePlace => 'Enregistrer le lieu';

  @override
  String get unsaved => 'Retiré des enregistrements';

  @override
  String get placeSaved => 'Lieu enregistré';

  @override
  String get collections => 'Collections';

  @override
  String get addToTrip => 'Ajouter au voyage';

  @override
  String get linkOpenFailed => 'Impossible d\'ouvrir le lien';

  @override
  String get verifiedBusiness => 'Établissement vérifié';

  @override
  String get areYouOwner => 'Vous êtes le propriétaire de ce lieu ?';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return 'Photo $index/$total de $name';
  }

  @override
  String get placePendingNotice =>
      'Ce lieu est en attente de modération ; vous seul pouvez le voir.';

  @override
  String get placeRejectedNotice => 'Ce lieu a été refusé.';

  @override
  String get placeHiddenNotice => 'Ce lieu est masqué.';

  @override
  String get sunday => 'Dimanche';

  @override
  String seeAllCount(Object count) {
    return 'Tout voir ($count)';
  }

  @override
  String get noReviewsBeFirst =>
      'Pas encore d\'avis. Soyez le premier à partager votre expérience !';

  @override
  String distanceFromYou(Object distance) {
    return 'À $distance de vous';
  }

  @override
  String get directions => 'Itinéraire';

  @override
  String get mapsOpenFailed => 'Impossible d\'ouvrir l\'application de cartes';

  @override
  String get whereTo => 'Où voulez-vous aller ?';

  @override
  String get searchTips =>
      'Saisissez un lieu ou un quartier, accents facultatifs, par ex. « ca phe da nang ».';

  @override
  String get noMatchingPlaces => 'Aucun lieu correspondant';

  @override
  String get noMatchingPlacesHint =>
      'Essayez d\'autres mots-clés ou retirez des filtres.';

  @override
  String photoOfPlace(Object name) {
    return 'Photo de $name';
  }

  @override
  String get noPlacesYet => 'Pas encore de lieu';

  @override
  String get accountDeleted => 'Compte supprimé';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String deleteAccountWarning(Object email) {
    return 'Le compte $email sera supprimé définitivement et ne pourra pas être récupéré.';
  }

  @override
  String get deleteAccountWhat =>
      'Seront supprimés : profil, photo de profil, avis et leurs photos, commentaires, J\'aime, abonnés, éléments enregistrés, collections, voyages et droits de gestion de lieux.';

  @override
  String get deleteAccountPlacesKept =>
      'Les lieux que vous avez ajoutés restent disponibles pour la communauté, sans votre nom.';

  @override
  String get enterPasswordToConfirm =>
      'Saisissez votre mot de passe pour confirmer';

  @override
  String typeEmailToConfirm(Object email) {
    return 'Saisissez $email pour confirmer';
  }

  @override
  String get emailMismatch => 'L\'e-mail ne correspond pas';

  @override
  String get deleteForever => 'Supprimer définitivement';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get save => 'Enregistrer';

  @override
  String get changeAvatar => 'Changer la photo de profil';

  @override
  String get city => 'Ville';

  @override
  String get max100Chars => '100 caractères maximum';

  @override
  String get account => 'Compte';

  @override
  String get profileSignInPrompt =>
      'Connectez-vous pour gérer votre profil, vos avis et vos itinéraires.';

  @override
  String get emailNotVerified => 'E-mail non vérifié';

  @override
  String get verifyToContribute =>
      'Vérifiez-le pour publier des photos et ajouter des lieux.';

  @override
  String get publicProfile => 'Profil public';

  @override
  String get publicProfileSubtitle => 'Avis, abonnés, points de contribution';

  @override
  String get businessSubtitle => 'Vos lieux, réponses aux avis, promotion';

  @override
  String get emailOnlyYou => 'Vous seul voyez cet e-mail';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get reportSpam => 'Spam / publicité';

  @override
  String get reportFake => 'Avis faux / malhonnête';

  @override
  String get reportOffensive => 'Injurieux ou harcelant';

  @override
  String get reportInappropriate => 'Contenu inapproprié';

  @override
  String get reportOther => 'Autre raison';

  @override
  String get findVisitedPlace => 'Trouvez un lieu visité…';

  @override
  String get placeNotFound => 'Lieu introuvable';

  @override
  String get beFirstToShare => 'Soyez le premier à partager une expérience.';

  @override
  String get reportThanks => 'Merci. Nous allons examiner ce signalement.';

  @override
  String get reportContent => 'Signaler le contenu';

  @override
  String get reportDetails => 'Précisions (facultatif)';

  @override
  String get sendReport => 'Envoyer le signalement';

  @override
  String get options => 'Options';

  @override
  String get editReview => 'Modifier l\'avis';

  @override
  String get deleteReview => 'Supprimer l\'avis';

  @override
  String get deleteReviewQ => 'Supprimer l\'avis ?';

  @override
  String get deleteReviewBody =>
      'L\'avis sera retiré du lieu et de votre profil.';

  @override
  String get reviewDeleted => 'Avis supprimé';

  @override
  String get noCommentsBeFirst =>
      'Pas encore de commentaire. Soyez le premier !';

  @override
  String get edited => 'modifié';

  @override
  String visitedOn(Object date) {
    return 'Visité le $date';
  }

  @override
  String get reviewHiddenNotice =>
      'Cet avis a été masqué par un modérateur ; vous seul pouvez le voir.';

  @override
  String reviewPhotoN(Object index) {
    return 'Photo $index de l\'avis';
  }

  @override
  String commentsCount(Object count) {
    return 'Commentaires ($count)';
  }

  @override
  String get unlike => 'Je n\'aime plus';

  @override
  String get like => 'J\'aime';

  @override
  String likesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count J\'aime',
      one: '$count J\'aime',
    );
    return '$_temp0';
  }

  @override
  String get yourReviewTag => '(votre avis)';

  @override
  String get unsaveReview => 'Retirer l\'avis enregistré';

  @override
  String get saveReview => 'Enregistrer l\'avis';

  @override
  String get commentOptions => 'Options du commentaire';

  @override
  String get signInToComment => 'Connectez-vous pour commenter';

  @override
  String get verifyToComment => 'Vérifiez votre e-mail pour commenter';

  @override
  String get writeComment => 'Écrire un commentaire…';

  @override
  String get sendComment => 'Envoyer le commentaire';

  @override
  String get visitDate => 'Date de votre visite';

  @override
  String get pleaseChoosePlace => 'Veuillez choisir un lieu';

  @override
  String get pleaseRate => 'Veuillez noter de 1 à 5 étoiles';

  @override
  String contentMinChars(Object min) {
    return 'Au moins $min caractères';
  }

  @override
  String get uploadingPhotos => 'Envoi des photos, veuillez patienter';

  @override
  String get post => 'Publier';

  @override
  String get choosePlace => 'Choisir un lieu';

  @override
  String get yourRating => 'Votre note';

  @override
  String get titleOptional => 'Titre (facultatif)';

  @override
  String get yourExperience => 'Votre expérience';

  @override
  String get experienceHint =>
      'Parlez de l\'ambiance, des plats, des prix, du service… (20 caractères minimum)';

  @override
  String get visitDateOptional => 'Date de visite (facultatif)';

  @override
  String visitedOn2(Object date) {
    return 'Visité le $date';
  }

  @override
  String get clearDate => 'Effacer la date';

  @override
  String photosCount(Object count, Object max) {
    return 'Photos ($count/$max)';
  }

  @override
  String get experienceSuits => 'Cette expérience convient pour';

  @override
  String get postReview => 'Publier l\'avis';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get retryUpload => 'Renvoyer la photo';

  @override
  String get removePhoto => 'Retirer la photo';

  @override
  String get tagGroupCompanion => 'Avec qui';

  @override
  String get tagGroupPurpose => 'Objectif';

  @override
  String get tagGroupVibe => 'Ambiance';

  @override
  String get ownerReply => 'Réponse du propriétaire';

  @override
  String get hiddenBadge => 'Masqué';

  @override
  String get reviewPhoto => 'Photo de l\'avis';

  @override
  String get saveToCollection => 'Enregistrer dans une collection';

  @override
  String get newCollectionAction => 'Créer une collection';

  @override
  String get noCollectionsYet => 'Vous n\'avez encore aucune collection.';

  @override
  String placeCountPublic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$_temp0 · Publique';
  }

  @override
  String placeCountPrivate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$_temp0 · Privée';
  }

  @override
  String get noPlacesShort => 'Aucun lieu';

  @override
  String get collectionEmptyHint =>
      'Ouvrez un lieu et choisissez « Enregistrer dans une collection ».';

  @override
  String get removeFromCollection => 'Retirer de la collection';

  @override
  String get collectionOptions => 'Options de la collection';

  @override
  String get deleteCollectionQ => 'Supprimer la collection ?';

  @override
  String get placesStayInApp => 'Les lieux restent dans l\'application.';

  @override
  String get edit => 'Modifier';

  @override
  String get deleteCollection => 'Supprimer la collection';

  @override
  String get editCollection => 'Modifier la collection';

  @override
  String get newCollection => 'Nouvelle collection';

  @override
  String get collectionName => 'Nom de la collection';

  @override
  String get nameRequired => 'Veuillez saisir un nom';

  @override
  String get descriptionOptional => 'Description (facultatif)';

  @override
  String get public => 'Public';

  @override
  String get publicHint => 'Visible par les autres sur votre profil';

  @override
  String get saveAndPlan => 'Enregistrez et planifiez';

  @override
  String get savedSignInPrompt =>
      'Connectez-vous pour enregistrer des lieux, créer des collections et planifier vos voyages.';

  @override
  String get trips => 'Voyages';

  @override
  String get noSavedPlaces => 'Aucun lieu enregistré';

  @override
  String get savePlaceHint =>
      'Touchez l\'icône 🔖 sur la page d\'un lieu pour l\'enregistrer.';

  @override
  String get noSavedReviews => 'Aucun avis enregistré';

  @override
  String get noCollections => 'Aucune collection';

  @override
  String get collectionsHint =>
      'Regroupez des lieux par thème : « Cafés pour travailler », « Street food à Hội An »…';

  @override
  String get tripSuggestion => 'Suggestion d\'itinéraire';

  @override
  String get tripSuggestionSubtitle =>
      'Choisissez une ville et un nombre de jours, LocalGo s\'occupe du reste';

  @override
  String get createTrip => 'Créer un voyage';

  @override
  String get noTrips => 'Aucun voyage';

  @override
  String get noTripsHint =>
      'Créez un itinéraire, ajoutez des lieux et organisez-les jour par jour.';

  @override
  String get followers => 'Abonnés';

  @override
  String get noFollowers => 'Aucun abonné';

  @override
  String get notFollowingAnyone => 'Aucun abonnement';

  @override
  String get topReviewers => 'Meilleurs contributeurs';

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
  String get profile => 'Profil';

  @override
  String get reportUser => 'Signaler l\'utilisateur';

  @override
  String get contributionPoints => 'Points de contribution';

  @override
  String get follow => 'Suivre';

  @override
  String dayNWithDate(Object day, Object date) {
    return 'Jour $day ($date)';
  }

  @override
  String get unscheduled => 'Non planifié';

  @override
  String get planWithLocalGo => 'Planifier avec LocalGo';

  @override
  String addedToTrip(Object trip) {
    return 'Ajouté à « $trip »';
  }

  @override
  String chooseDayFor(Object trip) {
    return 'Choisissez un jour · $trip';
  }

  @override
  String dayN(Object day) {
    return 'Jour $day';
  }

  @override
  String get createNewTrip => 'Créer un nouveau voyage';

  @override
  String get noTripsYet => 'Vous n\'avez encore aucun voyage.';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$start – $end · $_temp0';
  }

  @override
  String get stopNoteHint => 'Note (heure d\'arrivée, plats à goûter…)';

  @override
  String get deleteTripQ => 'Supprimer le voyage ?';

  @override
  String get viewItinerary => 'Itinéraire';

  @override
  String get viewOnMap => 'Voir sur la carte';

  @override
  String get share => 'Partager';

  @override
  String get tripOptions => 'Options du voyage';

  @override
  String get editDetails => 'Modifier les informations';

  @override
  String get deleteTrip => 'Supprimer le voyage';

  @override
  String get private => 'Privé';

  @override
  String get stopOptions => 'Options de l\'étape';

  @override
  String get moveToAnotherDay => 'Déplacer vers un autre jour';

  @override
  String get note => 'Note';

  @override
  String get removeFromTrip => 'Retirer du voyage';

  @override
  String get add => 'Ajouter';

  @override
  String get noUnscheduledPlaces => 'Aucun lieu en attente de planification.';

  @override
  String get noPlacesForDay => 'Aucun lieu pour ce jour.';

  @override
  String get noPlacesToShow => 'Aucun lieu à afficher';

  @override
  String get chooseTripDates => 'Choisissez les dates de départ et de retour';

  @override
  String tripMaxDays(Object max) {
    return 'Un voyage dure au maximum $max jours';
  }

  @override
  String get pleaseChooseTripDates =>
      'Veuillez choisir les dates de départ et de retour';

  @override
  String get editTrip => 'Modifier le voyage';

  @override
  String get newTrip => 'Nouveau voyage';

  @override
  String get tripName => 'Nom du voyage';

  @override
  String get tripNameRequired => 'Veuillez nommer votre voyage';

  @override
  String get destinationOptional => 'Destination (facultatif)';

  @override
  String get chooseDatesRange => 'Choisir les dates aller – retour';

  @override
  String get shortenTripWarning =>
      'Raccourcir le voyage : les lieux des jours supprimés passeront dans « Non planifié ».';

  @override
  String tripTitleCityDays(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$city en $_temp0';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$name ($_temp0)';
  }

  @override
  String get numberOfDays => 'Nombre de jours';

  @override
  String get oneDayLess => 'Un jour de moins';

  @override
  String get oneDayMore => 'Un jour de plus';

  @override
  String get departureDate => 'Date de départ';

  @override
  String get interestsMax5 => 'Centres d\'intérêt (5 max)';

  @override
  String get planningItinerary => 'Préparation de l\'itinéraire…';

  @override
  String get morning => 'Matin';

  @override
  String get lunch => 'Déjeuner';

  @override
  String get afternoon => 'Après-midi';

  @override
  String get evening => 'Soir';

  @override
  String get notEnoughPlaces => 'Pas assez de lieux pour une suggestion';

  @override
  String get notEnoughPlacesHint =>
      'Cette ville n\'a pas encore de lieux adaptés. Essayez ailleurs.';

  @override
  String partialItinerary(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return '$city n\'a assez de lieux que pour $_temp0. Les autres jours restent libres pour que vous les complétiez.';
  }

  @override
  String get saveAsTrip => 'Enregistrer comme voyage';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Langue de l’appareil';

  @override
  String get catAttraction => 'Sites à visiter';

  @override
  String get catBar => 'Bars et pubs';

  @override
  String get catCafe => 'Cafés';

  @override
  String get catEntertainment => 'Loisirs';

  @override
  String get catHotel => 'Hébergement';

  @override
  String get catNature => 'Nature';

  @override
  String get catRestaurant => 'Restaurants';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catStreetFood => 'Street food';

  @override
  String get tagBeautifulSpace => 'Joli cadre';

  @override
  String get tagBudget => 'Petit budget';

  @override
  String get tagCheap => 'Pas cher';

  @override
  String get tagCheckIn => 'Spot photo';

  @override
  String get tagDate => 'Rendez-vous';

  @override
  String get tagFood => 'Gastronomie';

  @override
  String get tagGreatView => 'Belle vue';

  @override
  String get tagHiddenGem => 'Pépite cachée';

  @override
  String get tagLocalCulture => 'Culture locale';

  @override
  String get tagQuiet => 'Calme';

  @override
  String get tagSolo => 'En solo';

  @override
  String get tagTasty => 'Bonne cuisine';

  @override
  String get tagWithFamily => 'En famille';

  @override
  String get tagWithFriends => 'Entre amis';

  @override
  String get tagWorkFriendly => 'Idéal pour travailler';

  @override
  String packageName(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Mise en avant $_temp0';
  }
}
