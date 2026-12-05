import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'VaidyaVihar'**
  String get appTitle;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Healthcare, made easier.'**
  String get welcomeHeadline;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Book diagnostic services, manage appointments, and keep your care information together.'**
  String get welcomeBody;

  /// No description provided for @patientSignIn.
  ///
  /// In en, this message translates to:
  /// **'Patient sign in'**
  String get patientSignIn;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as a guest'**
  String get continueAsGuest;

  /// No description provided for @exploreSampleApp.
  ///
  /// In en, this message translates to:
  /// **'Explore the sample app'**
  String get exploreSampleApp;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get activity;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get records;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profile;

  /// No description provided for @demoNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo experience · sample data only. No real booking, payment, phone verification, or medical record access occurs.'**
  String get demoNotice;

  /// No description provided for @bookingCart.
  ///
  /// In en, this message translates to:
  /// **'Booking cart'**
  String get bookingCart;

  /// No description provided for @cartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmpty;

  /// No description provided for @cartEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add a sample diagnostic service to start a demo booking.'**
  String get cartEmptyHint;

  /// No description provided for @continueShopping.
  ///
  /// In en, this message translates to:
  /// **'Explore services'**
  String get continueShopping;

  /// No description provided for @removeFromCart.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeFromCart;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book now'**
  String get bookNow;

  /// No description provided for @selectedServices.
  ///
  /// In en, this message translates to:
  /// **'Selected services'**
  String get selectedServices;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @collectionFee.
  ///
  /// In en, this message translates to:
  /// **'Collection fee · sample'**
  String get collectionFee;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total · sample'**
  String get total;

  /// No description provided for @continueToSchedule.
  ///
  /// In en, this message translates to:
  /// **'Choose branch and time'**
  String get continueToSchedule;

  /// No description provided for @chooseBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose a sample branch'**
  String get chooseBranch;

  /// No description provided for @collectionMode.
  ///
  /// In en, this message translates to:
  /// **'Collection mode'**
  String get collectionMode;

  /// No description provided for @atCentre.
  ///
  /// In en, this message translates to:
  /// **'At centre'**
  String get atCentre;

  /// No description provided for @homeCollection.
  ///
  /// In en, this message translates to:
  /// **'Home collection'**
  String get homeCollection;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get chooseDate;

  /// No description provided for @availableSlots.
  ///
  /// In en, this message translates to:
  /// **'Sample time slots'**
  String get availableSlots;

  /// No description provided for @slotUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get slotUnavailable;

  /// No description provided for @addressLine.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLine;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pincode;

  /// No description provided for @serviceabilitySimulated.
  ///
  /// In en, this message translates to:
  /// **'Serviceability is simulated for this demo.'**
  String get serviceabilitySimulated;

  /// No description provided for @continueToReview.
  ///
  /// In en, this message translates to:
  /// **'Continue to review'**
  String get continueToReview;

  /// No description provided for @bookingReview.
  ///
  /// In en, this message translates to:
  /// **'Review your demo booking'**
  String get bookingReview;

  /// No description provided for @reviewDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Review only · nothing is reserved or sent to a diagnostic centre.'**
  String get reviewDisclosure;

  /// No description provided for @confirmDemoBooking.
  ///
  /// In en, this message translates to:
  /// **'Prepare demo booking'**
  String get confirmDemoBooking;

  /// No description provided for @demoBookingPrepared.
  ///
  /// In en, this message translates to:
  /// **'Demo booking prepared'**
  String get demoBookingPrepared;

  /// No description provided for @demoBookingReference.
  ///
  /// In en, this message translates to:
  /// **'Demo reference'**
  String get demoBookingReference;

  /// No description provided for @notARealAppointment.
  ///
  /// In en, this message translates to:
  /// **'This is not a real appointment. No booking was created.'**
  String get notARealAppointment;

  /// No description provided for @demoIdentity.
  ///
  /// In en, this message translates to:
  /// **'Demo identity · not authenticated'**
  String get demoIdentity;

  /// No description provided for @editBooking.
  ///
  /// In en, this message translates to:
  /// **'Edit booking'**
  String get editBooking;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @dateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get dateAndTime;

  /// No description provided for @collectionAddress.
  ///
  /// In en, this message translates to:
  /// **'Collection address'**
  String get collectionAddress;

  /// No description provided for @addressRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a demo collection address.'**
  String get addressRequired;

  /// No description provided for @pincodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a 6-digit demo PIN code.'**
  String get pincodeInvalid;

  /// No description provided for @addServiceFirst.
  ///
  /// In en, this message translates to:
  /// **'Add at least one service to continue.'**
  String get addServiceFirst;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @demoOnlyStatus.
  ///
  /// In en, this message translates to:
  /// **'Demo only · no appointment created'**
  String get demoOnlyStatus;

  /// No description provided for @serviceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 service} other{{count} services}}'**
  String serviceCount(int count);

  /// No description provided for @homeCollectionUnavailableAtBranch.
  ///
  /// In en, this message translates to:
  /// **'Home collection is not enabled for this sample branch. Choose North Collection Centre to try the simulated flow.'**
  String get homeCollectionUnavailableAtBranch;

  /// No description provided for @demoBookingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This demo booking is unavailable.'**
  String get demoBookingUnavailable;

  /// No description provided for @reschedulingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Rescheduling is not available in this demo.'**
  String get reschedulingUnavailable;

  /// No description provided for @rescheduleCancelNotice.
  ///
  /// In en, this message translates to:
  /// **'No real appointment was created, so it cannot be rescheduled or cancelled.'**
  String get rescheduleCancelNotice;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @demoTotal.
  ///
  /// In en, this message translates to:
  /// **'Demo total'**
  String get demoTotal;

  /// No description provided for @illustrativeDemoBranchArt.
  ///
  /// In en, this message translates to:
  /// **'Illustrative demo branch artwork'**
  String get illustrativeDemoBranchArt;

  /// No description provided for @patientWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get patientWelcomeBack;

  /// No description provided for @patientLoginDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in with the credentials issued by your diagnostic provider.'**
  String get patientLoginDescription;

  /// No description provided for @patientIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get patientIdLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @patientIdRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your Patient ID.'**
  String get patientIdRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get passwordRequired;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is unavailable. Try again later or use the demo preview.'**
  String get signInUnavailable;

  /// No description provided for @liveSignInDisabled.
  ///
  /// In en, this message translates to:
  /// **'Live sign-in is disabled until an approved mobile API is configured. No credentials are sent in demo mode.'**
  String get liveSignInDisabled;

  /// No description provided for @previewSamplePatientApp.
  ///
  /// In en, this message translates to:
  /// **'Preview the sample patient app'**
  String get previewSamplePatientApp;

  /// No description provided for @exploreAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Explore as a guest'**
  String get exploreAsGuest;

  /// No description provided for @verifyMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify your mobile number'**
  String get verifyMobileNumber;

  /// No description provided for @guestDemoExplanation.
  ///
  /// In en, this message translates to:
  /// **'Guest preview does not require a phone number. No OTP is sent or verified.'**
  String get guestDemoExplanation;

  /// No description provided for @guestOtpExplanation.
  ///
  /// In en, this message translates to:
  /// **'We will send a one-time code to verify this mobile number.'**
  String get guestOtpExplanation;

  /// No description provided for @continueToGuestDemo.
  ///
  /// In en, this message translates to:
  /// **'Continue to guest demo'**
  String get continueToGuestDemo;

  /// No description provided for @guestDemoPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Guest demo access does not verify identity and cannot access patient report history.'**
  String get guestDemoPrivacy;

  /// No description provided for @mobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumberLabel;

  /// No description provided for @validMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit mobile number.'**
  String get validMobileNumber;

  /// No description provided for @sendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get sendVerificationCode;

  /// No description provided for @otpRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'The verification code could not be requested. Try again later.'**
  String get otpRequestFailed;

  /// No description provided for @verificationCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit verification code'**
  String get verificationCodeLabel;

  /// No description provided for @otpExpiresAt.
  ///
  /// In en, this message translates to:
  /// **'Code expires at {time}.'**
  String otpExpiresAt(String time);

  /// No description provided for @codeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Request a new code.'**
  String get codeExpired;

  /// No description provided for @requestCodeFirst.
  ///
  /// In en, this message translates to:
  /// **'Request a verification code first.'**
  String get requestCodeFirst;

  /// No description provided for @validVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit verification code.'**
  String get validVerificationCode;

  /// No description provided for @verifyAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get verifyAndContinue;

  /// No description provided for @resendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Resend verification code'**
  String get resendVerificationCode;

  /// No description provided for @useDifferentNumber.
  ///
  /// In en, this message translates to:
  /// **'Use a different number'**
  String get useDifferentNumber;

  /// No description provided for @otpVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'The verification code could not be confirmed. Try again.'**
  String get otpVerificationFailed;

  /// No description provided for @networkTimeout.
  ///
  /// In en, this message translates to:
  /// **'The service took too long to respond. Try again.'**
  String get networkTimeout;

  /// No description provided for @networkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable. Check your connection.'**
  String get networkUnavailable;

  /// No description provided for @authenticationRequired.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in could not be verified. Please sign in again.'**
  String get authenticationRequired;

  /// No description provided for @rateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment and try again.'**
  String get rateLimited;

  /// No description provided for @serviceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Try again later.'**
  String get serviceUnavailable;

  /// No description provided for @invalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Check the information and try again.'**
  String get invalidRequest;

  /// No description provided for @requestCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get requestCancelled;

  /// No description provided for @requestFailed.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed.'**
  String get requestFailed;

  /// No description provided for @liveModeDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Live services are not enabled'**
  String get liveModeDisabledTitle;

  /// No description provided for @liveModeDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'This build will not display sample data as live patient data. Enable the app only after an approved API contract and API-backed screens are available.'**
  String get liveModeDisabledBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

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
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
