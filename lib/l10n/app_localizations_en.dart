// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VaidyaVihar';

  @override
  String get welcomeHeadline => 'Healthcare, made easier.';

  @override
  String get welcomeBody =>
      'Book diagnostic services, manage appointments, and keep your care information together.';

  @override
  String get patientSignIn => 'Patient sign in';

  @override
  String get continueAsGuest => 'Continue as a guest';

  @override
  String get exploreSampleApp => 'Explore the sample app';

  @override
  String get home => 'Home';

  @override
  String get explore => 'Explore';

  @override
  String get activity => 'Bookings';

  @override
  String get records => 'Reports';

  @override
  String get profile => 'Account';

  @override
  String get demoNotice =>
      'Demo experience · sample data only. No real booking, payment, phone verification, or medical record access occurs.';

  @override
  String get bookingCart => 'Booking cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartEmptyHint =>
      'Add a sample diagnostic service to start a demo booking.';

  @override
  String get continueShopping => 'Explore services';

  @override
  String get removeFromCart => 'Remove';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get bookNow => 'Book now';

  @override
  String get selectedServices => 'Selected services';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get collectionFee => 'Collection fee · sample';

  @override
  String get total => 'Total · sample';

  @override
  String get continueToSchedule => 'Choose branch and time';

  @override
  String get chooseBranch => 'Choose a sample branch';

  @override
  String get collectionMode => 'Collection mode';

  @override
  String get atCentre => 'At centre';

  @override
  String get homeCollection => 'Home collection';

  @override
  String get chooseDate => 'Choose a date';

  @override
  String get availableSlots => 'Sample time slots';

  @override
  String get slotUnavailable => 'Unavailable';

  @override
  String get addressLine => 'Address';

  @override
  String get pincode => 'PIN code';

  @override
  String get serviceabilitySimulated =>
      'Serviceability is simulated for this demo.';

  @override
  String get continueToReview => 'Continue to review';

  @override
  String get bookingReview => 'Review your demo booking';

  @override
  String get reviewDisclosure =>
      'Review only · nothing is reserved or sent to a diagnostic centre.';

  @override
  String get confirmDemoBooking => 'Prepare demo booking';

  @override
  String get demoBookingPrepared => 'Demo booking prepared';

  @override
  String get demoBookingReference => 'Demo reference';

  @override
  String get notARealAppointment =>
      'This is not a real appointment. No booking was created.';

  @override
  String get demoIdentity => 'Demo identity · not authenticated';

  @override
  String get editBooking => 'Edit booking';

  @override
  String get branch => 'Branch';

  @override
  String get dateAndTime => 'Date and time';

  @override
  String get collectionAddress => 'Collection address';

  @override
  String get addressRequired => 'Enter a demo collection address.';

  @override
  String get pincodeInvalid => 'Enter a 6-digit demo PIN code.';

  @override
  String get addServiceFirst => 'Add at least one service to continue.';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get past => 'Past';

  @override
  String get demoOnlyStatus => 'Demo only · no appointment created';

  @override
  String serviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
    );
    return '$_temp0';
  }

  @override
  String get homeCollectionUnavailableAtBranch =>
      'Home collection is not enabled for this sample branch. Choose North Collection Centre to try the simulated flow.';

  @override
  String get demoBookingUnavailable => 'This demo booking is unavailable.';

  @override
  String get reschedulingUnavailable =>
      'Rescheduling is not available in this demo.';

  @override
  String get rescheduleCancelNotice =>
      'No real appointment was created, so it cannot be rescheduled or cancelled.';

  @override
  String get reference => 'Reference';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get location => 'Location';

  @override
  String get collection => 'Collection';

  @override
  String get demoTotal => 'Demo total';

  @override
  String get illustrativeDemoBranchArt => 'Illustrative demo branch artwork';
}
