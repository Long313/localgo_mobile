// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navExplore => 'Explorar';

  @override
  String get navMap => 'Mapa';

  @override
  String get navCreate => 'Crear';

  @override
  String get navSaved => 'Guardados';

  @override
  String get navProfile => 'Perfil';

  @override
  String get adLabel => 'Anuncio';

  @override
  String get mapYourLocation => 'Tu ubicación';

  @override
  String get errTimeout => 'La conexión ha caducado. Inténtalo de nuevo.';

  @override
  String get errNetwork =>
      'No se puede conectar con el servidor. Revisa tu conexión.';

  @override
  String get errGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get errInvalidResponse => 'El servidor envió una respuesta no válida.';

  @override
  String get errWrongPassword => 'Contraseña incorrecta.';

  @override
  String get errSignInFailed =>
      'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get errSocialDisabled =>
      'Este método de inicio de sesión no está activado.';

  @override
  String get errSocialUnavailable =>
      'No se puede conectar con Google / Apple. Inténtalo más tarde.';

  @override
  String get errSocialEmailRequired =>
      'Debes compartir tu correo para crear una cuenta de LocalGo.';

  @override
  String get errRetry => 'Inténtalo de nuevo.';

  @override
  String get errValidation => 'Hay datos no válidos. Revísalos.';

  @override
  String get errEmailTaken => 'Este correo ya está registrado.';

  @override
  String get errInvalidCredentials => 'Correo o contraseña incorrectos.';

  @override
  String get errAccountSuspended => 'Esta cuenta ha sido suspendida.';

  @override
  String get errInvalidCode => 'El código es incorrecto o ha caducado.';

  @override
  String get errTooManyAttempts =>
      'Demasiados intentos fallidos. Solicita un código nuevo.';

  @override
  String get errResendWait => 'Espera 1 minuto antes de reenviar el código.';

  @override
  String get errTooFast => 'Vas demasiado rápido. Inténtalo más tarde.';

  @override
  String get errEmailNotVerified => 'Primero verifica tu correo.';

  @override
  String get errImageType => 'Solo se admiten imágenes JPEG, PNG o WebP.';

  @override
  String get errImageTooLarge => 'Imagen demasiado grande (máx. 10 MB).';

  @override
  String get errPlaceNotFound => 'Lugar no encontrado.';

  @override
  String get errSignInRequired => 'Inicia sesión para continuar.';

  @override
  String get errSessionExpired =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get errReviewExists =>
      'Ya reseñaste este lugar. Edita tu reseña anterior.';

  @override
  String get errReviewDailyLimit =>
      'Has alcanzado el límite de reseñas de hoy.';

  @override
  String get errReviewNotFound => 'Reseña no encontrada.';

  @override
  String get errReviewEditForbidden => 'No puedes editar esta reseña.';

  @override
  String get errReviewDeleteForbidden => 'No puedes eliminar esta reseña.';

  @override
  String get errLikeOwnReview => 'No puedes dar me gusta a tu propia reseña.';

  @override
  String get errInvalidVisitDate => 'Fecha de visita no válida.';

  @override
  String get errInvalidTag => 'Etiqueta no válida.';

  @override
  String get errTooManyTags => 'Elige hasta 10 etiquetas.';

  @override
  String get errInvalidImage => 'Imagen no válida.';

  @override
  String get errCommentNotFound => 'Comentario no encontrado.';

  @override
  String get errCommentDeleteForbidden => 'No puedes eliminar este comentario.';

  @override
  String get errCollectionNotFound => 'Colección no encontrada.';

  @override
  String get errCollectionForbidden => 'No puedes editar esta colección.';

  @override
  String get errCollectionLimit => 'Ya tienes el máximo de 50 colecciones.';

  @override
  String get errCollectionFull => 'Esta colección ya tiene 500 lugares.';

  @override
  String get errTripNotFound => 'Viaje no encontrado.';

  @override
  String get errTripForbidden => 'No puedes editar este viaje.';

  @override
  String get errTripStopMissing => 'Este lugar ya no está en el viaje.';

  @override
  String get errTripDates =>
      'La fecha de regreso debe ser igual o posterior a la de salida.';

  @override
  String get errTripTooLong => 'Un viaje puede durar como máximo 30 días.';

  @override
  String get errTripFull => 'Este viaje ya tiene 100 lugares.';

  @override
  String get errTripDayMissing => 'Este viaje no tiene ese día.';

  @override
  String get errTripChanged =>
      'El itinerario acaba de cambiar. Recarga e inténtalo de nuevo.';

  @override
  String get errFollowSelf => 'No puedes seguirte a ti mismo.';

  @override
  String get errUserNotFound => 'Usuario no encontrado.';

  @override
  String get errAlreadyReported => 'Ya denunciaste este contenido.';

  @override
  String get errContentGone => 'Este contenido ya no existe.';

  @override
  String get errPlaceEditForbidden => 'No puedes editar este lugar.';

  @override
  String get errPlaceManaged => 'Este lugar ya lo gestiona un negocio.';

  @override
  String get errClaimPending =>
      'Ya enviaste una solicitud para este lugar; está pendiente de revisión.';

  @override
  String get errClaimLimit => 'Tienes demasiadas solicitudes pendientes.';

  @override
  String get errClaimNotFound => 'Solicitud no encontrada.';

  @override
  String get errClaimDecided => 'Esta solicitud ya fue procesada.';

  @override
  String get errManagerNotFound => 'Este usuario no gestiona el lugar.';

  @override
  String get errReviewOwnPlace => 'No puedes reseñar un lugar que gestionas.';

  @override
  String get errReplyForbidden =>
      'Solo un propietario verificado puede responder.';

  @override
  String get errReplyNotFound => 'Esta reseña no tiene respuesta.';

  @override
  String get errInvalidPackage => 'Paquete de promoción no válido.';

  @override
  String get errPromotionDates =>
      'La fecha de inicio debe estar entre hoy y dentro de 60 días.';

  @override
  String get errPromotionOverlap =>
      'Estas fechas coinciden con otra campaña del lugar.';

  @override
  String get errPromotionNotFound => 'Campaña no encontrada.';

  @override
  String get errPromotionNotCancellable =>
      'La campaña terminó o ya fue procesada.';

  @override
  String get errPromotionDecided => 'La campaña ya fue procesada.';

  @override
  String get errPromotionExpired => 'La fecha de fin de la campaña ya pasó.';

  @override
  String get errPromotionNotPayable =>
      'Solo se puede pagar una campaña aprobada que no haya terminado.';

  @override
  String get errPromotionPaid => 'Esta campaña ya está pagada.';

  @override
  String get errPaymentUnavailable =>
      'El pago en línea no está disponible temporalmente.';

  @override
  String get errPaymentProvider =>
      'No se puede conectar con la pasarela de pago. Inténtalo más tarde.';

  @override
  String get errDuplicateImage => 'Imagen duplicada.';

  @override
  String get timeJustNow => 'justo ahora';

  @override
  String timeMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'hace $minutes minutos',
      one: 'hace $minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'hace $hours horas',
      one: 'hace $hours hora',
    );
    return '$_temp0';
  }

  @override
  String timeDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'hace $days días',
      one: 'hace $days día',
    );
    return '$_temp0';
  }

  @override
  String get valEmailRequired => 'Introduce tu correo';

  @override
  String get valEmailInvalid => 'Correo no válido';

  @override
  String get valPasswordRequired => 'Introduce tu contraseña';

  @override
  String get valPasswordRule => 'Al menos 8 caracteres, con letras y números';

  @override
  String get valThisField => 'Este campo';

  @override
  String valRequired(Object label) {
    return '$label no puede estar vacío';
  }

  @override
  String get valNameMin => 'El nombre debe tener al menos 2 caracteres';

  @override
  String get valNameMax => 'El nombre puede tener como máximo 60 caracteres';

  @override
  String get valCodeSixDigits => 'El código tiene 6 dígitos';

  @override
  String avatarOf(Object name) {
    return 'Foto de perfil de $name';
  }

  @override
  String get loading => 'Cargando';

  @override
  String get loadMoreFailed => 'No se pudo cargar más. Reintentar';

  @override
  String ratingOutOfFive(Object rating) {
    return '$rating de 5 estrellas';
  }

  @override
  String get rating1 => 'Pésimo';

  @override
  String get rating2 => 'Malo';

  @override
  String get rating3 => 'Normal';

  @override
  String get rating4 => 'Bueno';

  @override
  String get rating5 => 'Excelente';

  @override
  String get tapToRate => 'Toca para valorar';

  @override
  String get errorTitle => 'Algo salió mal';

  @override
  String get retry => 'Reintentar';

  @override
  String errorPrefix(Object message) {
    return 'Error: $message';
  }

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get welcomeBack => 'Bienvenido de nuevo a LocalGo';

  @override
  String get password => 'Contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get forgotPasswordQ => '¿Olvidaste tu contraseña?';

  @override
  String get noAccountRegister => '¿No tienes cuenta? Regístrate';

  @override
  String get forgotPassword => 'Contraseña olvidada';

  @override
  String get forgotPasswordHint =>
      'Introduce tu correo registrado y te enviaremos un código para restablecer la contraseña.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get passwordChanged => 'Contraseña cambiada. Vuelve a iniciar sesión.';

  @override
  String get resetPassword => 'Restablecer contraseña';

  @override
  String resetCodeSent(Object email) {
    return 'Si $email está registrado, se ha enviado un código de 6 dígitos.';
  }

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get verificationCode => 'Código de verificación';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get registerSubtitle =>
      'Comparte experiencias y descubre lugares locales';

  @override
  String get register => 'Registrarse';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get haveAccountSignIn => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get or => 'o';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get tagline => 'Vayas donde vayas, un local te guía';

  @override
  String get emailVerified => 'Correo verificado';

  @override
  String get newCodeSent => 'Se envió un código nuevo a tu correo';

  @override
  String get yourEmail => 'tu correo';

  @override
  String get verifyEmail => 'Verificar correo';

  @override
  String enterCodeSentTo(Object email) {
    return 'Introduce el código de 6 dígitos enviado a $email';
  }

  @override
  String get verify => 'Verificar';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String get later => 'Más tarde';

  @override
  String get bizNoPlaces => 'Aún no gestionas ningún lugar';

  @override
  String get bizNoPlacesHint =>
      'Abre la página de tu lugar y elige «¿Eres el propietario?» para enviar una solicitud de verificación.';

  @override
  String get bizMyPlaces => 'Mis lugares';

  @override
  String get bizVerificationRequests => 'Solicitudes de verificación';

  @override
  String get business => 'Negocios';

  @override
  String photoOf(Object name) {
    return 'Foto de $name';
  }

  @override
  String get hidden => 'Oculto';

  @override
  String unrepliedReviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas sin responder',
      one: '$count reseña sin responder',
    );
    return '$_temp0';
  }

  @override
  String get allReviewsAnswered => 'Todas las reseñas respondidas';

  @override
  String get placeGone => 'Este lugar ya no existe';

  @override
  String claimSentOn(Object business, Object date) {
    return '$business · enviada el $date';
  }

  @override
  String feedbackFromLocalGo(Object note) {
    return 'Comentario de LocalGo: $note';
  }

  @override
  String get withdrawRequest => 'Retirar solicitud';

  @override
  String get withdrawRequestQ => '¿Retirar la solicitud de verificación?';

  @override
  String get no => 'No';

  @override
  String get replyToReviews => 'Responder reseñas';

  @override
  String get unanswered => 'Sin responder';

  @override
  String get all => 'Todas';

  @override
  String get noReviewsYet => 'Aún no hay reseñas';

  @override
  String get newReviewsToAnswerAppearHere =>
      'Las nuevas reseñas por responder aparecerán aquí.';

  @override
  String get guestReviewsAppearHere =>
      'Las reseñas de tus clientes aparecerán aquí.';

  @override
  String get report => 'Denunciar';

  @override
  String get deleteReply => 'Eliminar respuesta';

  @override
  String get editReply => 'Editar respuesta';

  @override
  String get reply => 'Responder';

  @override
  String get replyPosted => 'Respuesta publicada';

  @override
  String get deleteReplyQ => '¿Eliminar la respuesta?';

  @override
  String get guestReviewKept => 'La reseña del cliente se mantiene.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get publicReply => 'Respuesta pública';

  @override
  String get publicReplyHint =>
      'Todos verán esta respuesta bajo la reseña, con la etiqueta «Respuesta del propietario».';

  @override
  String get replyPlaceholder => 'Gracias por visitarnos…';

  @override
  String get postReply => 'Publicar respuesta';

  @override
  String get claimSent =>
      'Solicitud enviada. LocalGo te contactará para verificarla.';

  @override
  String get claimTitle => 'Confirma que eres el propietario';

  @override
  String get claimExplainer =>
      'Una vez verificado, podrás actualizar la información, responder reseñas y ver las estadísticas. Los negocios no pueden eliminar ni ocultar reseñas.';

  @override
  String get businessName => 'Nombre del negocio';

  @override
  String get minTwoChars => 'Al menos 2 caracteres';

  @override
  String get yourRole => 'Tu cargo';

  @override
  String get yourRoleHint => 'Propietario, gerente…';

  @override
  String get businessPhone => 'Teléfono del negocio';

  @override
  String get businessPhoneHint =>
      'LocalGo llamará a este número para verificar';

  @override
  String get phone => 'Número de teléfono';

  @override
  String get phoneInvalid => 'Número de teléfono no válido';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get claimNoteHint => 'Licencia comercial, mejor horario de contacto…';

  @override
  String get sendVerificationRequest => 'Enviar solicitud de verificación';

  @override
  String get editInfo => 'Editar información';

  @override
  String get monday => 'Lunes';

  @override
  String get tuesday => 'Martes';

  @override
  String get wednesday => 'Miércoles';

  @override
  String get thursday => 'Jueves';

  @override
  String get friday => 'Viernes';

  @override
  String get saturday => 'Sábado';

  @override
  String get hoursMustDiffer =>
      'La hora de apertura y la de cierre deben ser distintas';

  @override
  String get changesSaved => 'Cambios guardados';

  @override
  String get about => 'Descripción';

  @override
  String get websiteScheme =>
      'El sitio web debe empezar por http:// o https://';

  @override
  String get priceLevel => 'Nivel de precios';

  @override
  String get unknown => 'Desconocido';

  @override
  String get openingHours => 'Horario';

  @override
  String get multiSlotWarning =>
      'Algunos días tienen varios tramos. Si cambias el horario aquí, cada día conservará solo uno.';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String opensOn(Object day) {
    return 'Hora de apertura el $day';
  }

  @override
  String closesOn(Object day) {
    return 'Hora de cierre el $day';
  }

  @override
  String get closed => 'Cerrado';

  @override
  String get managePlace => 'Gestionar lugar';

  @override
  String get days7 => '7 días';

  @override
  String get days30 => '30 días';

  @override
  String get days90 => '90 días';

  @override
  String get views => 'Visitas';

  @override
  String get newSaves => 'Nuevos guardados';

  @override
  String get newReviews => 'Nuevas reseñas';

  @override
  String reviewsAndSaves(int reviews, int saves) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews reseñas',
      one: '$reviews reseña',
    );
    String _temp1 = intl.Intl.pluralLogic(
      saves,
      locale: localeName,
      other: '$saves guardados',
      one: '$saves guardado',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get viewsPerDay => 'Visitas por día';

  @override
  String get ratingDistribution => 'Distribución de valoraciones';

  @override
  String get analyticsPrivacy =>
      'Cifras agregadas anónimas, sin datos personales.';

  @override
  String get noViewsInPeriod => 'Sin visitas en este periodo.';

  @override
  String viewsChartLabel(Object peak) {
    return 'Gráfico de visitas, máximo $peak visitas en un día';
  }

  @override
  String peakPerDay(Object peak) {
    return 'Máximo: $peak visitas/día';
  }

  @override
  String get allAnswered => 'Todo respondido';

  @override
  String unrepliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas sin responder',
      one: '$count reseña sin responder',
    );
    return '$_temp0';
  }

  @override
  String get editInfoSubtitle => 'Descripción, contacto, horario';

  @override
  String get promotion => 'Promoción';

  @override
  String get promotionSubtitle => 'Aparece en la sección «Patrocinado»';

  @override
  String get viewPublicPage => 'Ver página pública';

  @override
  String get paymentPageFailed => 'No se pudo abrir la página de pago.';

  @override
  String get paymentReceived =>
      'Pago recibido. La campaña se publicará en las fechas previstas.';

  @override
  String get paymentNotReceived => 'Aún no se ha recibido el pago.';

  @override
  String get noTransactionYet => 'Aún no hay transacciones.';

  @override
  String get paymentCancelledOrExpired =>
      'La transacción se canceló o caducó. Puedes volver a pagar.';

  @override
  String get requestPromotion => 'Solicitar promoción';

  @override
  String get noCampaigns => 'Aún no hay campañas';

  @override
  String get noCampaignsHint =>
      'Elige un paquete para que tu lugar aparezca en «Destacados».';

  @override
  String get promotionRequested =>
      'Solicitud enviada. Te avisaremos cuando LocalGo la revise.';

  @override
  String get promotionExplainer =>
      'Tu lugar aparece en «Destacados» en Explorar, siempre con la etiqueta «Patrocinado» y separado de las reseñas. La promoción no afecta a las valoraciones.';

  @override
  String get promotionPaymentExplainer =>
      'LocalGo revisa primero la solicitud; una vez aprobada, pagas por transferencia QR (PayOS) y la campaña se publica según lo previsto.';

  @override
  String paidOn(Object date) {
    return 'Pagado el $date';
  }

  @override
  String payAmount(Object amount) {
    return 'Pagar $amount';
  }

  @override
  String get alreadyPaidCheck => '¿Ya pagaste? Comprobar';

  @override
  String feedbackFromLocalGo2(Object note) {
    return 'Comentario de LocalGo: $note';
  }

  @override
  String get stopCampaign => 'Detener campaña';

  @override
  String get cancelRequest => 'Cancelar solicitud';

  @override
  String get stopCampaignQ => '¿Detener la campaña?';

  @override
  String get cancelPromotionQ => '¿Cancelar la solicitud de promoción?';

  @override
  String get noAutoRefund =>
      'Los pagos realizados no se reembolsan automáticamente.';

  @override
  String get agree => 'Aceptar';

  @override
  String get choosePackage => 'Elige un paquete de promoción';

  @override
  String packageDaysPrice(int days, Object price) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$_temp0 · $price';
  }

  @override
  String packageDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$_temp0';
  }

  @override
  String get startDate => 'Fecha de inicio';

  @override
  String get sendRequest => 'Enviar solicitud';

  @override
  String get sponsoredContent => 'Contenido patrocinado';

  @override
  String get sponsored => 'Patrocinado';

  @override
  String get featuredPicks => 'Destacados';

  @override
  String get noRatingsYet => 'Aún sin valoraciones';

  @override
  String get statusPending => 'Pendiente';

  @override
  String get statusRunning => 'Activa';

  @override
  String get statusAwaitingPayment => 'Pendiente de pago';

  @override
  String get statusApproved => 'Aprobada';

  @override
  String get statusRejected => 'Rechazada';

  @override
  String get statusCancelled => 'Cancelada';

  @override
  String get shareExperience => 'Comparte una experiencia';

  @override
  String get createSignInPrompt =>
      'Inicia sesión para escribir reseñas y publicar fotos de los lugares que visitaste.';

  @override
  String get createIntro =>
      'Las reseñas reales ayudan a la comunidad a elegir bien.';

  @override
  String get createVerifyPrompt =>
      'Verifica tu correo para empezar a escribir reseñas.';

  @override
  String get writeReview => 'Escribir una reseña';

  @override
  String get places => 'Lugares';

  @override
  String get feed => 'Novedades';

  @override
  String get following => 'Siguiendo';

  @override
  String get placesEmptyHint =>
      'Los lugares aparecerán aquí a medida que la comunidad los añada.';

  @override
  String get searchPlaces => 'Buscar lugares';

  @override
  String get searchHint => 'Busca cafés, lugares, zonas…';

  @override
  String get recentlyUpdated => 'Actualizados recientemente';

  @override
  String get noReviewsAtAll => 'Aún no hay reseñas';

  @override
  String get feedEmpty => 'Tu feed está vacío';

  @override
  String get communityReviewsAppearHere =>
      'Las reseñas de la comunidad aparecerán aquí.';

  @override
  String get followReviewersHint =>
      'Sigue a reseñadores para ver aquí sus nuevas reseñas.';

  @override
  String get yourFeed => 'Tu feed';

  @override
  String get yourFeedSignIn =>
      'Inicia sesión y sigue a reseñadores para ver sus últimas experiencias.';

  @override
  String get locationNotGranted =>
      'Sin permiso de ubicación. Puedes buscar por ciudad o mover el mapa.';

  @override
  String get locationDeniedForever =>
      'El acceso a la ubicación está desactivado para LocalGo.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get turnOnGps =>
      'Activa los servicios de ubicación (GPS) del dispositivo.';

  @override
  String get locationFailed =>
      'No se pudo obtener tu ubicación. Inténtalo de nuevo.';

  @override
  String get searchCityHint => 'Busca una ciudad, zona…';

  @override
  String get filters => 'Filtros';

  @override
  String get myLocation => 'Mi ubicación';

  @override
  String get list => 'Lista';

  @override
  String get noPlacesInArea => 'No hay lugares en esta zona';

  @override
  String nearYouWithin(Object km) {
    return 'Cerca de ti · a menos de $km km';
  }

  @override
  String nearMapCenterWithin(Object km) {
    return 'Cerca del centro del mapa · a menos de $km km';
  }

  @override
  String get noPlacesNearby => 'No hay lugares cerca';

  @override
  String get noPlacesNearbyHint =>
      'Prueba un radio mayor en Filtros o elige otra ciudad.';

  @override
  String get noPlacesHereYet => 'Aún no hay lugares en esta zona';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '$count lugar',
    );
    return '$_temp0';
  }

  @override
  String get nearbyRadius => 'Radio de la lista «Cerca»';

  @override
  String get experienceAllRequired => 'Experiencias (todas obligatorias)';

  @override
  String get reset => 'Restablecer';

  @override
  String get apply => 'Aplicar';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get markAllRead => 'Marcar todo como leído';

  @override
  String get noNotifications => 'Aún no hay notificaciones';

  @override
  String get noNotificationsHint =>
      'Los me gusta, comentarios, nuevos seguidores y avisos de LocalGo aparecerán aquí.';

  @override
  String get unread => 'No leído';

  @override
  String get enablePushTitle => 'Activa las notificaciones push';

  @override
  String get enablePushBody =>
      'Entérate al instante cuando alguien te dé me gusta, comente o te siga, aunque la app esté cerrada.';

  @override
  String get enablePushDenied =>
      'Puedes activar las notificaciones en los ajustes del dispositivo.';

  @override
  String get enablePush => 'Activar notificaciones';

  @override
  String notificationsUnread(Object count) {
    return 'Notificaciones ($count sin leer)';
  }

  @override
  String get onboard1Title => 'Descubre lo local';

  @override
  String get onboard1Body =>
      'Encuentra restaurantes, cafés, lugares de interés y rincones ocultos.';

  @override
  String get onboard2Title => 'Experiencias reales';

  @override
  String get onboard2Body =>
      'Lee y comparte reseñas de personas que de verdad han estado allí.';

  @override
  String get onboard3Title => 'Guarda y planifica';

  @override
  String get onboard3Body =>
      'Guarda tus lugares favoritos y organiza tus viajes.';

  @override
  String get skip => 'Omitir';

  @override
  String get startExploring => 'Empezar a explorar';

  @override
  String get next => 'Continuar';

  @override
  String get unsave => 'Quitar de guardados';

  @override
  String get savePlace => 'Guardar lugar';

  @override
  String get unsaved => 'Quitado de guardados';

  @override
  String get placeSaved => 'Lugar guardado';

  @override
  String get collections => 'Colecciones';

  @override
  String get addToTrip => 'Añadir al viaje';

  @override
  String get linkOpenFailed => 'No se pudo abrir el enlace';

  @override
  String get verifiedBusiness => 'Negocio verificado';

  @override
  String get areYouOwner => '¿Eres el propietario de este lugar?';

  @override
  String photoNofM(Object index, Object total, Object name) {
    return 'Foto $index/$total de $name';
  }

  @override
  String get placePendingNotice =>
      'Este lugar está pendiente de moderación; solo tú puedes verlo.';

  @override
  String get placeRejectedNotice => 'Este lugar fue rechazado.';

  @override
  String get placeHiddenNotice => 'Este lugar está oculto.';

  @override
  String get sunday => 'Domingo';

  @override
  String seeAllCount(Object count) {
    return 'Ver todo ($count)';
  }

  @override
  String get noReviewsBeFirst =>
      'Aún no hay reseñas. ¡Sé el primero en compartir tu experiencia!';

  @override
  String distanceFromYou(Object distance) {
    return 'A $distance de ti';
  }

  @override
  String get directions => 'Cómo llegar';

  @override
  String get mapsOpenFailed => 'No se pudo abrir la app de mapas';

  @override
  String get whereTo => '¿Adónde quieres ir?';

  @override
  String get searchTips =>
      'Escribe un lugar o zona; los acentos son opcionales, p. ej. «ca phe da nang».';

  @override
  String get noMatchingPlaces => 'No hay lugares que coincidan';

  @override
  String get noMatchingPlacesHint =>
      'Prueba otras palabras o quita algunos filtros.';

  @override
  String photoOfPlace(Object name) {
    return 'Foto de $name';
  }

  @override
  String get noPlacesYet => 'Aún no hay lugares';

  @override
  String get accountDeleted => 'Cuenta eliminada';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String deleteAccountWarning(Object email) {
    return 'La cuenta $email se eliminará para siempre y no podrá recuperarse.';
  }

  @override
  String get deleteAccountWhat =>
      'Se eliminarán: perfil, foto de perfil, reseñas y sus fotos, comentarios, me gusta, seguidores, guardados, colecciones, viajes y permisos de gestión de lugares.';

  @override
  String get deleteAccountPlacesKept =>
      'Los lugares que aportaste seguirán disponibles para la comunidad, pero sin tu nombre.';

  @override
  String get enterPasswordToConfirm => 'Introduce tu contraseña para confirmar';

  @override
  String typeEmailToConfirm(Object email) {
    return 'Escribe $email para confirmar';
  }

  @override
  String get emailMismatch => 'El correo no coincide';

  @override
  String get deleteForever => 'Eliminar para siempre';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get save => 'Guardar';

  @override
  String get changeAvatar => 'Cambiar foto de perfil';

  @override
  String get city => 'Ciudad';

  @override
  String get max100Chars => 'Máximo 100 caracteres';

  @override
  String get account => 'Cuenta';

  @override
  String get profileSignInPrompt =>
      'Inicia sesión para gestionar tu perfil, reseñas e itinerarios.';

  @override
  String get emailNotVerified => 'Correo no verificado';

  @override
  String get verifyToContribute =>
      'Verifícalo para publicar fotos y aportar lugares.';

  @override
  String get publicProfile => 'Perfil público';

  @override
  String get publicProfileSubtitle =>
      'Reseñas, seguidores, puntos de contribución';

  @override
  String get businessSubtitle => 'Tus lugares, respuestas a reseñas, promoción';

  @override
  String get emailOnlyYou => 'Solo tú ves este correo';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get reportSpam => 'Spam / publicidad';

  @override
  String get reportFake => 'Reseña falsa / deshonesta';

  @override
  String get reportOffensive => 'Ofensivo o acoso';

  @override
  String get reportInappropriate => 'Contenido inapropiado';

  @override
  String get reportOther => 'Otro motivo';

  @override
  String get findVisitedPlace => 'Busca un lugar que visitaste…';

  @override
  String get placeNotFound => 'Lugar no encontrado';

  @override
  String get beFirstToShare => 'Sé el primero en compartir una experiencia.';

  @override
  String get reportThanks => 'Gracias. Lo revisaremos.';

  @override
  String get reportContent => 'Denunciar contenido';

  @override
  String get reportDetails => 'Más detalles (opcional)';

  @override
  String get sendReport => 'Enviar denuncia';

  @override
  String get options => 'Opciones';

  @override
  String get editReview => 'Editar reseña';

  @override
  String get deleteReview => 'Eliminar reseña';

  @override
  String get deleteReviewQ => '¿Eliminar la reseña?';

  @override
  String get deleteReviewBody =>
      'La reseña se quitará del lugar y de tu perfil.';

  @override
  String get reviewDeleted => 'Reseña eliminada';

  @override
  String get noCommentsBeFirst => 'Aún no hay comentarios. ¡Sé el primero!';

  @override
  String get edited => 'editado';

  @override
  String visitedOn(Object date) {
    return 'Visitado el $date';
  }

  @override
  String get reviewHiddenNotice =>
      'Un moderador ocultó esta reseña; solo tú puedes verla.';

  @override
  String reviewPhotoN(Object index) {
    return 'Foto $index de la reseña';
  }

  @override
  String commentsCount(Object count) {
    return 'Comentarios ($count)';
  }

  @override
  String get unlike => 'Ya no me gusta';

  @override
  String get like => 'Me gusta';

  @override
  String likesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count me gusta',
      one: '$count me gusta',
    );
    return '$_temp0';
  }

  @override
  String get yourReviewTag => '(tu reseña)';

  @override
  String get unsaveReview => 'Quitar reseña guardada';

  @override
  String get saveReview => 'Guardar reseña';

  @override
  String get commentOptions => 'Opciones del comentario';

  @override
  String get signInToComment => 'Inicia sesión para comentar';

  @override
  String get verifyToComment => 'Verifica tu correo para comentar';

  @override
  String get writeComment => 'Escribe un comentario…';

  @override
  String get sendComment => 'Enviar comentario';

  @override
  String get visitDate => 'Fecha de tu visita';

  @override
  String get pleaseChoosePlace => 'Elige un lugar';

  @override
  String get pleaseRate => 'Valora de 1 a 5 estrellas';

  @override
  String contentMinChars(Object min) {
    return 'Al menos $min caracteres';
  }

  @override
  String get uploadingPhotos => 'Subiendo fotos, espera';

  @override
  String get post => 'Publicar';

  @override
  String get choosePlace => 'Elegir lugar';

  @override
  String get yourRating => 'Tu valoración';

  @override
  String get titleOptional => 'Título (opcional)';

  @override
  String get yourExperience => 'Tu experiencia';

  @override
  String get experienceHint =>
      'Cuenta sobre el ambiente, la comida, los precios, el servicio… (mínimo 20 caracteres)';

  @override
  String get visitDateOptional => 'Fecha de visita (opcional)';

  @override
  String visitedOn2(Object date) {
    return 'Visitado el $date';
  }

  @override
  String get clearDate => 'Quitar fecha';

  @override
  String photosCount(Object count, Object max) {
    return 'Fotos ($count/$max)';
  }

  @override
  String get experienceSuits => 'Esta experiencia es ideal para';

  @override
  String get postReview => 'Publicar reseña';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get retryUpload => 'Reintentar subida';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get tagGroupCompanion => 'Con quién';

  @override
  String get tagGroupPurpose => 'Propósito';

  @override
  String get tagGroupVibe => 'Ambiente';

  @override
  String get ownerReply => 'Respuesta del propietario';

  @override
  String get hiddenBadge => 'Oculta';

  @override
  String get reviewPhoto => 'Foto de la reseña';

  @override
  String get saveToCollection => 'Guardar en colección';

  @override
  String get newCollectionAction => 'Crear una colección';

  @override
  String get noCollectionsYet => 'Aún no tienes colecciones.';

  @override
  String placeCountPublic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '$count lugar',
    );
    return '$_temp0 · Pública';
  }

  @override
  String placeCountPrivate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '$count lugar',
    );
    return '$_temp0 · Privada';
  }

  @override
  String get noPlacesShort => 'Sin lugares';

  @override
  String get collectionEmptyHint =>
      'Abre un lugar y elige «Guardar en colección».';

  @override
  String get removeFromCollection => 'Quitar de la colección';

  @override
  String get collectionOptions => 'Opciones de la colección';

  @override
  String get deleteCollectionQ => '¿Eliminar la colección?';

  @override
  String get placesStayInApp => 'Los lugares seguirán en la app.';

  @override
  String get edit => 'Editar';

  @override
  String get deleteCollection => 'Eliminar colección';

  @override
  String get editCollection => 'Editar colección';

  @override
  String get newCollection => 'Nueva colección';

  @override
  String get collectionName => 'Nombre de la colección';

  @override
  String get nameRequired => 'Ponle un nombre';

  @override
  String get descriptionOptional => 'Descripción (opcional)';

  @override
  String get public => 'Público';

  @override
  String get publicHint => 'Otros pueden verla en tu perfil';

  @override
  String get saveAndPlan => 'Guarda y planifica';

  @override
  String get savedSignInPrompt =>
      'Inicia sesión para guardar lugares, crear colecciones y planificar viajes.';

  @override
  String get trips => 'Viajes';

  @override
  String get noSavedPlaces => 'Aún no has guardado lugares';

  @override
  String get savePlaceHint =>
      'Toca el icono 🔖 en la página de un lugar para guardarlo.';

  @override
  String get noSavedReviews => 'Aún no has guardado reseñas';

  @override
  String get noCollections => 'Aún no hay colecciones';

  @override
  String get collectionsHint =>
      'Agrupa lugares por tema: «Cafés para trabajar», «Comida callejera en Hội An»…';

  @override
  String get tripSuggestion => 'Sugerencia de itinerario';

  @override
  String get tripSuggestionSubtitle =>
      'Elige una ciudad y los días; LocalGo lo planifica';

  @override
  String get createTrip => 'Crear viaje';

  @override
  String get noTrips => 'Aún no hay viajes';

  @override
  String get noTripsHint =>
      'Crea un itinerario, añade lugares y ordénalos por días.';

  @override
  String get followers => 'Seguidores';

  @override
  String get noFollowers => 'Aún no tiene seguidores';

  @override
  String get notFollowingAnyone => 'Aún no sigue a nadie';

  @override
  String get topReviewers => 'Reseñadores destacados';

  @override
  String points(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puntos',
      one: '$points punto',
    );
    return '$_temp0';
  }

  @override
  String get profile => 'Perfil';

  @override
  String get reportUser => 'Denunciar usuario';

  @override
  String get contributionPoints => 'Puntos de contribución';

  @override
  String get follow => 'Seguir';

  @override
  String dayNWithDate(Object day, Object date) {
    return 'Día $day ($date)';
  }

  @override
  String get unscheduled => 'Sin programar';

  @override
  String get planWithLocalGo => 'Planificar con LocalGo';

  @override
  String addedToTrip(Object trip) {
    return 'Añadido a «$trip»';
  }

  @override
  String chooseDayFor(Object trip) {
    return 'Elige un día · $trip';
  }

  @override
  String dayN(Object day) {
    return 'Día $day';
  }

  @override
  String get createNewTrip => 'Crear un viaje nuevo';

  @override
  String get noTripsYet => 'Aún no tienes viajes.';

  @override
  String tripDatesAndCount(Object start, Object end, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '$count lugar',
    );
    return '$start – $end · $_temp0';
  }

  @override
  String get stopNoteHint => 'Nota (hora de llegada, platos a probar…)';

  @override
  String get deleteTripQ => '¿Eliminar el viaje?';

  @override
  String get viewItinerary => 'Itinerario';

  @override
  String get viewOnMap => 'Ver en el mapa';

  @override
  String get share => 'Compartir';

  @override
  String get tripOptions => 'Opciones del viaje';

  @override
  String get editDetails => 'Editar detalles';

  @override
  String get deleteTrip => 'Eliminar viaje';

  @override
  String get private => 'Privado';

  @override
  String get stopOptions => 'Opciones de la parada';

  @override
  String get moveToAnotherDay => 'Mover a otro día';

  @override
  String get note => 'Nota';

  @override
  String get removeFromTrip => 'Quitar del viaje';

  @override
  String get add => 'Añadir';

  @override
  String get noUnscheduledPlaces => 'No hay lugares pendientes de programar.';

  @override
  String get noPlacesForDay => 'Aún no hay lugares para este día.';

  @override
  String get noPlacesToShow => 'Aún no hay lugares que mostrar';

  @override
  String get chooseTripDates => 'Elige las fechas de ida y vuelta';

  @override
  String tripMaxDays(Object max) {
    return 'Un viaje puede durar como máximo $max días';
  }

  @override
  String get pleaseChooseTripDates => 'Elige las fechas de ida y vuelta';

  @override
  String get editTrip => 'Editar viaje';

  @override
  String get newTrip => 'Nuevo viaje';

  @override
  String get tripName => 'Nombre del viaje';

  @override
  String get tripNameRequired => 'Ponle nombre a tu viaje';

  @override
  String get destinationOptional => 'Destino (opcional)';

  @override
  String get chooseDatesRange => 'Elegir fechas de ida – vuelta';

  @override
  String get shortenTripWarning =>
      'Al acortar el viaje, los lugares de los días eliminados pasarán a «Sin programar».';

  @override
  String tripTitleCityDays(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$city en $_temp0';
  }

  @override
  String cityWithPlaceCount(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '$count lugar',
    );
    return '$name ($_temp0)';
  }

  @override
  String get numberOfDays => 'Número de días';

  @override
  String get oneDayLess => 'Un día menos';

  @override
  String get oneDayMore => 'Un día más';

  @override
  String get departureDate => 'Fecha de salida';

  @override
  String get interestsMax5 => 'Intereses (máx. 5)';

  @override
  String get planningItinerary => 'Planificando tu itinerario…';

  @override
  String get morning => 'Mañana';

  @override
  String get lunch => 'Almuerzo';

  @override
  String get afternoon => 'Tarde';

  @override
  String get evening => 'Noche';

  @override
  String get notEnoughPlaces => 'No hay suficientes lugares para sugerir';

  @override
  String get notEnoughPlacesHint =>
      'Esta ciudad aún no tiene lugares adecuados. Prueba otro destino.';

  @override
  String partialItinerary(Object city, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return '$city solo tiene lugares suficientes para $_temp0. Los demás días quedan libres para que los completes.';
  }

  @override
  String get saveAsTrip => 'Guardar como viaje';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma del dispositivo';

  @override
  String get catAttraction => 'Lugares de interés';

  @override
  String get catBar => 'Bares y pubs';

  @override
  String get catCafe => 'Cafeterías';

  @override
  String get catEntertainment => 'Ocio';

  @override
  String get catHotel => 'Alojamiento';

  @override
  String get catNature => 'Naturaleza';

  @override
  String get catRestaurant => 'Restaurantes';

  @override
  String get catShopping => 'Compras';

  @override
  String get catStreetFood => 'Comida callejera';

  @override
  String get tagBeautifulSpace => 'Espacio bonito';

  @override
  String get tagBudget => 'Económico';

  @override
  String get tagCheap => 'Barato';

  @override
  String get tagCheckIn => 'Para fotos';

  @override
  String get tagDate => 'Cita';

  @override
  String get tagFood => 'Comida y bebida';

  @override
  String get tagGreatView => 'Buenas vistas';

  @override
  String get tagHiddenGem => 'Joya escondida';

  @override
  String get tagLocalCulture => 'Cultura local';

  @override
  String get tagQuiet => 'Tranquilo';

  @override
  String get tagSolo => 'Viaje en solitario';

  @override
  String get tagTasty => 'Comida rica';

  @override
  String get tagWithFamily => 'En familia';

  @override
  String get tagWithFriends => 'Con amigos';

  @override
  String get tagWorkFriendly => 'Ideal para trabajar';

  @override
  String packageName(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '$days día',
    );
    return 'Destacado $_temp0';
  }
}
