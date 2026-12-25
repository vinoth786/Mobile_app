// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get accept => 'സ്വീകരിക്കുക';

  @override
  String get account => 'അക്കൗണ്ട്';

  @override
  String get addPhotos => 'ഫോട്ടോകൾ ചേർക്കുക';

  @override
  String get addProperty => 'പ്രോപ്പർട്ടി ചേർക്കുക';

  @override
  String get addRoom => 'മുറി ചേർക്കുക';

  @override
  String get addSlot => 'സമയ സ്ലോട്ട് ചേർക്കുക';

  @override
  String get addVideo => 'വീഡിയോ ചേർക്കുക';

  @override
  String get address => 'വിലാസം';

  @override
  String get allBookings => 'എല്ലാ ബുക്കിംഗുകളും';

  @override
  String get appName => 'TravLuv';

  @override
  String get availableBalance => 'ലഭ്യമായ ബാലൻസ്';

  @override
  String get becomeHost => 'ഹോസ്റ്റ് ആകുക';

  @override
  String get becomeHostMessage =>
      'ഈ അക്കൗണ്ടിൽ നിങ്ങളുടെ പ്രോപ്പർട്ടി ലിസ്റ്റ് ചെയ്ത് ബുക്കിംഗുകൾ നിയന്ത്രിക്കാം.';

  @override
  String get becomeHostTitle => 'ഹോസ്റ്റിംഗ് തുടങ്ങണോ?';

  @override
  String get biometricLock => 'ബയോമെട്രിക് ലോക്ക്';

  @override
  String get biometricLockMessage =>
      'ആപ്പ് തുറക്കുമ്പോൾ വിരലടയാളം, മുഖം അല്ലെങ്കിൽ ഉപകരണ പിൻ ചോദിക്കുക';

  @override
  String bookedCount(int count) {
    return '$count ബുക്ക് ചെയ്തു';
  }

  @override
  String get booking => 'ബുക്കിംഗ്';

  @override
  String get bookingCancelled => 'ബുക്കിംഗ് റദ്ദാക്കി';

  @override
  String bookingReference(String value) {
    return 'ബുക്കിംഗ് നമ്പർ: $value';
  }

  @override
  String get bookingRequests => 'ബുക്കിംഗ് അഭ്യർത്ഥനകൾ';

  @override
  String get bookings => 'ബുക്കിംഗുകൾ';

  @override
  String get calendar => 'കലണ്ടർ';

  @override
  String get cancelBooking => 'ബുക്കിംഗ് റദ്ദാക്കുക';

  @override
  String cancelBookingMessage(String refund, String fee) {
    return 'നിങ്ങൾക്ക് $refund തിരികെ ലഭിക്കും. റദ്ദാക്കൽ ഫീസ് $fee.';
  }

  @override
  String get cancelBookingTitle => 'ഈ ബുക്കിംഗ് റദ്ദാക്കണോ?';

  @override
  String get changePhoto => 'ഫോട്ടോ മാറ്റുക';

  @override
  String get checkStatus => 'നില പരിശോധിക്കുക';

  @override
  String get checkout => 'സ്ഥിരീകരിച്ച് പണമടയ്ക്കുക';

  @override
  String get city => 'നഗരം';

  @override
  String get clear => 'മായ്ക്കുക';

  @override
  String get closed => 'ബുക്കിംഗ് ഇല്ല';

  @override
  String get completePayment => 'പേയ്‌മെന്റ് പൂർത്തിയാക്കുക';

  @override
  String get country => 'രാജ്യം';

  @override
  String get currency => 'കറൻസി';

  @override
  String currentPrice(String value) {
    return 'നിലവിലെ വില: $value';
  }

  @override
  String get date => 'തീയതി';

  @override
  String get dates => 'തീയതികൾ';

  @override
  String get decline => 'നിരസിക്കുക';

  @override
  String decrease(String value) {
    return '$value കുറയ്ക്കുക';
  }

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String get description => 'വിവരണം';

  @override
  String get destinations => 'ലക്ഷ്യസ്ഥാനങ്ങൾ';

  @override
  String get done => 'പൂർത്തിയായി';

  @override
  String get earnings => 'വരുമാനം';

  @override
  String get editProperty => 'വിവരങ്ങൾ തിരുത്തുക';

  @override
  String get email => 'ഇമെയിൽ';

  @override
  String get emailInvalid => 'ശരിയായ ഇമെയിൽ വിലാസം നൽകുക';

  @override
  String get errorConflict =>
      'ഇത് ഇപ്പോൾ ലഭ്യമല്ല. പുതിയ വിവരങ്ങൾ നോക്കി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get errorFileTooLarge => 'ഈ ഫയൽ വളരെ വലുതാണ്.';

  @override
  String get errorForbidden => 'ഇതിന് നിങ്ങൾക്ക് അനുമതിയില്ല.';

  @override
  String get errorInvalidCredentials => 'ഇമെയിൽ അല്ലെങ്കിൽ പാസ്‌വേഡ് തെറ്റാണ്.';

  @override
  String get errorLocationDisabled =>
      'ലൊക്കേഷൻ സേവനം ഓണാക്കി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get errorNotFound => 'ഇത് കണ്ടെത്താനായില്ല.';

  @override
  String get errorOffline =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get errorPermission => 'ഇതിന് നിങ്ങളുടെ അനുമതി വേണം.';

  @override
  String get errorTimeout => 'ഏറെ സമയമെടുക്കുന്നു. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get errorUnauthorized => 'വീണ്ടും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get errorUnexpected => 'എന്തോ കുഴപ്പമുണ്ടായി. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get errorUnsupportedFile => 'ഈ ഫയൽ തരം പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get errorValidation => 'വിവരങ്ങൾ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String expectedBy(String value) {
    return '$value-നകം പ്രതീക്ഷിക്കാം';
  }

  @override
  String get experiences => 'അനുഭവങ്ങൾ';

  @override
  String get exploreStays => 'താമസസ്ഥലങ്ങൾ കാണുക';

  @override
  String get featuredStays => 'തിരഞ്ഞെടുത്ത താമസങ്ങൾ';

  @override
  String get fieldRequired => 'ഈ വിവരം ആവശ്യമാണ്';

  @override
  String get fullName => 'മുഴുവൻ പേര്';

  @override
  String get getStarted => 'തുടങ്ങുക';

  @override
  String get goBack => 'മടങ്ങുക';

  @override
  String get goHome => 'ഹോമിലേക്ക് പോകുക';

  @override
  String guestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അതിഥികൾ',
      one: '1 അതിഥി',
    );
    return '$_temp0';
  }

  @override
  String get guestMessage =>
      'ബുക്ക് ചെയ്യാനും പ്രിയപ്പെട്ടവ സൂക്ഷിക്കാനും യാത്രകൾ കാണാനും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get guestTitle => 'TravLuv-ലേക്ക് സ്വാഗതം';

  @override
  String get guests => 'അതിഥികൾ';

  @override
  String get haveAccount => 'എനിക്ക് അക്കൗണ്ട് ഉണ്ട്';

  @override
  String get hidePassword => 'പാസ്‌വേഡ് മറയ്ക്കുക';

  @override
  String get home => 'ഹോം';

  @override
  String get hostDashboard => 'ഡാഷ്‌ബോർഡ്';

  @override
  String hostedBy(String value) {
    return 'ഹോസ്റ്റ്: $value';
  }

  @override
  String get hourly => 'മണിക്കൂർ';

  @override
  String get hourlySlots => 'മണിക്കൂർ സ്ലോട്ടുകൾ';

  @override
  String get hourlyStays => 'മണിക്കൂർ താമസം';

  @override
  String get hourlyStaysMessage =>
      'ഇന്നുതന്നെ 3 മുതൽ 6 മണിക്കൂർ വരെ മുറി ബുക്ക് ചെയ്യാം';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മണിക്കൂർ',
      one: '1 മണിക്കൂർ',
    );
    return '$_temp0';
  }

  @override
  String increase(String value) {
    return '$value കൂട്ടുക';
  }

  @override
  String get language => 'ഭാഷ';

  @override
  String get listingDraft => 'ഡ്രാഫ്റ്റ്';

  @override
  String get listingInReview => 'പരിശോധനയിൽ';

  @override
  String get listingLive => 'സജീവം';

  @override
  String get listingPaused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get localFood => 'നാടൻ ഭക്ഷണം';

  @override
  String get manageProperty => 'പ്രോപ്പർട്ടി നിയന്ത്രിക്കുക';

  @override
  String get monthEarnings => 'ഈ മാസത്തെ വരുമാനം';

  @override
  String get myProperties => 'പ്രോപ്പർട്ടികൾ';

  @override
  String get nearbyStays => 'അടുത്തുള്ള താമസങ്ങൾ';

  @override
  String get needAccount => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get newListing => 'പുതിയത്';

  @override
  String get nextMonth => 'അടുത്ത മാസം';

  @override
  String nightlyPriceIn(String value) {
    return 'ഒരു രാത്രിയുടെ വില ($value)';
  }

  @override
  String get noBookings => 'ബുക്കിംഗുകൾ ഇല്ല';

  @override
  String get noNotifications => 'അറിയിപ്പുകൾ ഇല്ല';

  @override
  String get noPayouts => 'പേഔട്ടുകൾ ഇല്ല';

  @override
  String get noPropertiesTitle => 'നിങ്ങൾക്ക് പ്രോപ്പർട്ടികൾ ഇല്ല';

  @override
  String get noResults => 'ഒന്നും കണ്ടെത്തിയില്ല';

  @override
  String get noReviews => 'അവലോകനങ്ങൾ ഇല്ല';

  @override
  String get noRooms => 'ഈ തീയതികളിൽ മുറികളില്ല';

  @override
  String get noSavedMessage => 'ഇവിടെ സൂക്ഷിക്കാൻ ഹൃദയ ചിഹ്നം അമർത്തുക.';

  @override
  String get noSavedTitle => 'സൂക്ഷിച്ച താമസങ്ങൾ ഇല്ല';

  @override
  String get noSlots => 'സമയ സ്ലോട്ടുകൾ ഇല്ല';

  @override
  String get noStaysMessage =>
      'മറ്റു തീയതികൾ നോക്കുക അല്ലെങ്കിൽ ഫിൽട്ടർ നീക്കുക.';

  @override
  String get noStaysTitle => 'താമസങ്ങൾ കണ്ടെത്തിയില്ല';

  @override
  String get noTripsMessage => 'നിങ്ങളുടെ ബുക്കിംഗുകൾ ഇവിടെ കാണാം.';

  @override
  String get noTripsTitle => 'യാത്രകൾ ഇല്ല';

  @override
  String get notifications => 'അറിയിപ്പുകൾ';

  @override
  String get notifyMe => 'ബുക്കിംഗ് വിവരങ്ങൾ അറിയുക';

  @override
  String get occupancy => 'ഒക്യുപൻസി';

  @override
  String get offlineBanner => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get onboardingMessage =>
      'വീടുകൾ, ഹോട്ടലുകൾ, മണിക്കൂർ മുറികൾ, നാടൻ ഭക്ഷണം, അനുഭവങ്ങൾ ഒരിടത്ത്.';

  @override
  String get onboardingTitle => 'നിങ്ങൾക്ക് ഇഷ്ടപ്പെടുന്ന ഇടം കണ്ടെത്തൂ';

  @override
  String get openInMaps => 'മാപ്പിൽ തുറക്കുക';

  @override
  String get openSettings => 'ക്രമീകരണം തുറക്കുക';

  @override
  String get overnight => 'രാത്രി';

  @override
  String get password => 'പാസ്‌വേഡ്';

  @override
  String passwordTooShort(int count) {
    return 'കുറഞ്ഞത് $count അക്ഷരങ്ങൾ വേണം';
  }

  @override
  String get past => 'കഴിഞ്ഞവ';

  @override
  String get payAgain => 'വീണ്ടും പണമടയ്ക്കുക';

  @override
  String payAmount(String value) {
    return '$value അടയ്ക്കുക';
  }

  @override
  String get paymentCancelledMessage =>
      'പേയ്‌മെന്റ് സ്ഥിരീകരിച്ചിട്ടില്ല. ബുക്കിംഗിൽ നിന്ന് വീണ്ടും ശ്രമിക്കാം.';

  @override
  String get paymentCancelledTitle => 'പേയ്‌മെന്റ് റദ്ദാക്കി';

  @override
  String get paymentFailedMessage =>
      'പേയ്‌മെന്റ് നടന്നില്ല. വീണ്ടും ശ്രമിക്കുക അല്ലെങ്കിൽ മറ്റൊരു മാർഗം ഉപയോഗിക്കുക.';

  @override
  String get paymentFailedTitle => 'പേയ്‌മെന്റ് പരാജയപ്പെട്ടു';

  @override
  String get paymentPaidMessage => 'നിങ്ങളുടെ പേയ്‌മെന്റ് ലഭിച്ചു.';

  @override
  String get paymentPaidTitle => 'പേയ്‌മെന്റ് വിജയിച്ചു';

  @override
  String get paymentProcessingMessage =>
      'പേയ്‌മെന്റ് ദാതാവുമായി സ്ഥിരീകരിക്കുന്നു. വീണ്ടും പണമടയ്ക്കരുത്.';

  @override
  String get paymentProcessingTitle => 'പേയ്‌മെന്റ് സ്ഥിരീകരിക്കുന്നു';

  @override
  String get paymentsUnavailable => 'ഓൺലൈൻ പേയ്‌മെന്റ് ഇപ്പോൾ ലഭ്യമല്ല.';

  @override
  String get payoutAccount => 'പേഔട്ട് അക്കൗണ്ട്';

  @override
  String get payoutAccountMissing => 'സജ്ജീകരിച്ചിട്ടില്ല';

  @override
  String get payoutFailed => 'പരാജയപ്പെട്ടു';

  @override
  String get payoutPaid => 'നൽകി';

  @override
  String get payoutScheduled => 'ഷെഡ്യൂൾ ചെയ്തു';

  @override
  String get payouts => 'പേഔട്ടുകൾ';

  @override
  String get pendingBalance => 'ബാക്കിയുള്ളത്';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഫോട്ടോകൾ',
      one: '1 ഫോട്ടോ',
      zero: 'ഫോട്ടോ എടുക്കുക',
    );
    return '$_temp0';
  }

  @override
  String photoOf(int index, int count) {
    return 'ഫോട്ടോ $index / $count';
  }

  @override
  String get playVideo => 'വീഡിയോ പ്ലേ ചെയ്യുക';

  @override
  String get popularDestinations => 'ജനപ്രിയ സ്ഥലങ്ങൾ';

  @override
  String get previousMonth => 'കഴിഞ്ഞ മാസം';

  @override
  String priceFrom(String value) {
    return '$value മുതൽ';
  }

  @override
  String get priceInvalid => 'ശരിയായ വില നൽകുക';

  @override
  String pricePerNight(String value) {
    return 'രാത്രിക്ക് $value';
  }

  @override
  String get propertyName => 'പ്രോപ്പർട്ടിയുടെ പേര്';

  @override
  String get propertyType => 'പ്രോപ്പർട്ടി തരം';

  @override
  String get recentlyViewed => 'അടുത്തിടെ കണ്ടവ';

  @override
  String get refundFailed => 'റീഫണ്ട് പരാജയപ്പെട്ടു. സഹായത്തിന് ബന്ധപ്പെടുക.';

  @override
  String refundOf(String value) {
    return '$value റീഫണ്ട്';
  }

  @override
  String get register => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get registerTitle => 'നിങ്ങളുടെ അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get removeSaved => 'വിഷ്‌ലിസ്റ്റിൽ നിന്ന് നീക്കുക';

  @override
  String get reserve => 'ബുക്ക് ചെയ്യുക';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get reviewComment => 'നിങ്ങളുടെ താമസത്തെക്കുറിച്ച് പറയുക';

  @override
  String get reviewRequests => 'അഭ്യർത്ഥനകൾ കാണുക';

  @override
  String get reviewThanks => 'നിങ്ങളുടെ അവലോകനത്തിന് നന്ദി';

  @override
  String get reviews => 'അവലോകനങ്ങൾ';

  @override
  String roomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മുറികൾ',
      one: '1 മുറി',
    );
    return '$_temp0';
  }

  @override
  String get roomName => 'മുറിയുടെ പേര്';

  @override
  String get rooms => 'മുറികൾ';

  @override
  String roomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ബാക്കി',
      zero: 'ലഭ്യമല്ല',
    );
    return '$_temp0';
  }

  @override
  String get save => 'സൂക്ഷിക്കുക';

  @override
  String get search => 'തിരയുക';

  @override
  String get searchDestination => 'സ്ഥലങ്ങൾ തിരയുക';

  @override
  String get searchHint => 'നഗരം, പ്രദേശം അല്ലെങ്കിൽ പ്രോപ്പർട്ടി';

  @override
  String get seeAll => 'എല്ലാം കാണുക';

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get share => 'പങ്കിടുക';

  @override
  String get showPassword => 'പാസ്‌വേഡ് കാണിക്കുക';

  @override
  String get showRoute => 'വഴി കാണിക്കുക';

  @override
  String get signIn => 'സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get signInTitle => 'വീണ്ടും സ്വാഗതം';

  @override
  String get signOut => 'സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get slotInvalid =>
      'സ്ലോട്ട് 3 മുതൽ 6 മണിക്കൂർ വരെയാകണം, അർദ്ധരാത്രിക്കകം തീരണം.';

  @override
  String get slotOverlap => 'ഇത് മറ്റൊരു സ്ലോട്ടുമായി കൂടിക്കലരുന്നു.';

  @override
  String slotPriceIn(String value) {
    return 'സ്ലോട്ട് വില ($value)';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നക്ഷത്രങ്ങൾ',
      one: '1 നക്ഷത്രം',
    );
    return '$_temp0';
  }

  @override
  String get startTime => 'തുടങ്ങുന്ന സമയം';

  @override
  String get statusCancelled => 'റദ്ദാക്കി';

  @override
  String get statusCompleted => 'പൂർത്തിയായി';

  @override
  String get statusConfirmed => 'സ്ഥിരീകരിച്ചു';

  @override
  String get statusDeclined => 'നിരസിച്ചു';

  @override
  String get statusExpired => 'കാലഹരണപ്പെട്ടു';

  @override
  String get statusPendingHost => 'ഹോസ്റ്റിനായി കാത്തിരിക്കുന്നു';

  @override
  String get statusPendingPayment => 'പേയ്‌മെന്റ് വേണം';

  @override
  String get statusProcessing => 'പ്രോസസ്സ് ചെയ്യുന്നു';

  @override
  String stayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count താമസങ്ങൾ',
      one: '1 താമസം',
    );
    return '$_temp0';
  }

  @override
  String get stays => 'താമസങ്ങൾ';

  @override
  String get submit => 'സമർപ്പിക്കുക';

  @override
  String get submitDocument => 'രേഖ അപ്‌ലോഡ് ചെയ്ത് പരിശോധനയ്ക്ക് അയയ്ക്കുക';

  @override
  String get switchToHost => 'ഹോസ്റ്റിലേക്ക് മാറുക';

  @override
  String get switchToTraveller => 'യാത്രക്കാരനിലേക്ക് മാറുക';

  @override
  String get takePhotos => 'ഫോട്ടോ എടുക്കുക';

  @override
  String get theme => 'തീം';

  @override
  String get themeDark => 'ഇരുണ്ടത്';

  @override
  String get themeLight => 'തെളിഞ്ഞത്';

  @override
  String get themeSystem => 'ഉപകരണം പോലെ';

  @override
  String get timezone => 'സമയ മേഖല';

  @override
  String get total => 'ആകെ';

  @override
  String get trips => 'യാത്രകൾ';

  @override
  String get typeApartment => 'അപ്പാർട്ട്മെന്റ്';

  @override
  String get typeHomestay => 'ഹോംസ്റ്റേ';

  @override
  String get typeHostel => 'ഹോസ്റ്റൽ';

  @override
  String get typeHotel => 'ഹോട്ടൽ';

  @override
  String get typeOther => 'മറ്റുള്ളവ';

  @override
  String get typeResort => 'റിസോർട്ട്';

  @override
  String get typeVilla => 'വില്ല';

  @override
  String get unlock => 'അൺലോക്ക് ചെയ്യുക';

  @override
  String get unlockTitle => 'TravLuv അൺലോക്ക് ചെയ്യുക';

  @override
  String get upcoming => 'വരാനിരിക്കുന്നവ';

  @override
  String version(String value) {
    return 'പതിപ്പ് $value';
  }

  @override
  String get videoAdded => 'വീഡിയോ ചേർത്തു';

  @override
  String get viewBooking => 'ബുക്കിംഗ് കാണുക';

  @override
  String get viewStay => 'താമസസ്ഥലം കാണുക';

  @override
  String get wishlist => 'വിഷ്‌ലിസ്റ്റ്';

  @override
  String get writeReview => 'അവലോകനം എഴുതുക';
}
