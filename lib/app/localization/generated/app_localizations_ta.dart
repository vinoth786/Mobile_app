// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get accept => 'ஏற்கவும்';

  @override
  String get account => 'கணக்கு';

  @override
  String get addPhotos => 'புகைப்படங்களைச் சேர்க்கவும்';

  @override
  String get addProperty => 'தங்குமிடத்தைச் சேர்க்கவும்';

  @override
  String get addRoom => 'அறையைச் சேர்க்கவும்';

  @override
  String get addSlot => 'நேர இடைவெளியைச் சேர்க்கவும்';

  @override
  String get addVideo => 'வீடியோவைச் சேர்க்கவும்';

  @override
  String get address => 'முகவரி';

  @override
  String get allBookings => 'அனைத்து முன்பதிவுகள்';

  @override
  String get appName => 'TravLuv';

  @override
  String get availableBalance => 'கிடைக்கும் இருப்பு';

  @override
  String get becomeHost => 'ஹோஸ்ட் ஆகுங்கள்';

  @override
  String get becomeHostMessage =>
      'இந்தக் கணக்கில் உங்கள் தங்குமிடத்தைப் பட்டியலிட்டு முன்பதிவுகளை நிர்வகிக்கலாம்.';

  @override
  String get becomeHostTitle => 'ஹோஸ்டிங்கைத் தொடங்கவா?';

  @override
  String get biometricLock => 'பயோமெட்ரிக் பூட்டு';

  @override
  String get biometricLockMessage =>
      'ஆப்ஸ் தொடங்கும்போது கைரேகை, முகம் அல்லது சாதன PIN கேட்கவும்';

  @override
  String bookedCount(int count) {
    return '$count முன்பதிவு செய்யப்பட்டது';
  }

  @override
  String get booking => 'முன்பதிவு';

  @override
  String get bookingCancelled => 'முன்பதிவு ரத்து செய்யப்பட்டது';

  @override
  String bookingReference(String value) {
    return 'முன்பதிவு எண்: $value';
  }

  @override
  String get bookingRequests => 'முன்பதிவு கோரிக்கைகள்';

  @override
  String get bookings => 'முன்பதிவுகள்';

  @override
  String get calendar => 'நாட்காட்டி';

  @override
  String get cancelBooking => 'முன்பதிவை ரத்துசெய்';

  @override
  String cancelBookingMessage(String refund, String fee) {
    return 'உங்களுக்கு $refund திரும்பக் கிடைக்கும். ரத்து கட்டணம் $fee.';
  }

  @override
  String get cancelBookingTitle => 'இந்த முன்பதிவை ரத்துசெய்யவா?';

  @override
  String get changePhoto => 'படத்தை மாற்றவும்';

  @override
  String get checkStatus => 'நிலையைச் சரிபார்க்கவும்';

  @override
  String get checkout => 'உறுதிசெய்து செலுத்தவும்';

  @override
  String get city => 'நகரம்';

  @override
  String get clear => 'அழி';

  @override
  String get closed => 'முன்பதிவு இல்லை';

  @override
  String get completePayment => 'கட்டணத்தை நிறைவுசெய்யவும்';

  @override
  String get country => 'நாடு';

  @override
  String get currency => 'நாணயம்';

  @override
  String currentPrice(String value) {
    return 'தற்போதைய விலை: $value';
  }

  @override
  String get date => 'தேதி';

  @override
  String get dates => 'தேதிகள்';

  @override
  String get decline => 'நிராகரி';

  @override
  String decrease(String value) {
    return '$value குறைக்கவும்';
  }

  @override
  String get delete => 'நீக்கு';

  @override
  String get description => 'விளக்கம்';

  @override
  String get destinations => 'இடங்கள்';

  @override
  String get done => 'முடிந்தது';

  @override
  String get earnings => 'வருவாய்';

  @override
  String get editProperty => 'விவரங்களைத் திருத்தவும்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get emailInvalid => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்';

  @override
  String get errorConflict =>
      'இது இப்போது கிடைக்கவில்லை. புதிய விவரங்களைப் பார்த்து மீண்டும் முயலவும்.';

  @override
  String get errorFileTooLarge => 'இந்தக் கோப்பு மிகப் பெரியது.';

  @override
  String get errorForbidden => 'இதற்கான அணுகல் உங்களுக்கு இல்லை.';

  @override
  String get errorInvalidCredentials => 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறானது.';

  @override
  String get errorLocationDisabled =>
      'இருப்பிடச் சேவைகளை இயக்கி மீண்டும் முயலவும்.';

  @override
  String get errorNotFound => 'இதைக் கண்டறிய முடியவில்லை.';

  @override
  String get errorOffline =>
      'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள். இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String get errorPermission => 'இதற்கு உங்கள் அனுமதி தேவை.';

  @override
  String get errorTimeout => 'அதிக நேரம் எடுக்கிறது. மீண்டும் முயலவும்.';

  @override
  String get errorUnauthorized => 'மீண்டும் உள்நுழையவும்.';

  @override
  String get errorUnexpected => 'ஏதோ தவறு ஏற்பட்டது. மீண்டும் முயலவும்.';

  @override
  String get errorUnsupportedFile => 'இந்தக் கோப்பு வகை ஆதரிக்கப்படவில்லை.';

  @override
  String get errorValidation => 'விவரங்களைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String expectedBy(String value) {
    return '$valueக்குள் எதிர்பார்க்கலாம்';
  }

  @override
  String get experiences => 'அனுபவங்கள்';

  @override
  String get exploreStays => 'தங்குமிடங்களைப் பார்க்கவும்';

  @override
  String get featuredStays => 'சிறப்புத் தங்குமிடங்கள்';

  @override
  String get fieldRequired => 'இந்தப் புலம் தேவை';

  @override
  String get fullName => 'முழுப் பெயர்';

  @override
  String get getStarted => 'தொடங்கவும்';

  @override
  String get goBack => 'பின்செல்';

  @override
  String get goHome => 'முகப்புக்குச் செல்';

  @override
  String guestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விருந்தினர்கள்',
      one: '1 விருந்தினர்',
    );
    return '$_temp0';
  }

  @override
  String get guestMessage =>
      'முன்பதிவு செய்ய, பிடித்தவற்றைச் சேமிக்க, பயணங்களைப் பார்க்க உள்நுழையவும்.';

  @override
  String get guestTitle => 'TravLuvக்கு வரவேற்கிறோம்';

  @override
  String get guests => 'விருந்தினர்கள்';

  @override
  String get haveAccount => 'என்னிடம் ஏற்கனவே கணக்கு உள்ளது';

  @override
  String get hidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get home => 'முகப்பு';

  @override
  String get hostDashboard => 'டாஷ்போர்டு';

  @override
  String hostedBy(String value) {
    return 'ஹோஸ்ட்: $value';
  }

  @override
  String get hourly => 'மணிநேரம்';

  @override
  String get hourlySlots => 'மணிநேர இடைவெளிகள்';

  @override
  String get hourlyStays => 'மணிநேரத் தங்கல்';

  @override
  String get hourlyStaysMessage =>
      'இன்றே 3 முதல் 6 மணி நேரத்திற்கு அறை பதிவு செய்யுங்கள்';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மணிநேரம்',
      one: '1 மணிநேரம்',
    );
    return '$_temp0';
  }

  @override
  String increase(String value) {
    return '$value அதிகரிக்கவும்';
  }

  @override
  String get language => 'மொழி';

  @override
  String get listingDraft => 'வரைவு';

  @override
  String get listingInReview => 'மதிப்பாய்வில்';

  @override
  String get listingLive => 'செயலில்';

  @override
  String get listingPaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get localFood => 'உள்ளூர் உணவு';

  @override
  String get manageProperty => 'தங்குமிடத்தை நிர்வகி';

  @override
  String get monthEarnings => 'இந்த மாத வருவாய்';

  @override
  String get myProperties => 'தங்குமிடங்கள்';

  @override
  String get nearbyStays => 'அருகிலுள்ள தங்குமிடங்கள்';

  @override
  String get needAccount => 'கணக்கை உருவாக்கவும்';

  @override
  String get newListing => 'புதியது';

  @override
  String get nextMonth => 'அடுத்த மாதம்';

  @override
  String nightlyPriceIn(String value) {
    return 'ஓர் இரவுக்கான விலை ($value)';
  }

  @override
  String get noBookings => 'இன்னும் முன்பதிவுகள் இல்லை';

  @override
  String get noNotifications => 'இன்னும் அறிவிப்புகள் இல்லை';

  @override
  String get noPayouts => 'இன்னும் பணம் வழங்கப்படவில்லை';

  @override
  String get noPropertiesTitle => 'உங்களிடம் இன்னும் தங்குமிடங்கள் இல்லை';

  @override
  String get noResults => 'எதுவும் கிடைக்கவில்லை';

  @override
  String get noReviews => 'இன்னும் மதிப்புரைகள் இல்லை';

  @override
  String get noRooms => 'இந்தத் தேதிகளில் அறைகள் இல்லை';

  @override
  String get noSavedMessage => 'இதயக் குறியைத் தட்டி இங்கே சேமிக்கவும்.';

  @override
  String get noSavedTitle => 'சேமித்த தங்குமிடங்கள் இல்லை';

  @override
  String get noSlots => 'நேர இடைவெளிகள் இல்லை';

  @override
  String get noStaysMessage =>
      'வேறு தேதிகளை முயலவும் அல்லது வடிகட்டியை நீக்கவும்.';

  @override
  String get noStaysTitle => 'தங்குமிடங்கள் கிடைக்கவில்லை';

  @override
  String get noTripsMessage => 'உங்கள் முன்பதிவுகள் இங்கே தோன்றும்.';

  @override
  String get noTripsTitle => 'இன்னும் பயணங்கள் இல்லை';

  @override
  String get notifications => 'அறிவிப்புகள்';

  @override
  String get notifyMe => 'முன்பதிவு அறிவிப்புகளைப் பெறவும்';

  @override
  String get occupancy => 'நிரம்பிய அளவு';

  @override
  String get offlineBanner => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get onboardingMessage =>
      'வீடுகள், ஹோட்டல்கள், மணிநேர அறைகள், உள்ளூர் உணவு, அனுபவங்கள் ஒரே இடத்தில்.';

  @override
  String get onboardingTitle => 'உங்களுக்குப் பிடித்த இடத்தைக் கண்டறியுங்கள்';

  @override
  String get openInMaps => 'வரைபடத்தில் திற';

  @override
  String get openSettings => 'அமைப்புகளைத் திற';

  @override
  String get overnight => 'இரவுத் தங்கல்';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String passwordTooShort(int count) {
    return 'குறைந்தது $count எழுத்துகளைப் பயன்படுத்தவும்';
  }

  @override
  String get past => 'முந்தையவை';

  @override
  String get payAgain => 'மீண்டும் பணம் செலுத்தவும்';

  @override
  String payAmount(String value) {
    return '$value செலுத்தவும்';
  }

  @override
  String get paymentCancelledMessage =>
      'பணம் செலுத்தியது உறுதிசெய்யப்படவில்லை. உங்கள் முன்பதிவிலிருந்து மீண்டும் முயலலாம்.';

  @override
  String get paymentCancelledTitle => 'கட்டணம் ரத்து செய்யப்பட்டது';

  @override
  String get paymentFailedMessage =>
      'கட்டணம் செல்லவில்லை. மீண்டும் முயலவும் அல்லது வேறு முறையைப் பயன்படுத்தவும்.';

  @override
  String get paymentFailedTitle => 'கட்டணம் தோல்வியடைந்தது';

  @override
  String get paymentPaidMessage => 'உங்கள் கட்டணம் கிடைத்தது.';

  @override
  String get paymentPaidTitle => 'கட்டணம் வெற்றி';

  @override
  String get paymentProcessingMessage =>
      'கட்டண நிறுவனத்துடன் உறுதிசெய்கிறோம். மீண்டும் பணம் செலுத்த வேண்டாம்.';

  @override
  String get paymentProcessingTitle => 'கட்டணத்தை உறுதிசெய்கிறோம்';

  @override
  String get paymentsUnavailable => 'ஆன்லைன் கட்டணம் இப்போது கிடைக்கவில்லை.';

  @override
  String get payoutAccount => 'பணம் பெறும் கணக்கு';

  @override
  String get payoutAccountMissing => 'அமைக்கப்படவில்லை';

  @override
  String get payoutFailed => 'தோல்வி';

  @override
  String get payoutPaid => 'செலுத்தப்பட்டது';

  @override
  String get payoutScheduled => 'திட்டமிடப்பட்டது';

  @override
  String get payouts => 'பணம் வழங்கல்கள்';

  @override
  String get pendingBalance => 'நிலுவையில்';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count படங்கள்',
      one: '1 படம்',
      zero: 'புகைப்படம் எடுக்கவும்',
    );
    return '$_temp0';
  }

  @override
  String photoOf(int index, int count) {
    return 'படம் $index / $count';
  }

  @override
  String get playVideo => 'வீடியோவை இயக்கு';

  @override
  String get popularDestinations => 'பிரபலமான இடங்கள்';

  @override
  String get previousMonth => 'முந்தைய மாதம்';

  @override
  String priceFrom(String value) {
    return '$value முதல்';
  }

  @override
  String get priceInvalid => 'சரியான விலையை உள்ளிடவும்';

  @override
  String pricePerNight(String value) {
    return 'ஓர் இரவுக்கு $value';
  }

  @override
  String get propertyName => 'தங்குமிடத்தின் பெயர்';

  @override
  String get propertyType => 'தங்குமிட வகை';

  @override
  String get recentlyViewed => 'சமீபத்தில் பார்த்தவை';

  @override
  String get refundFailed => 'பணம் திரும்பவில்லை. உதவியைத் தொடர்புகொள்ளவும்.';

  @override
  String refundOf(String value) {
    return '$value பணம் திரும்பப்பெறுதல்';
  }

  @override
  String get register => 'கணக்கை உருவாக்கு';

  @override
  String get registerTitle => 'உங்கள் கணக்கை உருவாக்கவும்';

  @override
  String get removeSaved => 'விருப்பப்பட்டியலிலிருந்து நீக்கு';

  @override
  String get reserve => 'முன்பதிவு செய்';

  @override
  String get retry => 'மீண்டும் முயல்க';

  @override
  String get reviewComment => 'உங்கள் தங்கலைப் பற்றிப் பகிரவும்';

  @override
  String get reviewRequests => 'கோரிக்கைகளைப் பார்க்கவும்';

  @override
  String get reviewThanks => 'உங்கள் மதிப்புரைக்கு நன்றி';

  @override
  String get reviews => 'மதிப்புரைகள்';

  @override
  String roomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அறைகள்',
      one: '1 அறை',
    );
    return '$_temp0';
  }

  @override
  String get roomName => 'அறையின் பெயர்';

  @override
  String get rooms => 'அறைகள்';

  @override
  String roomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மீதம்',
      zero: 'முடிந்துவிட்டது',
    );
    return '$_temp0';
  }

  @override
  String get save => 'சேமி';

  @override
  String get search => 'தேடல்';

  @override
  String get searchDestination => 'இடங்களைத் தேடவும்';

  @override
  String get searchHint => 'நகரம், பகுதி அல்லது தங்குமிடம்';

  @override
  String get seeAll => 'அனைத்தும்';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get share => 'பகிர்';

  @override
  String get showPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get showRoute => 'வழியைக் காட்டு';

  @override
  String get signIn => 'உள்நுழை';

  @override
  String get signInTitle => 'மீண்டும் வரவேற்கிறோம்';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get slotInvalid =>
      'இடைவெளி 3 முதல் 6 மணி நேரம் இருக்க வேண்டும், நள்ளிரவுக்குள் முடிய வேண்டும்.';

  @override
  String get slotOverlap => 'இது மற்றொரு இடைவெளியுடன் மோதுகிறது.';

  @override
  String slotPriceIn(String value) {
    return 'இடைவெளி விலை ($value)';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நட்சத்திரங்கள்',
      one: '1 நட்சத்திரம்',
    );
    return '$_temp0';
  }

  @override
  String get startTime => 'தொடக்க நேரம்';

  @override
  String get statusCancelled => 'ரத்து செய்யப்பட்டது';

  @override
  String get statusCompleted => 'நிறைவடைந்தது';

  @override
  String get statusConfirmed => 'உறுதிசெய்யப்பட்டது';

  @override
  String get statusDeclined => 'நிராகரிக்கப்பட்டது';

  @override
  String get statusExpired => 'காலாவதியானது';

  @override
  String get statusPendingHost => 'ஹோஸ்டுக்காகக் காத்திருக்கிறது';

  @override
  String get statusPendingPayment => 'கட்டணம் தேவை';

  @override
  String get statusProcessing => 'செயலாக்கத்தில்';

  @override
  String stayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தங்குமிடங்கள்',
      one: '1 தங்குமிடம்',
    );
    return '$_temp0';
  }

  @override
  String get stays => 'தங்குமிடங்கள்';

  @override
  String get submit => 'சமர்ப்பி';

  @override
  String get submitDocument =>
      'ஆதாரத்தைப் பதிவேற்றி மதிப்பாய்வுக்கு அனுப்பவும்';

  @override
  String get switchToHost => 'ஹோஸ்ட் முறைக்கு மாறு';

  @override
  String get switchToTraveller => 'பயணி முறைக்கு மாறு';

  @override
  String get takePhotos => 'புகைப்படம் எடுக்கவும்';

  @override
  String get theme => 'தீம்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get themeLight => 'ஒளி';

  @override
  String get themeSystem => 'சாதனத்தைப் போல';

  @override
  String get timezone => 'நேர மண்டலம்';

  @override
  String get total => 'மொத்தம்';

  @override
  String get trips => 'பயணங்கள்';

  @override
  String get typeApartment => 'அடுக்குமாடி';

  @override
  String get typeHomestay => 'ஹோம்ஸ்டே';

  @override
  String get typeHostel => 'விடுதி';

  @override
  String get typeHotel => 'ஹோட்டல்';

  @override
  String get typeOther => 'மற்றவை';

  @override
  String get typeResort => 'ரிசார்ட்';

  @override
  String get typeVilla => 'வில்லா';

  @override
  String get unlock => 'திற';

  @override
  String get unlockTitle => 'TravLuvஐத் திறக்கவும்';

  @override
  String get upcoming => 'வரவிருப்பவை';

  @override
  String version(String value) {
    return 'பதிப்பு $value';
  }

  @override
  String get videoAdded => 'வீடியோ சேர்க்கப்பட்டது';

  @override
  String get viewBooking => 'முன்பதிவைப் பார்க்கவும்';

  @override
  String get viewStay => 'தங்குமிடத்தைப் பார்க்கவும்';

  @override
  String get wishlist => 'விருப்பப்பட்டியல்';

  @override
  String get writeReview => 'மதிப்புரை எழுதவும்';
}
