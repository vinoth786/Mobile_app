// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get accept => 'स्वीकार करें';

  @override
  String get account => 'खाता';

  @override
  String get addPhotos => 'फ़ोटो जोड़ें';

  @override
  String get addProperty => 'प्रॉपर्टी जोड़ें';

  @override
  String get addRoom => 'कमरा जोड़ें';

  @override
  String get addSlot => 'टाइम स्लॉट जोड़ें';

  @override
  String get addVideo => 'वीडियो जोड़ें';

  @override
  String get address => 'पता';

  @override
  String get allBookings => 'सभी बुकिंग';

  @override
  String get appName => 'TravLuv';

  @override
  String get availableBalance => 'उपलब्ध राशि';

  @override
  String get becomeHost => 'होस्ट बनें';

  @override
  String get becomeHostMessage =>
      'इसी खाते से अपनी प्रॉपर्टी लिस्ट करें और बुकिंग संभालें।';

  @override
  String get becomeHostTitle => 'होस्टिंग शुरू करें?';

  @override
  String get biometricLock => 'बायोमेट्रिक लॉक';

  @override
  String get biometricLockMessage =>
      'ऐप खुलने पर फ़िंगरप्रिंट, चेहरा या डिवाइस पिन माँगें';

  @override
  String bookedCount(int count) {
    return '$count बुक';
  }

  @override
  String get booking => 'बुकिंग';

  @override
  String get bookingCancelled => 'बुकिंग रद्द हो गई';

  @override
  String bookingReference(String value) {
    return 'बुकिंग संख्या: $value';
  }

  @override
  String get bookingRequests => 'बुकिंग अनुरोध';

  @override
  String get bookings => 'बुकिंग';

  @override
  String get calendar => 'कैलेंडर';

  @override
  String get cancelBooking => 'बुकिंग रद्द करें';

  @override
  String cancelBookingMessage(String refund, String fee) {
    return 'आपको $refund वापस मिलेंगे। रद्द करने का शुल्क $fee है।';
  }

  @override
  String get cancelBookingTitle => 'यह बुकिंग रद्द करें?';

  @override
  String get changePhoto => 'फ़ोटो बदलें';

  @override
  String get checkStatus => 'स्थिति देखें';

  @override
  String get checkout => 'पुष्टि करें और भुगतान करें';

  @override
  String get city => 'शहर';

  @override
  String get clear => 'मिटाएँ';

  @override
  String get closed => 'बुकिंग बंद';

  @override
  String get completePayment => 'भुगतान पूरा करें';

  @override
  String get country => 'देश';

  @override
  String get currency => 'मुद्रा';

  @override
  String currentPrice(String value) {
    return 'मौजूदा कीमत: $value';
  }

  @override
  String get date => 'तारीख';

  @override
  String get dates => 'तारीखें';

  @override
  String get decline => 'अस्वीकार करें';

  @override
  String decrease(String value) {
    return '$value घटाएँ';
  }

  @override
  String get delete => 'हटाएँ';

  @override
  String get description => 'विवरण';

  @override
  String get destinations => 'गंतव्य';

  @override
  String get done => 'हो गया';

  @override
  String get earnings => 'कमाई';

  @override
  String get editProperty => 'विवरण बदलें';

  @override
  String get email => 'ईमेल';

  @override
  String get emailInvalid => 'सही ईमेल पता डालें';

  @override
  String get errorConflict =>
      'यह अब उपलब्ध नहीं है। नई जानकारी देखकर फिर कोशिश करें।';

  @override
  String get errorFileTooLarge => 'यह फ़ाइल बहुत बड़ी है।';

  @override
  String get errorForbidden => 'आपके पास इसकी अनुमति नहीं है।';

  @override
  String get errorInvalidCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get errorLocationDisabled => 'लोकेशन सेवा चालू करके फिर कोशिश करें।';

  @override
  String get errorNotFound => 'यह नहीं मिला।';

  @override
  String get errorOffline => 'आप ऑफ़लाइन हैं। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get errorPermission => 'इसके लिए आपकी अनुमति चाहिए।';

  @override
  String get errorTimeout => 'इसमें बहुत समय लग रहा है। फिर कोशिश करें।';

  @override
  String get errorUnauthorized => 'कृपया फिर से साइन इन करें।';

  @override
  String get errorUnexpected => 'कुछ गड़बड़ हो गई। फिर कोशिश करें।';

  @override
  String get errorUnsupportedFile => 'यह फ़ाइल प्रकार समर्थित नहीं है।';

  @override
  String get errorValidation => 'जानकारी जाँचकर फिर कोशिश करें।';

  @override
  String expectedBy(String value) {
    return '$value तक अपेक्षित';
  }

  @override
  String get experiences => 'अनुभव';

  @override
  String get exploreStays => 'ठहरने की जगहें देखें';

  @override
  String get featuredStays => 'चुनिंदा ठहराव';

  @override
  String get fieldRequired => 'यह जानकारी ज़रूरी है';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get goBack => 'वापस जाएँ';

  @override
  String get goHome => 'होम पर जाएँ';

  @override
  String guestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मेहमान',
      one: '1 मेहमान',
    );
    return '$_temp0';
  }

  @override
  String get guestMessage =>
      'बुक करने, पसंदीदा सहेजने और यात्राएँ देखने के लिए साइन इन करें।';

  @override
  String get guestTitle => 'TravLuv में आपका स्वागत है';

  @override
  String get guests => 'मेहमान';

  @override
  String get haveAccount => 'मेरा खाता पहले से है';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get home => 'होम';

  @override
  String get hostDashboard => 'डैशबोर्ड';

  @override
  String hostedBy(String value) {
    return 'होस्ट: $value';
  }

  @override
  String get hourly => 'घंटे के हिसाब से';

  @override
  String get hourlySlots => 'घंटों के स्लॉट';

  @override
  String get hourlyStays => 'घंटों का ठहराव';

  @override
  String get hourlyStaysMessage => 'आज ही 3 से 6 घंटे के लिए कमरा बुक करें';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String increase(String value) {
    return '$value बढ़ाएँ';
  }

  @override
  String get language => 'भाषा';

  @override
  String get listingDraft => 'ड्राफ़्ट';

  @override
  String get listingInReview => 'समीक्षा में';

  @override
  String get listingLive => 'लाइव';

  @override
  String get listingPaused => 'रुका हुआ';

  @override
  String get localFood => 'स्थानीय खाना';

  @override
  String get manageProperty => 'प्रॉपर्टी संभालें';

  @override
  String get monthEarnings => 'इस महीने की कमाई';

  @override
  String get myProperties => 'प्रॉपर्टी';

  @override
  String get nearbyStays => 'आस-पास के ठहराव';

  @override
  String get needAccount => 'खाता बनाएँ';

  @override
  String get newListing => 'नया';

  @override
  String get nextMonth => 'अगला महीना';

  @override
  String nightlyPriceIn(String value) {
    return 'प्रति रात कीमत ($value)';
  }

  @override
  String get noBookings => 'अभी कोई बुकिंग नहीं';

  @override
  String get noNotifications => 'अभी कोई सूचना नहीं';

  @override
  String get noPayouts => 'अभी कोई भुगतान नहीं';

  @override
  String get noPropertiesTitle => 'आपकी अभी कोई प्रॉपर्टी नहीं है';

  @override
  String get noResults => 'कुछ नहीं मिला';

  @override
  String get noReviews => 'अभी कोई समीक्षा नहीं';

  @override
  String get noRooms => 'इन तारीखों पर कमरे नहीं हैं';

  @override
  String get noSavedMessage => 'यहाँ सहेजने के लिए दिल पर टैप करें।';

  @override
  String get noSavedTitle => 'कोई सहेजा ठहराव नहीं';

  @override
  String get noSlots => 'कोई टाइम स्लॉट नहीं';

  @override
  String get noStaysMessage => 'दूसरी तारीखें चुनें या कोई फ़िल्टर हटाएँ।';

  @override
  String get noStaysTitle => 'कोई ठहराव नहीं मिला';

  @override
  String get noTripsMessage => 'आपकी बुकिंग यहाँ दिखेंगी।';

  @override
  String get noTripsTitle => 'अभी कोई यात्रा नहीं';

  @override
  String get notifications => 'सूचनाएँ';

  @override
  String get notifyMe => 'बुकिंग की सूचनाएँ पाएँ';

  @override
  String get occupancy => 'भरे कमरे';

  @override
  String get offlineBanner => 'आप ऑफ़लाइन हैं';

  @override
  String get onboardingMessage =>
      'घर, होटल, घंटों के कमरे, स्थानीय खाना और अनुभव एक ही जगह।';

  @override
  String get onboardingTitle => 'अपनी पसंद की जगह पाएँ';

  @override
  String get openInMaps => 'मैप में खोलें';

  @override
  String get openSettings => 'सेटिंग खोलें';

  @override
  String get overnight => 'रात भर';

  @override
  String get password => 'पासवर्ड';

  @override
  String passwordTooShort(int count) {
    return 'कम से कम $count अक्षर डालें';
  }

  @override
  String get past => 'पिछली';

  @override
  String get payAgain => 'फिर से भुगतान करें';

  @override
  String payAmount(String value) {
    return '$value का भुगतान करें';
  }

  @override
  String get paymentCancelledMessage =>
      'किसी भुगतान की पुष्टि नहीं हुई। आप बुकिंग से फिर कोशिश कर सकते हैं।';

  @override
  String get paymentCancelledTitle => 'भुगतान रद्द हुआ';

  @override
  String get paymentFailedMessage =>
      'भुगतान नहीं हो पाया। फिर कोशिश करें या दूसरा तरीका चुनें।';

  @override
  String get paymentFailedTitle => 'भुगतान विफल';

  @override
  String get paymentPaidMessage => 'हमें आपका भुगतान मिल गया।';

  @override
  String get paymentPaidTitle => 'भुगतान सफल';

  @override
  String get paymentProcessingMessage =>
      'हम भुगतान कंपनी से पुष्टि कर रहे हैं। कृपया दोबारा भुगतान न करें।';

  @override
  String get paymentProcessingTitle => 'भुगतान की पुष्टि हो रही है';

  @override
  String get paymentsUnavailable => 'ऑनलाइन भुगतान अभी उपलब्ध नहीं है।';

  @override
  String get payoutAccount => 'भुगतान पाने का खाता';

  @override
  String get payoutAccountMissing => 'सेट नहीं है';

  @override
  String get payoutFailed => 'विफल';

  @override
  String get payoutPaid => 'भुगतान हुआ';

  @override
  String get payoutScheduled => 'निर्धारित';

  @override
  String get payouts => 'भुगतान';

  @override
  String get pendingBalance => 'बकाया';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो',
      one: '1 फ़ोटो',
      zero: 'फ़ोटो लें',
    );
    return '$_temp0';
  }

  @override
  String photoOf(int index, int count) {
    return 'फ़ोटो $index / $count';
  }

  @override
  String get playVideo => 'वीडियो चलाएँ';

  @override
  String get popularDestinations => 'लोकप्रिय गंतव्य';

  @override
  String get previousMonth => 'पिछला महीना';

  @override
  String priceFrom(String value) {
    return '$value से';
  }

  @override
  String get priceInvalid => 'सही कीमत डालें';

  @override
  String pricePerNight(String value) {
    return '$value प्रति रात';
  }

  @override
  String get propertyName => 'प्रॉपर्टी का नाम';

  @override
  String get propertyType => 'प्रॉपर्टी का प्रकार';

  @override
  String get recentlyViewed => 'हाल में देखे गए';

  @override
  String get refundFailed => 'रिफ़ंड विफल। सहायता से संपर्क करें।';

  @override
  String refundOf(String value) {
    return '$value का रिफ़ंड';
  }

  @override
  String get register => 'खाता बनाएँ';

  @override
  String get registerTitle => 'अपना खाता बनाएँ';

  @override
  String get removeSaved => 'विशलिस्ट से हटाएँ';

  @override
  String get reserve => 'बुक करें';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get reviewComment => 'अपने ठहराव के बारे में बताएँ';

  @override
  String get reviewRequests => 'अनुरोध देखें';

  @override
  String get reviewThanks => 'आपकी समीक्षा के लिए धन्यवाद';

  @override
  String get reviews => 'समीक्षाएँ';

  @override
  String roomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमरे',
      one: '1 कमरा',
    );
    return '$_temp0';
  }

  @override
  String get roomName => 'कमरे का नाम';

  @override
  String get rooms => 'कमरे';

  @override
  String roomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बाकी',
      zero: 'उपलब्ध नहीं',
    );
    return '$_temp0';
  }

  @override
  String get save => 'सहेजें';

  @override
  String get search => 'खोजें';

  @override
  String get searchDestination => 'गंतव्य खोजें';

  @override
  String get searchHint => 'शहर, इलाका या प्रॉपर्टी';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get settings => 'सेटिंग';

  @override
  String get share => 'शेयर करें';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get showRoute => 'रास्ता दिखाएँ';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get signInTitle => 'फिर से स्वागत है';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get slotInvalid => 'स्लॉट 3 से 6 घंटे का हो और आधी रात तक खत्म हो।';

  @override
  String get slotOverlap => 'यह दूसरे स्लॉट से टकराता है।';

  @override
  String slotPriceIn(String value) {
    return 'स्लॉट की कीमत ($value)';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सितारे',
      one: '1 सितारा',
    );
    return '$_temp0';
  }

  @override
  String get startTime => 'शुरू का समय';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get statusCompleted => 'पूरा हुआ';

  @override
  String get statusConfirmed => 'पक्की';

  @override
  String get statusDeclined => 'अस्वीकृत';

  @override
  String get statusExpired => 'समय समाप्त';

  @override
  String get statusPendingHost => 'होस्ट के जवाब का इंतज़ार';

  @override
  String get statusPendingPayment => 'भुगतान बाकी';

  @override
  String get statusProcessing => 'प्रक्रिया में';

  @override
  String stayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ठहराव',
      one: '1 ठहराव',
    );
    return '$_temp0';
  }

  @override
  String get stays => 'ठहराव';

  @override
  String get submit => 'भेजें';

  @override
  String get submitDocument => 'प्रमाण अपलोड करके समीक्षा के लिए भेजें';

  @override
  String get switchToHost => 'होस्ट मोड पर जाएँ';

  @override
  String get switchToTraveller => 'यात्री मोड पर जाएँ';

  @override
  String get takePhotos => 'फ़ोटो लें';

  @override
  String get theme => 'थीम';

  @override
  String get themeDark => 'गहरा';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeSystem => 'डिवाइस जैसा';

  @override
  String get timezone => 'समय क्षेत्र';

  @override
  String get total => 'कुल';

  @override
  String get trips => 'यात्राएँ';

  @override
  String get typeApartment => 'अपार्टमेंट';

  @override
  String get typeHomestay => 'होमस्टे';

  @override
  String get typeHostel => 'हॉस्टल';

  @override
  String get typeHotel => 'होटल';

  @override
  String get typeOther => 'अन्य';

  @override
  String get typeResort => 'रिसॉर्ट';

  @override
  String get typeVilla => 'विला';

  @override
  String get unlock => 'अनलॉक करें';

  @override
  String get unlockTitle => 'TravLuv अनलॉक करें';

  @override
  String get upcoming => 'आने वाली';

  @override
  String version(String value) {
    return 'संस्करण $value';
  }

  @override
  String get videoAdded => 'वीडियो जुड़ गया';

  @override
  String get viewBooking => 'बुकिंग देखें';

  @override
  String get viewStay => 'ठहराव देखें';

  @override
  String get wishlist => 'विशलिस्ट';

  @override
  String get writeReview => 'समीक्षा लिखें';
}
