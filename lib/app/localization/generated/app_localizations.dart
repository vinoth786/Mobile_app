import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @addPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get addPhotos;

  /// No description provided for @addProperty.
  ///
  /// In en, this message translates to:
  /// **'Add property'**
  String get addProperty;

  /// No description provided for @addRoom.
  ///
  /// In en, this message translates to:
  /// **'Add room'**
  String get addRoom;

  /// No description provided for @addSlot.
  ///
  /// In en, this message translates to:
  /// **'Add time slot'**
  String get addSlot;

  /// No description provided for @addVideo.
  ///
  /// In en, this message translates to:
  /// **'Add video'**
  String get addVideo;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @allBookings.
  ///
  /// In en, this message translates to:
  /// **'All bookings'**
  String get allBookings;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'TravLuv'**
  String get appName;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get availableBalance;

  /// No description provided for @becomeHost.
  ///
  /// In en, this message translates to:
  /// **'Become a host'**
  String get becomeHost;

  /// No description provided for @becomeHostMessage.
  ///
  /// In en, this message translates to:
  /// **'List your property and manage bookings with this account.'**
  String get becomeHostMessage;

  /// No description provided for @becomeHostTitle.
  ///
  /// In en, this message translates to:
  /// **'Start hosting?'**
  String get becomeHostTitle;

  /// No description provided for @biometricLock.
  ///
  /// In en, this message translates to:
  /// **'Biometric lock'**
  String get biometricLock;

  /// No description provided for @biometricLockMessage.
  ///
  /// In en, this message translates to:
  /// **'Ask for fingerprint, face or device PIN when the app starts'**
  String get biometricLockMessage;

  /// No description provided for @bookedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} booked'**
  String bookedCount(int count);

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get booking;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled'**
  String get bookingCancelled;

  /// No description provided for @bookingReference.
  ///
  /// In en, this message translates to:
  /// **'Booking reference: {value}'**
  String bookingReference(String value);

  /// No description provided for @bookingRequests.
  ///
  /// In en, this message translates to:
  /// **'Booking requests'**
  String get bookingRequests;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @cancelBookingMessage.
  ///
  /// In en, this message translates to:
  /// **'You will get {refund} back. The cancellation fee is {fee}.'**
  String cancelBookingMessage(String refund, String fee);

  /// No description provided for @cancelBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get cancelBookingTitle;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @checkStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get checkStatus;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Confirm and pay'**
  String get checkout;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed for booking'**
  String get closed;

  /// No description provided for @completePayment.
  ///
  /// In en, this message translates to:
  /// **'Complete payment'**
  String get completePayment;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @currentPrice.
  ///
  /// In en, this message translates to:
  /// **'Current price: {value}'**
  String currentPrice(String value);

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get dates;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease {value}'**
  String decrease(String value);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @destinations.
  ///
  /// In en, this message translates to:
  /// **'Destinations'**
  String get destinations;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @editProperty.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get editProperty;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This is no longer available. Check the updated details and try again.'**
  String get errorConflict;

  /// No description provided for @errorFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is too large.'**
  String get errorFileTooLarge;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this.'**
  String get errorForbidden;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'The email or password is incorrect.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorLocationDisabled.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services and try again.'**
  String get errorLocationDisabled;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find this.'**
  String get errorNotFound;

  /// No description provided for @errorOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Check your connection and try again.'**
  String get errorOffline;

  /// No description provided for @errorPermission.
  ///
  /// In en, this message translates to:
  /// **'TravLuv needs your permission for this.'**
  String get errorPermission;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'This is taking too long. Please try again.'**
  String get errorTimeout;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @errorUnsupportedFile.
  ///
  /// In en, this message translates to:
  /// **'This file type is not supported.'**
  String get errorUnsupportedFile;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Check the details and try again.'**
  String get errorValidation;

  /// No description provided for @expectedBy.
  ///
  /// In en, this message translates to:
  /// **'Expected by {value}'**
  String expectedBy(String value);

  /// No description provided for @experiences.
  ///
  /// In en, this message translates to:
  /// **'Experiences'**
  String get experiences;

  /// No description provided for @exploreStays.
  ///
  /// In en, this message translates to:
  /// **'Explore stays'**
  String get exploreStays;

  /// No description provided for @featuredStays.
  ///
  /// In en, this message translates to:
  /// **'Featured stays'**
  String get featuredStays;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goHome;

  /// No description provided for @guestCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 guest} other{{count} guests}}'**
  String guestCount(int count);

  /// No description provided for @guestMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign in to book stays, save favourites and see your trips.'**
  String get guestMessage;

  /// No description provided for @guestTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to TravLuv'**
  String get guestTitle;

  /// No description provided for @guests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guests;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get haveAccount;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @hostDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get hostDashboard;

  /// No description provided for @hostedBy.
  ///
  /// In en, this message translates to:
  /// **'Hosted by {value}'**
  String hostedBy(String value);

  /// No description provided for @hourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get hourly;

  /// No description provided for @hourlySlots.
  ///
  /// In en, this message translates to:
  /// **'Hourly slots'**
  String get hourlySlots;

  /// No description provided for @hourlyStays.
  ///
  /// In en, this message translates to:
  /// **'Hourly stays'**
  String get hourlyStays;

  /// No description provided for @hourlyStaysMessage.
  ///
  /// In en, this message translates to:
  /// **'Book a room for 3 to 6 hours, even today'**
  String get hourlyStaysMessage;

  /// No description provided for @hoursCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String hoursCount(int count);

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase {value}'**
  String increase(String value);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @listingDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get listingDraft;

  /// No description provided for @listingInReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get listingInReview;

  /// No description provided for @listingLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get listingLive;

  /// No description provided for @listingPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get listingPaused;

  /// No description provided for @localFood.
  ///
  /// In en, this message translates to:
  /// **'Local food'**
  String get localFood;

  /// No description provided for @manageProperty.
  ///
  /// In en, this message translates to:
  /// **'Manage property'**
  String get manageProperty;

  /// No description provided for @monthEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings this month'**
  String get monthEarnings;

  /// No description provided for @myProperties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get myProperties;

  /// No description provided for @nearbyStays.
  ///
  /// In en, this message translates to:
  /// **'Nearby stays'**
  String get nearbyStays;

  /// No description provided for @needAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get needAccount;

  /// No description provided for @newListing.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newListing;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @nightlyPriceIn.
  ///
  /// In en, this message translates to:
  /// **'Price per night ({value})'**
  String nightlyPriceIn(String value);

  /// No description provided for @noBookings.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet'**
  String get noBookings;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotifications;

  /// No description provided for @noPayouts.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet'**
  String get noPayouts;

  /// No description provided for @noPropertiesTitle.
  ///
  /// In en, this message translates to:
  /// **'You have no properties yet'**
  String get noPropertiesTitle;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get noResults;

  /// No description provided for @noReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviews;

  /// No description provided for @noRooms.
  ///
  /// In en, this message translates to:
  /// **'No rooms for these dates'**
  String get noRooms;

  /// No description provided for @noSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a stay to save it here.'**
  String get noSavedMessage;

  /// No description provided for @noSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved stays yet'**
  String get noSavedTitle;

  /// No description provided for @noSlots.
  ///
  /// In en, this message translates to:
  /// **'No time slots available'**
  String get noSlots;

  /// No description provided for @noStaysMessage.
  ///
  /// In en, this message translates to:
  /// **'Try other dates or remove a filter.'**
  String get noStaysMessage;

  /// No description provided for @noStaysTitle.
  ///
  /// In en, this message translates to:
  /// **'No stays found'**
  String get noStaysTitle;

  /// No description provided for @noTripsMessage.
  ///
  /// In en, this message translates to:
  /// **'Your bookings will appear here.'**
  String get noTripsMessage;

  /// No description provided for @noTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get noTripsTitle;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notifyMe.
  ///
  /// In en, this message translates to:
  /// **'Get booking updates'**
  String get notifyMe;

  /// No description provided for @occupancy.
  ///
  /// In en, this message translates to:
  /// **'Occupancy'**
  String get occupancy;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get offlineBanner;

  /// No description provided for @onboardingMessage.
  ///
  /// In en, this message translates to:
  /// **'Homes, hotels, hourly rooms, local food and experiences in one place.'**
  String get onboardingMessage;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a place you will love'**
  String get onboardingTitle;

  /// No description provided for @openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get openInMaps;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @overnight.
  ///
  /// In en, this message translates to:
  /// **'Overnight'**
  String get overnight;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters'**
  String passwordTooShort(int count);

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @payAgain.
  ///
  /// In en, this message translates to:
  /// **'Try payment again'**
  String get payAgain;

  /// No description provided for @payAmount.
  ///
  /// In en, this message translates to:
  /// **'Pay {value}'**
  String payAmount(String value);

  /// No description provided for @paymentCancelledMessage.
  ///
  /// In en, this message translates to:
  /// **'No payment was confirmed. You can try again from your booking.'**
  String get paymentCancelledMessage;

  /// No description provided for @paymentCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get paymentCancelledTitle;

  /// No description provided for @paymentFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. Try again or use another method.'**
  String get paymentFailedMessage;

  /// No description provided for @paymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailedTitle;

  /// No description provided for @paymentPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'We received your payment.'**
  String get paymentPaidMessage;

  /// No description provided for @paymentPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get paymentPaidTitle;

  /// No description provided for @paymentProcessingMessage.
  ///
  /// In en, this message translates to:
  /// **'We are confirming it with the payment provider. Please do not pay again.'**
  String get paymentProcessingMessage;

  /// No description provided for @paymentProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirming your payment'**
  String get paymentProcessingTitle;

  /// No description provided for @paymentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Online payment is not available right now.'**
  String get paymentsUnavailable;

  /// No description provided for @payoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Payout account'**
  String get payoutAccount;

  /// No description provided for @payoutAccountMissing.
  ///
  /// In en, this message translates to:
  /// **'Not set up'**
  String get payoutAccountMissing;

  /// No description provided for @payoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get payoutFailed;

  /// No description provided for @payoutPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get payoutPaid;

  /// No description provided for @payoutScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get payoutScheduled;

  /// No description provided for @payouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get payouts;

  /// No description provided for @pendingBalance.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingBalance;

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Take photos} =1{1 photo} other{{count} photos}}'**
  String photoCount(int count);

  /// No description provided for @photoOf.
  ///
  /// In en, this message translates to:
  /// **'Photo {index} of {count}'**
  String photoOf(int index, int count);

  /// No description provided for @playVideo.
  ///
  /// In en, this message translates to:
  /// **'Play video'**
  String get playVideo;

  /// No description provided for @popularDestinations.
  ///
  /// In en, this message translates to:
  /// **'Popular destinations'**
  String get popularDestinations;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @priceFrom.
  ///
  /// In en, this message translates to:
  /// **'From {value}'**
  String priceFrom(String value);

  /// No description provided for @priceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get priceInvalid;

  /// No description provided for @pricePerNight.
  ///
  /// In en, this message translates to:
  /// **'{value} per night'**
  String pricePerNight(String value);

  /// No description provided for @propertyName.
  ///
  /// In en, this message translates to:
  /// **'Property name'**
  String get propertyName;

  /// No description provided for @propertyType.
  ///
  /// In en, this message translates to:
  /// **'Property type'**
  String get propertyType;

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// No description provided for @refundFailed.
  ///
  /// In en, this message translates to:
  /// **'Refund failed. Please contact support.'**
  String get refundFailed;

  /// No description provided for @refundOf.
  ///
  /// In en, this message translates to:
  /// **'Refund of {value}'**
  String refundOf(String value);

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @removeSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist'**
  String get removeSaved;

  /// No description provided for @reserve.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get reserve;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @reviewComment.
  ///
  /// In en, this message translates to:
  /// **'Tell others about your stay'**
  String get reviewComment;

  /// No description provided for @reviewRequests.
  ///
  /// In en, this message translates to:
  /// **'Review requests'**
  String get reviewRequests;

  /// No description provided for @reviewThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your review'**
  String get reviewThanks;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @roomCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 room} other{{count} rooms}}'**
  String roomCount(int count);

  /// No description provided for @roomName.
  ///
  /// In en, this message translates to:
  /// **'Room name'**
  String get roomName;

  /// No description provided for @rooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get rooms;

  /// No description provided for @roomsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Sold out} =1{1 left} other{{count} left}}'**
  String roomsLeft(int count);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchDestination.
  ///
  /// In en, this message translates to:
  /// **'Search destinations'**
  String get searchDestination;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'City, area or property'**
  String get searchHint;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @showRoute.
  ///
  /// In en, this message translates to:
  /// **'Show route'**
  String get showRoute;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signInTitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @slotInvalid.
  ///
  /// In en, this message translates to:
  /// **'A slot must last 3 to 6 hours and end by midnight.'**
  String get slotInvalid;

  /// No description provided for @slotOverlap.
  ///
  /// In en, this message translates to:
  /// **'This overlaps another slot.'**
  String get slotOverlap;

  /// No description provided for @slotPriceIn.
  ///
  /// In en, this message translates to:
  /// **'Slot price ({value})'**
  String slotPriceIn(String value);

  /// No description provided for @starCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String starCount(int count);

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get startTime;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get statusDeclined;

  /// No description provided for @statusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get statusExpired;

  /// No description provided for @statusPendingHost.
  ///
  /// In en, this message translates to:
  /// **'Waiting for host'**
  String get statusPendingHost;

  /// No description provided for @statusPendingPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment needed'**
  String get statusPendingPayment;

  /// No description provided for @statusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get statusProcessing;

  /// No description provided for @stayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stay} other{{count} stays}}'**
  String stayCount(int count);

  /// No description provided for @stays.
  ///
  /// In en, this message translates to:
  /// **'Stays'**
  String get stays;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @submitDocument.
  ///
  /// In en, this message translates to:
  /// **'Upload proof and submit for review'**
  String get submitDocument;

  /// No description provided for @switchToHost.
  ///
  /// In en, this message translates to:
  /// **'Switch to host'**
  String get switchToHost;

  /// No description provided for @switchToTraveller.
  ///
  /// In en, this message translates to:
  /// **'Switch to traveller'**
  String get switchToTraveller;

  /// No description provided for @takePhotos.
  ///
  /// In en, this message translates to:
  /// **'Take photos'**
  String get takePhotos;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as device'**
  String get themeSystem;

  /// No description provided for @timezone.
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get timezone;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @trips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get trips;

  /// No description provided for @typeApartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get typeApartment;

  /// No description provided for @typeHomestay.
  ///
  /// In en, this message translates to:
  /// **'Homestay'**
  String get typeHomestay;

  /// No description provided for @typeHostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get typeHostel;

  /// No description provided for @typeHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get typeHotel;

  /// No description provided for @typeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get typeOther;

  /// No description provided for @typeResort.
  ///
  /// In en, this message translates to:
  /// **'Resort'**
  String get typeResort;

  /// No description provided for @typeVilla.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get typeVilla;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock TravLuv'**
  String get unlockTitle;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {value}'**
  String version(String value);

  /// No description provided for @videoAdded.
  ///
  /// In en, this message translates to:
  /// **'Video added'**
  String get videoAdded;

  /// No description provided for @viewBooking.
  ///
  /// In en, this message translates to:
  /// **'View booking'**
  String get viewBooking;

  /// No description provided for @viewStay.
  ///
  /// In en, this message translates to:
  /// **'View stay'**
  String get viewStay;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeReview;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'hi',
    'kn',
    'ml',
    'ta',
    'te',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
