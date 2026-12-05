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

  @override
  String get patientWelcomeBack => 'Welcome back';

  @override
  String get patientLoginDescription =>
      'Sign in with the credentials issued by your diagnostic provider.';

  @override
  String get patientIdLabel => 'Patient ID';

  @override
  String get passwordLabel => 'Password';

  @override
  String get patientIdRequired => 'Enter your Patient ID.';

  @override
  String get passwordRequired => 'Enter your password.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInUnavailable =>
      'Sign-in is unavailable. Try again later or use the demo preview.';

  @override
  String get liveSignInDisabled =>
      'Live sign-in is disabled until an approved mobile API is configured. No credentials are sent in demo mode.';

  @override
  String get previewSamplePatientApp => 'Preview the sample patient app';

  @override
  String get exploreAsGuest => 'Explore as a guest';

  @override
  String get verifyMobileNumber => 'Verify your mobile number';

  @override
  String get guestDemoExplanation =>
      'Guest preview does not require a phone number. No OTP is sent or verified.';

  @override
  String get guestOtpExplanation =>
      'We will send a one-time code to verify this mobile number.';

  @override
  String get continueToGuestDemo => 'Continue to guest demo';

  @override
  String get guestDemoPrivacy =>
      'Guest demo access does not verify identity and cannot access patient report history.';

  @override
  String get mobileNumberLabel => 'Mobile number';

  @override
  String get validMobileNumber => 'Enter a valid 10-digit mobile number.';

  @override
  String get sendVerificationCode => 'Send verification code';

  @override
  String get otpRequestFailed =>
      'The verification code could not be requested. Try again later.';

  @override
  String get verificationCodeLabel => '6-digit verification code';

  @override
  String otpExpiresAt(String time) {
    return 'Code expires at $time.';
  }

  @override
  String get codeExpired => 'This code has expired. Request a new code.';

  @override
  String get requestCodeFirst => 'Request a verification code first.';

  @override
  String get validVerificationCode => 'Enter the 6-digit verification code.';

  @override
  String get verifyAndContinue => 'Verify and continue';

  @override
  String get resendVerificationCode => 'Resend verification code';

  @override
  String get useDifferentNumber => 'Use a different number';

  @override
  String get otpVerificationFailed =>
      'The verification code could not be confirmed. Try again.';

  @override
  String get networkTimeout =>
      'The service took too long to respond. Try again.';

  @override
  String get networkUnavailable =>
      'The service is unavailable. Check your connection.';

  @override
  String get authenticationRequired =>
      'Your sign-in could not be verified. Please sign in again.';

  @override
  String get rateLimited => 'Too many attempts. Wait a moment and try again.';

  @override
  String get serviceUnavailable =>
      'The service is temporarily unavailable. Try again later.';

  @override
  String get invalidRequest => 'Check the information and try again.';

  @override
  String get requestCancelled => 'The request was cancelled.';

  @override
  String get requestFailed => 'The request could not be completed.';

  @override
  String get liveModeDisabledTitle => 'Live services are not enabled';

  @override
  String get liveModeDisabledBody =>
      'This build will not display sample data as live patient data. Enable the app only after an approved API contract and API-backed screens are available.';
}
