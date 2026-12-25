// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get accept => 'Accept';

  @override
  String get account => 'Account';

  @override
  String get addPhotos => 'Add photos';

  @override
  String get addProperty => 'Add property';

  @override
  String get addRoom => 'Add room';

  @override
  String get addSlot => 'Add time slot';

  @override
  String get addVideo => 'Add video';

  @override
  String get address => 'Address';

  @override
  String get allBookings => 'All bookings';

  @override
  String get appName => 'TravLuv';

  @override
  String get availableBalance => 'Available balance';

  @override
  String get becomeHost => 'Become a host';

  @override
  String get becomeHostMessage =>
      'List your property and manage bookings with this account.';

  @override
  String get becomeHostTitle => 'Start hosting?';

  @override
  String get biometricLock => 'Biometric lock';

  @override
  String get biometricLockMessage =>
      'Ask for fingerprint, face or device PIN when the app starts';

  @override
  String bookedCount(int count) {
    return '$count booked';
  }

  @override
  String get booking => 'Booking';

  @override
  String get bookingCancelled => 'Booking cancelled';

  @override
  String bookingReference(String value) {
    return 'Booking reference: $value';
  }

  @override
  String get bookingRequests => 'Booking requests';

  @override
  String get bookings => 'Bookings';

  @override
  String get calendar => 'Calendar';

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String cancelBookingMessage(String refund, String fee) {
    return 'You will get $refund back. The cancellation fee is $fee.';
  }

  @override
  String get cancelBookingTitle => 'Cancel this booking?';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get checkStatus => 'Check status';

  @override
  String get checkout => 'Confirm and pay';

  @override
  String get city => 'City';

  @override
  String get clear => 'Clear';

  @override
  String get closed => 'Closed for booking';

  @override
  String get completePayment => 'Complete payment';

  @override
  String get country => 'Country';

  @override
  String get currency => 'Currency';

  @override
  String currentPrice(String value) {
    return 'Current price: $value';
  }

  @override
  String get date => 'Date';

  @override
  String get dates => 'Dates';

  @override
  String get decline => 'Decline';

  @override
  String decrease(String value) {
    return 'Decrease $value';
  }

  @override
  String get delete => 'Delete';

  @override
  String get description => 'Description';

  @override
  String get destinations => 'Destinations';

  @override
  String get done => 'Done';

  @override
  String get earnings => 'Earnings';

  @override
  String get editProperty => 'Edit details';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get errorConflict =>
      'This is no longer available. Check the updated details and try again.';

  @override
  String get errorFileTooLarge => 'This file is too large.';

  @override
  String get errorForbidden => 'You do not have access to this.';

  @override
  String get errorInvalidCredentials => 'The email or password is incorrect.';

  @override
  String get errorLocationDisabled =>
      'Turn on location services and try again.';

  @override
  String get errorNotFound => 'We could not find this.';

  @override
  String get errorOffline =>
      'You are offline. Check your connection and try again.';

  @override
  String get errorPermission => 'TravLuv needs your permission for this.';

  @override
  String get errorTimeout => 'This is taking too long. Please try again.';

  @override
  String get errorUnauthorized => 'Please sign in again.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get errorUnsupportedFile => 'This file type is not supported.';

  @override
  String get errorValidation => 'Check the details and try again.';

  @override
  String expectedBy(String value) {
    return 'Expected by $value';
  }

  @override
  String get experiences => 'Experiences';

  @override
  String get exploreStays => 'Explore stays';

  @override
  String get featuredStays => 'Featured stays';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get fullName => 'Full name';

  @override
  String get getStarted => 'Get started';

  @override
  String get goBack => 'Go back';

  @override
  String get goHome => 'Go to home';

  @override
  String guestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guests',
      one: '1 guest',
    );
    return '$_temp0';
  }

  @override
  String get guestMessage =>
      'Sign in to book stays, save favourites and see your trips.';

  @override
  String get guestTitle => 'Welcome to TravLuv';

  @override
  String get guests => 'Guests';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get home => 'Home';

  @override
  String get hostDashboard => 'Dashboard';

  @override
  String hostedBy(String value) {
    return 'Hosted by $value';
  }

  @override
  String get hourly => 'Hourly';

  @override
  String get hourlySlots => 'Hourly slots';

  @override
  String get hourlyStays => 'Hourly stays';

  @override
  String get hourlyStaysMessage => 'Book a room for 3 to 6 hours, even today';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String increase(String value) {
    return 'Increase $value';
  }

  @override
  String get language => 'Language';

  @override
  String get listingDraft => 'Draft';

  @override
  String get listingInReview => 'In review';

  @override
  String get listingLive => 'Live';

  @override
  String get listingPaused => 'Paused';

  @override
  String get localFood => 'Local food';

  @override
  String get manageProperty => 'Manage property';

  @override
  String get monthEarnings => 'Earnings this month';

  @override
  String get myProperties => 'Properties';

  @override
  String get nearbyStays => 'Nearby stays';

  @override
  String get needAccount => 'Create an account';

  @override
  String get newListing => 'New';

  @override
  String get nextMonth => 'Next month';

  @override
  String nightlyPriceIn(String value) {
    return 'Price per night ($value)';
  }

  @override
  String get noBookings => 'No bookings yet';

  @override
  String get noNotifications => 'No notifications yet';

  @override
  String get noPayouts => 'No payouts yet';

  @override
  String get noPropertiesTitle => 'You have no properties yet';

  @override
  String get noResults => 'Nothing found';

  @override
  String get noReviews => 'No reviews yet';

  @override
  String get noRooms => 'No rooms for these dates';

  @override
  String get noSavedMessage => 'Tap the heart on a stay to save it here.';

  @override
  String get noSavedTitle => 'No saved stays yet';

  @override
  String get noSlots => 'No time slots available';

  @override
  String get noStaysMessage => 'Try other dates or remove a filter.';

  @override
  String get noStaysTitle => 'No stays found';

  @override
  String get noTripsMessage => 'Your bookings will appear here.';

  @override
  String get noTripsTitle => 'No trips yet';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifyMe => 'Get booking updates';

  @override
  String get occupancy => 'Occupancy';

  @override
  String get offlineBanner => 'You are offline';

  @override
  String get onboardingMessage =>
      'Homes, hotels, hourly rooms, local food and experiences in one place.';

  @override
  String get onboardingTitle => 'Find a place you will love';

  @override
  String get openInMaps => 'Open in Maps';

  @override
  String get openSettings => 'Open settings';

  @override
  String get overnight => 'Overnight';

  @override
  String get password => 'Password';

  @override
  String passwordTooShort(int count) {
    return 'Use at least $count characters';
  }

  @override
  String get past => 'Past';

  @override
  String get payAgain => 'Try payment again';

  @override
  String payAmount(String value) {
    return 'Pay $value';
  }

  @override
  String get paymentCancelledMessage =>
      'No payment was confirmed. You can try again from your booking.';

  @override
  String get paymentCancelledTitle => 'Payment cancelled';

  @override
  String get paymentFailedMessage =>
      'The payment did not go through. Try again or use another method.';

  @override
  String get paymentFailedTitle => 'Payment failed';

  @override
  String get paymentPaidMessage => 'We received your payment.';

  @override
  String get paymentPaidTitle => 'Payment successful';

  @override
  String get paymentProcessingMessage =>
      'We are confirming it with the payment provider. Please do not pay again.';

  @override
  String get paymentProcessingTitle => 'Confirming your payment';

  @override
  String get paymentsUnavailable =>
      'Online payment is not available right now.';

  @override
  String get payoutAccount => 'Payout account';

  @override
  String get payoutAccountMissing => 'Not set up';

  @override
  String get payoutFailed => 'Failed';

  @override
  String get payoutPaid => 'Paid';

  @override
  String get payoutScheduled => 'Scheduled';

  @override
  String get payouts => 'Payouts';

  @override
  String get pendingBalance => 'Pending';

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
      zero: 'Take photos',
    );
    return '$_temp0';
  }

  @override
  String photoOf(int index, int count) {
    return 'Photo $index of $count';
  }

  @override
  String get playVideo => 'Play video';

  @override
  String get popularDestinations => 'Popular destinations';

  @override
  String get previousMonth => 'Previous month';

  @override
  String priceFrom(String value) {
    return 'From $value';
  }

  @override
  String get priceInvalid => 'Enter a valid price';

  @override
  String pricePerNight(String value) {
    return '$value per night';
  }

  @override
  String get propertyName => 'Property name';

  @override
  String get propertyType => 'Property type';

  @override
  String get recentlyViewed => 'Recently viewed';

  @override
  String get refundFailed => 'Refund failed. Please contact support.';

  @override
  String refundOf(String value) {
    return 'Refund of $value';
  }

  @override
  String get register => 'Create account';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get removeSaved => 'Remove from wishlist';

  @override
  String get reserve => 'Reserve';

  @override
  String get retry => 'Try again';

  @override
  String get reviewComment => 'Tell others about your stay';

  @override
  String get reviewRequests => 'Review requests';

  @override
  String get reviewThanks => 'Thank you for your review';

  @override
  String get reviews => 'Reviews';

  @override
  String roomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms',
      one: '1 room',
    );
    return '$_temp0';
  }

  @override
  String get roomName => 'Room name';

  @override
  String get rooms => 'Rooms';

  @override
  String roomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count left',
      one: '1 left',
      zero: 'Sold out',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Save';

  @override
  String get search => 'Search';

  @override
  String get searchDestination => 'Search destinations';

  @override
  String get searchHint => 'City, area or property';

  @override
  String get seeAll => 'See all';

  @override
  String get settings => 'Settings';

  @override
  String get share => 'Share';

  @override
  String get showPassword => 'Show password';

  @override
  String get showRoute => 'Show route';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signOut => 'Sign out';

  @override
  String get slotInvalid =>
      'A slot must last 3 to 6 hours and end by midnight.';

  @override
  String get slotOverlap => 'This overlaps another slot.';

  @override
  String slotPriceIn(String value) {
    return 'Slot price ($value)';
  }

  @override
  String starCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get startTime => 'Start time';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusDeclined => 'Declined';

  @override
  String get statusExpired => 'Expired';

  @override
  String get statusPendingHost => 'Waiting for host';

  @override
  String get statusPendingPayment => 'Payment needed';

  @override
  String get statusProcessing => 'Processing';

  @override
  String stayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stays',
      one: '1 stay',
    );
    return '$_temp0';
  }

  @override
  String get stays => 'Stays';

  @override
  String get submit => 'Submit';

  @override
  String get submitDocument => 'Upload proof and submit for review';

  @override
  String get switchToHost => 'Switch to host';

  @override
  String get switchToTraveller => 'Switch to traveller';

  @override
  String get takePhotos => 'Take photos';

  @override
  String get theme => 'Theme';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'Same as device';

  @override
  String get timezone => 'Timezone';

  @override
  String get total => 'Total';

  @override
  String get trips => 'Trips';

  @override
  String get typeApartment => 'Apartment';

  @override
  String get typeHomestay => 'Homestay';

  @override
  String get typeHostel => 'Hostel';

  @override
  String get typeHotel => 'Hotel';

  @override
  String get typeOther => 'Other';

  @override
  String get typeResort => 'Resort';

  @override
  String get typeVilla => 'Villa';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockTitle => 'Unlock TravLuv';

  @override
  String get upcoming => 'Upcoming';

  @override
  String version(String value) {
    return 'Version $value';
  }

  @override
  String get videoAdded => 'Video added';

  @override
  String get viewBooking => 'View booking';

  @override
  String get viewStay => 'View stay';

  @override
  String get wishlist => 'Wishlist';

  @override
  String get writeReview => 'Write a review';
}
