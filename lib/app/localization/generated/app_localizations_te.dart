// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get accept => 'అంగీకరించండి';

  @override
  String get account => 'ఖాతా';

  @override
  String get addPhotos => 'ఫోటోలు జోడించండి';

  @override
  String get addProperty => 'ప్రాపర్టీని జోడించండి';

  @override
  String get addRoom => 'గదిని జోడించండి';

  @override
  String get addSlot => 'సమయ స్లాట్ జోడించండి';

  @override
  String get addVideo => 'వీడియో జోడించండి';

  @override
  String get address => 'చిరునామా';

  @override
  String get allBookings => 'అన్ని బుకింగ్‌లు';

  @override
  String get appName => 'TravLuv';

  @override
  String get availableBalance => 'అందుబాటులో ఉన్న మొత్తం';

  @override
  String get becomeHost => 'హోస్ట్ అవ్వండి';

  @override
  String get becomeHostMessage =>
      'ఈ ఖాతాతోనే మీ ప్రాపర్టీని లిస్ట్ చేసి, బుకింగ్‌లను నిర్వహించండి.';

  @override
  String get becomeHostTitle => 'హోస్టింగ్ ప్రారంభించాలా?';

  @override
  String get biometricLock => 'బయోమెట్రిక్ లాక్';

  @override
  String get biometricLockMessage =>
      'యాప్ తెరిచినప్పుడు వేలిముద్ర, ముఖం లేదా పరికర పిన్ అడగండి';

  @override
  String bookedCount(int count) {
    return '$count బుక్ అయ్యాయి';
  }

  @override
  String get booking => 'బుకింగ్';

  @override
  String get bookingCancelled => 'బుకింగ్ రద్దయింది';

  @override
  String bookingReference(String value) {
    return 'బుకింగ్ సంఖ్య: $value';
  }

  @override
  String get bookingRequests => 'బుకింగ్ అభ్యర్థనలు';

  @override
  String get bookings => 'బుకింగ్‌లు';

  @override
  String get calendar => 'క్యాలెండర్';

  @override
  String get cancelBooking => 'బుకింగ్ రద్దు చేయండి';

  @override
  String cancelBookingMessage(String refund, String fee) {
    return 'మీకు $refund తిరిగి వస్తుంది. రద్దు రుసుము $fee.';
  }

  @override
  String get cancelBookingTitle => 'ఈ బుకింగ్ రద్దు చేయాలా?';

  @override
  String get changePhoto => 'ఫోటో మార్చండి';

  @override
  String get checkStatus => 'స్థితిని చూడండి';

  @override
  String get checkout => 'నిర్ధారించి చెల్లించండి';

  @override
  String get city => 'నగరం';

  @override
  String get clear => 'తొలగించండి';

  @override
  String get closed => 'బుకింగ్ మూసివేయబడింది';

  @override
  String get completePayment => 'చెల్లింపు పూర్తి చేయండి';

  @override
  String get country => 'దేశం';

  @override
  String get currency => 'కరెన్సీ';

  @override
  String currentPrice(String value) {
    return 'ప్రస్తుత ధర: $value';
  }

  @override
  String get date => 'తేదీ';

  @override
  String get dates => 'తేదీలు';

  @override
  String get decline => 'తిరస్కరించండి';

  @override
  String decrease(String value) {
    return '$value తగ్గించండి';
  }

  @override
  String get delete => 'తొలగించండి';

  @override
  String get description => 'వివరణ';

  @override
  String get destinations => 'గమ్యస్థానాలు';

  @override
  String get done => 'పూర్తయింది';

  @override
  String get earnings => 'సంపాదన';

  @override
  String get editProperty => 'వివరాలు సవరించండి';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get emailInvalid => 'సరైన ఇమెయిల్ చిరునామా ఇవ్వండి';

  @override
  String get errorConflict =>
      'ఇది ఇప్పుడు అందుబాటులో లేదు. కొత్త వివరాలు చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get errorFileTooLarge => 'ఈ ఫైల్ చాలా పెద్దది.';

  @override
  String get errorForbidden => 'దీనికి మీకు అనుమతి లేదు.';

  @override
  String get errorInvalidCredentials => 'ఇమెయిల్ లేదా పాస్‌వర్డ్ తప్పు.';

  @override
  String get errorLocationDisabled =>
      'లొకేషన్ సేవలు ఆన్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get errorNotFound => 'ఇది కనబడలేదు.';

  @override
  String get errorOffline =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు. కనెక్షన్ చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get errorPermission => 'దీనికి మీ అనుమతి కావాలి.';

  @override
  String get errorTimeout => 'చాలా సమయం పడుతోంది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get errorUnauthorized => 'దయచేసి మళ్లీ సైన్ ఇన్ చేయండి.';

  @override
  String get errorUnexpected => 'ఏదో తప్పు జరిగింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get errorUnsupportedFile => 'ఈ ఫైల్ రకానికి మద్దతు లేదు.';

  @override
  String get errorValidation => 'వివరాలు చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String expectedBy(String value) {
    return '$value లోపు రావచ్చు';
  }

  @override
  String get experiences => 'అనుభవాలు';

  @override
  String get exploreStays => 'బసలు చూడండి';

  @override
  String get featuredStays => 'ప్రత్యేక బసలు';

  @override
  String get fieldRequired => 'ఈ వివరం తప్పనిసరి';

  @override
  String get fullName => 'పూర్తి పేరు';

  @override
  String get getStarted => 'ప్రారంభించండి';

  @override
  String get goBack => 'వెనక్కి వెళ్లండి';

  @override
  String get goHome => 'హోమ్‌కు వెళ్లండి';

  @override
  String guestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అతిథులు',
      one: '1 అతిథి',
    );
    return '$_temp0';
  }

  @override
  String get guestMessage =>
      'బుక్ చేయడానికి, ఇష్టమైనవి సేవ్ చేయడానికి, ప్రయాణాలు చూడటానికి సైన్ ఇన్ చేయండి.';

  @override
  String get guestTitle => 'TravLuvకు స్వాగతం';

  @override
  String get guests => 'అతిథులు';

  @override
  String get haveAccount => 'నాకు ఇప్పటికే ఖాతా ఉంది';

  @override
  String get hidePassword => 'పాస్‌వర్డ్ దాచండి';

  @override
  String get home => 'హోమ్';

  @override
  String get hostDashboard => 'డాష్‌బోర్డ్';

  @override
  String hostedBy(String value) {
    return 'హోస్ట్: $value';
  }

  @override
  String get hourly => 'గంటల వారీ';

  @override
  String get hourlySlots => 'గంటల స్లాట్‌లు';

  @override
  String get hourlyStays => 'గంటల బస';

  @override
  String get hourlyStaysMessage => 'ఈరోజే 3 నుండి 6 గంటలకు గది బుక్ చేయండి';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count గంటలు',
      one: '1 గంట',
    );
    return '$_temp0';
  }

  @override
  String increase(String value) {
    return '$value పెంచండి';
  }

  @override
  String get language => 'భాష';

  @override
  String get listingDraft => 'డ్రాఫ్ట్';

  @override
  String get listingInReview => 'సమీక్షలో ఉంది';

  @override
  String get listingLive => 'లైవ్';

  @override
  String get listingPaused => 'పాజ్ చేయబడింది';

  @override
  String get localFood => 'స్థానిక ఆహారం';

  @override
  String get manageProperty => 'ప్రాపర్టీ నిర్వహణ';

  @override
  String get monthEarnings => 'ఈ నెల సంపాదన';

  @override
  String get myProperties => 'ప్రాపర్టీలు';

  @override
  String get nearbyStays => 'దగ్గరలోని బసలు';

  @override
  String get needAccount => 'ఖాతా తెరవండి';

  @override
  String get newListing => 'కొత్తది';

  @override
  String get nextMonth => 'వచ్చే నెల';

  @override
  String nightlyPriceIn(String value) {
    return 'ఒక రాత్రి ధర ($value)';
  }

  @override
  String get noBookings => 'ఇంకా బుకింగ్‌లు లేవు';

  @override
  String get noNotifications => 'ఇంకా నోటిఫికేషన్‌లు లేవు';

  @override
  String get noPayouts => 'ఇంకా చెల్లింపులు లేవు';

  @override
  String get noPropertiesTitle => 'మీకు ఇంకా ప్రాపర్టీలు లేవు';

  @override
  String get noResults => 'ఏమీ దొరకలేదు';

  @override
  String get noReviews => 'ఇంకా రివ్యూలు లేవు';

  @override
  String get noRooms => 'ఈ తేదీలకు గదులు లేవు';

  @override
  String get noSavedMessage => 'ఇక్కడ సేవ్ చేయడానికి హార్ట్‌ను నొక్కండి.';

  @override
  String get noSavedTitle => 'సేవ్ చేసిన బసలు లేవు';

  @override
  String get noSlots => 'సమయ స్లాట్‌లు లేవు';

  @override
  String get noStaysMessage =>
      'వేరే తేదీలు ప్రయత్నించండి లేదా ఫిల్టర్ తీసేయండి.';

  @override
  String get noStaysTitle => 'బసలు దొరకలేదు';

  @override
  String get noTripsMessage => 'మీ బుకింగ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get noTripsTitle => 'ఇంకా ప్రయాణాలు లేవు';

  @override
  String get notifications => 'నోటిఫికేషన్‌లు';

  @override
  String get notifyMe => 'బుకింగ్ సమాచారం పొందండి';

  @override
  String get occupancy => 'ఆక్యుపెన్సీ';

  @override
  String get offlineBanner => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get onboardingMessage =>
      'ఇళ్లు, హోటళ్లు, గంటల గదులు, స్థానిక ఆహారం, అనుభవాలు ఒకే చోట.';

  @override
  String get onboardingTitle => 'మీకు నచ్చే చోటు కనుగొనండి';

  @override
  String get openInMaps => 'మ్యాప్స్‌లో తెరవండి';

  @override
  String get openSettings => 'సెట్టింగ్‌లు తెరవండి';

  @override
  String get overnight => 'రాత్రి బస';

  @override
  String get password => 'పాస్‌వర్డ్';

  @override
  String passwordTooShort(int count) {
    return 'కనీసం $count అక్షరాలు వాడండి';
  }

  @override
  String get past => 'గతం';

  @override
  String get payAgain => 'మళ్లీ చెల్లించండి';

  @override
  String payAmount(String value) {
    return '$value చెల్లించండి';
  }

  @override
  String get paymentCancelledMessage =>
      'చెల్లింపు నిర్ధారణ కాలేదు. మీ బుకింగ్ నుండి మళ్లీ ప్రయత్నించవచ్చు.';

  @override
  String get paymentCancelledTitle => 'చెల్లింపు రద్దయింది';

  @override
  String get paymentFailedMessage =>
      'చెల్లింపు జరగలేదు. మళ్లీ ప్రయత్నించండి లేదా వేరే పద్ధతి వాడండి.';

  @override
  String get paymentFailedTitle => 'చెల్లింపు విఫలమైంది';

  @override
  String get paymentPaidMessage => 'మీ చెల్లింపు అందింది.';

  @override
  String get paymentPaidTitle => 'చెల్లింపు విజయవంతం';

  @override
  String get paymentProcessingMessage =>
      'చెల్లింపు సంస్థతో నిర్ధారిస్తున్నాం. దయచేసి మళ్లీ చెల్లించవద్దు.';

  @override
  String get paymentProcessingTitle => 'చెల్లింపు నిర్ధారిస్తున్నాం';

  @override
  String get paymentsUnavailable =>
      'ఆన్‌లైన్ చెల్లింపు ఇప్పుడు అందుబాటులో లేదు.';

  @override
  String get payoutAccount => 'చెల్లింపు ఖాతా';

  @override
  String get payoutAccountMissing => 'సెటప్ చేయలేదు';

  @override
  String get payoutFailed => 'విఫలం';

  @override
  String get payoutPaid => 'చెల్లించబడింది';

  @override
  String get payoutScheduled => 'షెడ్యూల్ అయింది';

  @override
  String get payouts => 'చెల్లింపులు';

  @override
  String get pendingBalance => 'పెండింగ్';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫోటోలు',
      one: '1 ఫోటో',
      zero: 'ఫోటోలు తీయండి',
    );
    return '$_temp0';
  }

  @override
  String photoOf(int index, int count) {
    return 'ఫోటో $index / $count';
  }

  @override
  String get playVideo => 'వీడియో ప్లే చేయండి';

  @override
  String get popularDestinations => 'ప్రముఖ గమ్యస్థానాలు';

  @override
  String get previousMonth => 'గత నెల';

  @override
  String priceFrom(String value) {
    return '$value నుండి';
  }

  @override
  String get priceInvalid => 'సరైన ధర ఇవ్వండి';

  @override
  String pricePerNight(String value) {
    return 'రాత్రికి $value';
  }

  @override
  String get propertyName => 'ప్రాపర్టీ పేరు';

  @override
  String get propertyType => 'ప్రాపర్టీ రకం';

  @override
  String get recentlyViewed => 'ఇటీవల చూసినవి';

  @override
  String get refundFailed => 'రీఫండ్ విఫలమైంది. సహాయాన్ని సంప్రదించండి.';

  @override
  String refundOf(String value) {
    return '$value రీఫండ్';
  }

  @override
  String get register => 'ఖాతా తెరవండి';

  @override
  String get registerTitle => 'మీ ఖాతా తెరవండి';

  @override
  String get removeSaved => 'విష్‌లిస్ట్ నుండి తీసేయండి';

  @override
  String get reserve => 'బుక్ చేయండి';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get reviewComment => 'మీ బస గురించి చెప్పండి';

  @override
  String get reviewRequests => 'అభ్యర్థనలు చూడండి';

  @override
  String get reviewThanks => 'మీ రివ్యూకు ధన్యవాదాలు';

  @override
  String get reviews => 'రివ్యూలు';

  @override
  String roomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count గదులు',
      one: '1 గది',
    );
    return '$_temp0';
  }

  @override
  String get roomName => 'గది పేరు';

  @override
  String get rooms => 'గదులు';

  @override
  String roomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మిగిలాయి',
      zero: 'అందుబాటులో లేవు',
    );
    return '$_temp0';
  }

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get search => 'వెతకండి';

  @override
  String get searchDestination => 'గమ్యస్థానాలు వెతకండి';

  @override
  String get searchHint => 'నగరం, ప్రాంతం లేదా ప్రాపర్టీ';

  @override
  String get seeAll => 'అన్నీ చూడండి';

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get share => 'షేర్ చేయండి';

  @override
  String get showPassword => 'పాస్‌వర్డ్ చూపండి';

  @override
  String get showRoute => 'మార్గం చూపండి';

  @override
  String get signIn => 'సైన్ ఇన్ చేయండి';

  @override
  String get signInTitle => 'తిరిగి స్వాగతం';

  @override
  String get signOut => 'సైన్ అవుట్ చేయండి';

  @override
  String get slotInvalid =>
      'స్లాట్ 3 నుండి 6 గంటలు ఉండాలి, అర్ధరాత్రి లోపు ముగియాలి.';

  @override
  String get slotOverlap => 'ఇది మరో స్లాట్‌తో కలుస్తోంది.';

  @override
  String slotPriceIn(String value) {
    return 'స్లాట్ ధర ($value)';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నక్షత్రాలు',
      one: '1 నక్షత్రం',
    );
    return '$_temp0';
  }

  @override
  String get startTime => 'ప్రారంభ సమయం';

  @override
  String get statusCancelled => 'రద్దయింది';

  @override
  String get statusCompleted => 'పూర్తయింది';

  @override
  String get statusConfirmed => 'నిర్ధారించబడింది';

  @override
  String get statusDeclined => 'తిరస్కరించబడింది';

  @override
  String get statusExpired => 'గడువు ముగిసింది';

  @override
  String get statusPendingHost => 'హోస్ట్ కోసం వేచి ఉంది';

  @override
  String get statusPendingPayment => 'చెల్లింపు అవసరం';

  @override
  String get statusProcessing => 'ప్రాసెస్ అవుతోంది';

  @override
  String stayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count బసలు',
      one: '1 బస',
    );
    return '$_temp0';
  }

  @override
  String get stays => 'బసలు';

  @override
  String get submit => 'సమర్పించండి';

  @override
  String get submitDocument => 'రుజువు అప్‌లోడ్ చేసి సమీక్షకు పంపండి';

  @override
  String get switchToHost => 'హోస్ట్‌కు మారండి';

  @override
  String get switchToTraveller => 'ప్రయాణికుడికి మారండి';

  @override
  String get takePhotos => 'ఫోటోలు తీయండి';

  @override
  String get theme => 'థీమ్';

  @override
  String get themeDark => 'డార్క్';

  @override
  String get themeLight => 'లైట్';

  @override
  String get themeSystem => 'పరికరం లాగే';

  @override
  String get timezone => 'సమయ మండలం';

  @override
  String get total => 'మొత్తం';

  @override
  String get trips => 'ప్రయాణాలు';

  @override
  String get typeApartment => 'అపార్ట్‌మెంట్';

  @override
  String get typeHomestay => 'హోమ్‌స్టే';

  @override
  String get typeHostel => 'హాస్టల్';

  @override
  String get typeHotel => 'హోటల్';

  @override
  String get typeOther => 'ఇతర';

  @override
  String get typeResort => 'రిసార్ట్';

  @override
  String get typeVilla => 'విల్లా';

  @override
  String get unlock => 'అన్‌లాక్ చేయండి';

  @override
  String get unlockTitle => 'TravLuv అన్‌లాక్ చేయండి';

  @override
  String get upcoming => 'రాబోయేవి';

  @override
  String version(String value) {
    return 'వెర్షన్ $value';
  }

  @override
  String get videoAdded => 'వీడియో జోడించబడింది';

  @override
  String get viewBooking => 'బుకింగ్ చూడండి';

  @override
  String get viewStay => 'బస చూడండి';

  @override
  String get wishlist => 'విష్‌లిస్ట్';

  @override
  String get writeReview => 'రివ్యూ రాయండి';
}
