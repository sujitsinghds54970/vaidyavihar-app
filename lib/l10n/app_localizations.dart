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

  /// No description provided for @servicesBannerEyebrow.
  ///
  /// In en, this message translates to:
  /// **'DIAGNOSTIC SERVICES'**
  String get servicesBannerEyebrow;

  /// No description provided for @servicesBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore available tests'**
  String get servicesBannerTitle;

  /// No description provided for @servicesBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch to view its current catalog and pricing.'**
  String get servicesBannerBody;

  /// No description provided for @browseServices.
  ///
  /// In en, this message translates to:
  /// **'Browse services'**
  String get browseServices;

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
  /// **'Total'**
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

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @cancelBookingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this booking request?'**
  String get cancelBookingConfirmation;

  /// No description provided for @keepBooking.
  ///
  /// In en, this message translates to:
  /// **'Keep booking'**
  String get keepBooking;

  /// No description provided for @bookingCancellationFailed.
  ///
  /// In en, this message translates to:
  /// **'The booking could not be cancelled. Please try again.'**
  String get bookingCancellationFailed;

  /// No description provided for @bookingStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get bookingStatus;

  /// No description provided for @bookingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get bookingConfirmed;

  /// No description provided for @bookingStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Status update unavailable. Refresh to check again.'**
  String get bookingStatusUnavailable;

  /// No description provided for @branchNameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Branch details unavailable'**
  String get branchNameUnavailable;

  /// No description provided for @bookingReceivedAwaitingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Received by Branch — Awaiting Confirmation'**
  String get bookingReceivedAwaitingConfirmation;

  /// No description provided for @bookingReceived.
  ///
  /// In en, this message translates to:
  /// **'Booking received'**
  String get bookingReceived;

  /// No description provided for @awaitingBranchApproval.
  ///
  /// In en, this message translates to:
  /// **'Awaiting branch confirmation'**
  String get awaitingBranchApproval;

  /// No description provided for @pendingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Pending branch confirmation'**
  String get pendingConfirmation;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @rescheduled.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled'**
  String get rescheduled;

  /// No description provided for @testInProgress.
  ///
  /// In en, this message translates to:
  /// **'Test in progress'**
  String get testInProgress;

  /// No description provided for @testCompleted.
  ///
  /// In en, this message translates to:
  /// **'Test completed'**
  String get testCompleted;

  /// No description provided for @reportReady.
  ///
  /// In en, this message translates to:
  /// **'Report ready'**
  String get reportReady;

  /// No description provided for @statusTimeline.
  ///
  /// In en, this message translates to:
  /// **'Booking status timeline'**
  String get statusTimeline;

  /// No description provided for @statusTimelineDescription.
  ///
  /// In en, this message translates to:
  /// **'Only statuses supplied by the authorized gateway are shown.'**
  String get statusTimelineDescription;

  /// No description provided for @rescheduleBooking.
  ///
  /// In en, this message translates to:
  /// **'Reschedule booking'**
  String get rescheduleBooking;

  /// No description provided for @rescheduleBookingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Choose a new date and preferred time. The branch must confirm the updated request.'**
  String get rescheduleBookingConfirmation;

  /// No description provided for @rescheduleFailed.
  ///
  /// In en, this message translates to:
  /// **'The booking could not be rescheduled. Please retry.'**
  String get rescheduleFailed;

  /// No description provided for @noAvailableTimes.
  ///
  /// In en, this message translates to:
  /// **'No preferred times are available for this date.'**
  String get noAvailableTimes;

  /// No description provided for @choosePreferredTime.
  ///
  /// In en, this message translates to:
  /// **'Choose preferred time'**
  String get choosePreferredTime;

  /// No description provided for @bookingRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Booking rescheduled'**
  String get bookingRescheduled;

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

  /// No description provided for @bookingConflict.
  ///
  /// In en, this message translates to:
  /// **'This booking conflicts with an existing request or current booking status. Check its status before trying again.'**
  String get bookingConflict;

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

  /// No description provided for @chooseAvailableBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch that offers these services'**
  String get chooseAvailableBranch;

  /// No description provided for @branchSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by city or PIN code'**
  String get branchSearchLabel;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @branchLocationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Verified branch distances are calculated on this device. Your location is not sent.'**
  String get branchLocationPrivacy;

  /// No description provided for @locationUnavailableFallback.
  ///
  /// In en, this message translates to:
  /// **'Location is unavailable. Search by city or PIN instead.'**
  String get locationUnavailableFallback;

  /// No description provided for @chooseAvailableAppointmentTime.
  ///
  /// In en, this message translates to:
  /// **'Choose an available appointment time.'**
  String get chooseAvailableAppointmentTime;

  /// No description provided for @chooseEligibleDiagnosticBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose an eligible diagnostic branch.'**
  String get chooseEligibleDiagnosticBranch;

  /// No description provided for @noEligibleBranches.
  ///
  /// In en, this message translates to:
  /// **'No matching branch offers all selected services.'**
  String get noEligibleBranches;

  /// No description provided for @liveAppointmentTimes.
  ///
  /// In en, this message translates to:
  /// **'Available appointment times'**
  String get liveAppointmentTimes;

  /// No description provided for @liveSlotsNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Live appointment slots are not configured.'**
  String get liveSlotsNotConfigured;

  /// No description provided for @appointmentTimesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Appointment times could not be loaded.'**
  String get appointmentTimesUnavailable;

  /// No description provided for @noRequestableTimes.
  ///
  /// In en, this message translates to:
  /// **'No requestable times are available for this date.'**
  String get noRequestableTimes;

  /// No description provided for @requestTimesOnly.
  ///
  /// In en, this message translates to:
  /// **'These are preferred request times, not confirmed appointments. The branch will verify availability.'**
  String get requestTimesOnly;

  /// No description provided for @branchDistance.
  ///
  /// In en, this message translates to:
  /// **'{distance} km away'**
  String branchDistance(String distance);

  /// No description provided for @recordsHeader.
  ///
  /// In en, this message translates to:
  /// **'Your health, thoughtfully organized'**
  String get recordsHeader;

  /// No description provided for @browseReports.
  ///
  /// In en, this message translates to:
  /// **'Browse reports'**
  String get browseReports;

  /// No description provided for @exploreRecords.
  ///
  /// In en, this message translates to:
  /// **'Explore your records'**
  String get exploreRecords;

  /// No description provided for @recordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Reports and care history in one secure place.'**
  String get recordsDescription;

  /// No description provided for @recordsHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your health records'**
  String get recordsHeroTitle;

  /// No description provided for @recordsHeroBody.
  ///
  /// In en, this message translates to:
  /// **'A clearer view of your care journey, whenever you need it.'**
  String get recordsHeroBody;

  /// No description provided for @reportsReadyCount.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get reportsReadyCount;

  /// No description provided for @reportsPendingCount.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get reportsPendingCount;

  /// No description provided for @recentReports.
  ///
  /// In en, this message translates to:
  /// **'Recent reports'**
  String get recentReports;

  /// No description provided for @searchReports.
  ///
  /// In en, this message translates to:
  /// **'Search reports'**
  String get searchReports;

  /// No description provided for @allReports.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allReports;

  /// No description provided for @laboratoryReports.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get laboratoryReports;

  /// No description provided for @radiologyReports.
  ///
  /// In en, this message translates to:
  /// **'Radiology'**
  String get radiologyReports;

  /// No description provided for @processingReports.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processingReports;

  /// No description provided for @readyReports.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verification'**
  String get readyReports;

  /// No description provided for @releasedReports.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get releasedReports;

  /// No description provided for @allBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get allBranches;

  /// No description provided for @allDates.
  ///
  /// In en, this message translates to:
  /// **'Any date'**
  String get allDates;

  /// No description provided for @lastYear.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get lastYear;

  /// No description provided for @noReportsYet.
  ///
  /// In en, this message translates to:
  /// **'Your released reports will appear here.'**
  String get noReportsYet;

  /// No description provided for @noReportMatches.
  ///
  /// In en, this message translates to:
  /// **'No reports match these filters.'**
  String get noReportMatches;

  /// No description provided for @signInForReportHistory.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view report history'**
  String get signInForReportHistory;

  /// No description provided for @reportHistoryPrivate.
  ///
  /// In en, this message translates to:
  /// **'Guest bookings do not include historical records.'**
  String get reportHistoryPrivate;

  /// No description provided for @reportHistorySignedOut.
  ///
  /// In en, this message translates to:
  /// **'Report history is not available in guest or signed-out mode.'**
  String get reportHistorySignedOut;

  /// No description provided for @reportDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Report details'**
  String get reportDetailsTitle;

  /// No description provided for @reportSampleDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Synthetic sample · not a medical record'**
  String get reportSampleDisclosure;

  /// No description provided for @sampleData.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sampleData;

  /// No description provided for @reportPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get reportPatient;

  /// No description provided for @reportPatientId.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get reportPatientId;

  /// No description provided for @reportBranch.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic branch'**
  String get reportBranch;

  /// No description provided for @reportCollected.
  ///
  /// In en, this message translates to:
  /// **'Sample collected'**
  String get reportCollected;

  /// No description provided for @reportReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get reportReleased;

  /// No description provided for @reportCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get reportCategory;

  /// No description provided for @reportVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified and released'**
  String get reportVerified;

  /// No description provided for @reportAwaitingVerification.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verification'**
  String get reportAwaitingVerification;

  /// No description provided for @reportProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get reportProcessing;

  /// No description provided for @reportNotFinal.
  ///
  /// In en, this message translates to:
  /// **'This report is not verified and must not be treated as final.'**
  String get reportNotFinal;

  /// No description provided for @reportPdfPreview.
  ///
  /// In en, this message translates to:
  /// **'Secure report preview'**
  String get reportPdfPreview;

  /// No description provided for @reportPdfPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Load the released PDF securely to preview it in this app.'**
  String get reportPdfPlaceholder;

  /// No description provided for @reportPreparation.
  ///
  /// In en, this message translates to:
  /// **'Preparation'**
  String get reportPreparation;

  /// No description provided for @reportFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow-up information'**
  String get reportFollowUp;

  /// No description provided for @reportDownload.
  ///
  /// In en, this message translates to:
  /// **'Download report'**
  String get reportDownload;

  /// No description provided for @reportPreviewAction.
  ///
  /// In en, this message translates to:
  /// **'Preview report'**
  String get reportPreviewAction;

  /// No description provided for @reportDownloadFailure.
  ///
  /// In en, this message translates to:
  /// **'The released report could not be opened securely. Please retry.'**
  String get reportDownloadFailure;

  /// No description provided for @reportDownloadDemo.
  ///
  /// In en, this message translates to:
  /// **'Report downloads are unavailable in this demo.'**
  String get reportDownloadDemo;

  /// No description provided for @reportShare.
  ///
  /// In en, this message translates to:
  /// **'Share report'**
  String get reportShare;

  /// No description provided for @reportShareConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Share private health information?'**
  String get reportShareConfirmTitle;

  /// No description provided for @reportShareConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Only continue if you trust the person or app receiving this report.'**
  String get reportShareConfirmBody;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @reportShareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sharing is unavailable in this demo. No report was shared.'**
  String get reportShareUnavailable;

  /// No description provided for @reportPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Live report access must be authorized by the server for this patient and delivered through a short-lived authenticated request.'**
  String get reportPrivacyNote;

  /// No description provided for @reportTimeline.
  ///
  /// In en, this message translates to:
  /// **'Health timeline'**
  String get reportTimeline;

  /// No description provided for @reportInsights.
  ///
  /// In en, this message translates to:
  /// **'Health insights'**
  String get reportInsights;

  /// No description provided for @familyRecords.
  ///
  /// In en, this message translates to:
  /// **'Family records'**
  String get familyRecords;

  /// No description provided for @viewAllReports.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAllReports;

  /// No description provided for @laboratoryHistory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory reports'**
  String get laboratoryHistory;

  /// No description provided for @radiologyHistory.
  ///
  /// In en, this message translates to:
  /// **'Radiology reports'**
  String get radiologyHistory;

  /// No description provided for @previousAppointments.
  ///
  /// In en, this message translates to:
  /// **'Previous appointments'**
  String get previousAppointments;

  /// No description provided for @downloadedReports.
  ///
  /// In en, this message translates to:
  /// **'Downloaded reports'**
  String get downloadedReports;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @timelineDescription.
  ///
  /// In en, this message translates to:
  /// **'A chronological view of your diagnostic journey.'**
  String get timelineDescription;

  /// No description provided for @timelineAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get timelineAll;

  /// No description provided for @timelineLab.
  ///
  /// In en, this message translates to:
  /// **'Lab'**
  String get timelineLab;

  /// No description provided for @timelineRadiology.
  ///
  /// In en, this message translates to:
  /// **'Radiology'**
  String get timelineRadiology;

  /// No description provided for @timelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your health timeline will appear here.'**
  String get timelineEmpty;

  /// No description provided for @healthInsightsDescription.
  ///
  /// In en, this message translates to:
  /// **'Verified structured results only. Trends are not a diagnosis.'**
  String get healthInsightsDescription;

  /// No description provided for @healthTrendReference.
  ///
  /// In en, this message translates to:
  /// **'Reference range'**
  String get healthTrendReference;

  /// No description provided for @healthTrendPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous result'**
  String get healthTrendPrevious;

  /// No description provided for @healthTrendProvenance.
  ///
  /// In en, this message translates to:
  /// **'Data source'**
  String get healthTrendProvenance;

  /// No description provided for @healthTrendSynthetic.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demonstration values · not a medical result.'**
  String get healthTrendSynthetic;

  /// No description provided for @healthTrendEmpty.
  ///
  /// In en, this message translates to:
  /// **'No compatible verified structured results are available yet.'**
  String get healthTrendEmpty;

  /// No description provided for @familyRecordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Each person’s records require their own verified authorization and consent.'**
  String get familyRecordsDescription;

  /// No description provided for @familyAddMember.
  ///
  /// In en, this message translates to:
  /// **'Add family member'**
  String get familyAddMember;

  /// No description provided for @familyCurrentPatient.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get familyCurrentPatient;

  /// No description provided for @samplePatientName.
  ///
  /// In en, this message translates to:
  /// **'Sample patient'**
  String get samplePatientName;

  /// No description provided for @sampleFamilyMemberA.
  ///
  /// In en, this message translates to:
  /// **'Sample family member A'**
  String get sampleFamilyMemberA;

  /// No description provided for @sampleFamilyMemberB.
  ///
  /// In en, this message translates to:
  /// **'Sample family member B'**
  String get sampleFamilyMemberB;

  /// No description provided for @familyRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get familyRelationship;

  /// No description provided for @familyMother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get familyMother;

  /// No description provided for @familyChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get familyChild;

  /// No description provided for @familyAccessPending.
  ///
  /// In en, this message translates to:
  /// **'Authorization required'**
  String get familyAccessPending;

  /// No description provided for @familyAccessRequest.
  ///
  /// In en, this message translates to:
  /// **'Request access'**
  String get familyAccessRequest;

  /// No description provided for @familyAccessUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Family access is not available in this demo. No access was granted.'**
  String get familyAccessUnavailable;

  /// No description provided for @familyPrivateNotice.
  ///
  /// In en, this message translates to:
  /// **'Relationships or shared phone numbers never grant access to another person’s health records.'**
  String get familyPrivateNotice;

  /// No description provided for @notificationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notifications hide report and test details on the lock screen.'**
  String get notificationPrivacy;

  /// No description provided for @notificationProcessing.
  ///
  /// In en, this message translates to:
  /// **'A sample report is being processed.'**
  String get notificationProcessing;

  /// No description provided for @notificationReady.
  ///
  /// In en, this message translates to:
  /// **'A sample report is ready for verification.'**
  String get notificationReady;

  /// No description provided for @notificationReleased.
  ///
  /// In en, this message translates to:
  /// **'A sample report has been verified and released.'**
  String get notificationReleased;

  /// No description provided for @notificationDownload.
  ///
  /// In en, this message translates to:
  /// **'Secure report access is available after sign-in.'**
  String get notificationDownload;

  /// No description provided for @notificationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Report notifications are not connected in this build.'**
  String get notificationUnavailable;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @reportSearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get reportSearchClear;

  /// No description provided for @paymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments & billing'**
  String get paymentsTitle;

  /// No description provided for @paymentsDemoNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo finance preview · no real charges or payment records.'**
  String get paymentsDemoNotice;

  /// No description provided for @paymentsCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get paymentsCheckout;

  /// No description provided for @paymentsSecureCheckout.
  ///
  /// In en, this message translates to:
  /// **'Secure checkout'**
  String get paymentsSecureCheckout;

  /// No description provided for @paymentsBookingSummary.
  ///
  /// In en, this message translates to:
  /// **'Booking summary'**
  String get paymentsBookingSummary;

  /// No description provided for @paymentsBookingReference.
  ///
  /// In en, this message translates to:
  /// **'Booking reference'**
  String get paymentsBookingReference;

  /// No description provided for @paymentsPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get paymentsPatient;

  /// No description provided for @paymentsAppointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get paymentsAppointment;

  /// No description provided for @paymentsPriceBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Price breakdown'**
  String get paymentsPriceBreakdown;

  /// No description provided for @paymentsServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get paymentsServices;

  /// No description provided for @paymentsDiscount.
  ///
  /// In en, this message translates to:
  /// **'Sample offer'**
  String get paymentsDiscount;

  /// No description provided for @paymentsCollectionFee.
  ///
  /// In en, this message translates to:
  /// **'Collection fee'**
  String get paymentsCollectionFee;

  /// No description provided for @paymentsTaxUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tax details are not included in this demo quote.'**
  String get paymentsTaxUnavailable;

  /// No description provided for @paymentsTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get paymentsTaxLabel;

  /// No description provided for @paymentsEstimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated total'**
  String get paymentsEstimatedTotal;

  /// No description provided for @paymentsQuoteDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Demo estimate only · not a server-confirmed quote.'**
  String get paymentsQuoteDisclosure;

  /// No description provided for @paymentsQuoteExpired.
  ///
  /// In en, this message translates to:
  /// **'This estimate expired. Review the booking again.'**
  String get paymentsQuoteExpired;

  /// No description provided for @paymentsRefreshQuote.
  ///
  /// In en, this message translates to:
  /// **'Refresh estimate'**
  String get paymentsRefreshQuote;

  /// No description provided for @paymentsChangeBooking.
  ///
  /// In en, this message translates to:
  /// **'Change booking'**
  String get paymentsChangeBooking;

  /// No description provided for @paymentsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get paymentsContinue;

  /// No description provided for @paymentsChooseMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose a payment method'**
  String get paymentsChooseMethod;

  /// No description provided for @paymentsSimulatedMethod.
  ///
  /// In en, this message translates to:
  /// **'Simulated · no gateway will open'**
  String get paymentsSimulatedMethod;

  /// No description provided for @paymentsNoCardData.
  ///
  /// In en, this message translates to:
  /// **'Card details are never collected in this demo.'**
  String get paymentsNoCardData;

  /// No description provided for @paymentsStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get paymentsStatus;

  /// No description provided for @paymentsStatusAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Awaiting customer action'**
  String get paymentsStatusAwaiting;

  /// No description provided for @paymentsStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Verification pending'**
  String get paymentsStatusPending;

  /// No description provided for @paymentsStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get paymentsStatusRefunded;

  /// No description provided for @paymentsStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid in demo'**
  String get paymentsStatusPaid;

  /// No description provided for @paymentsStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Not completed'**
  String get paymentsStatusFailed;

  /// No description provided for @paymentsStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get paymentsStatusCancelled;

  /// No description provided for @paymentsStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get paymentsStatusExpired;

  /// No description provided for @paymentsStatusReconciliation.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get paymentsStatusReconciliation;

  /// No description provided for @paymentsSimulatePaid.
  ///
  /// In en, this message translates to:
  /// **'Simulate paid · demo only'**
  String get paymentsSimulatePaid;

  /// No description provided for @paymentsSimulatePending.
  ///
  /// In en, this message translates to:
  /// **'Simulate pending · demo only'**
  String get paymentsSimulatePending;

  /// No description provided for @paymentsSimulateFailed.
  ///
  /// In en, this message translates to:
  /// **'Simulate failure · demo only'**
  String get paymentsSimulateFailed;

  /// No description provided for @paymentsOutcomeDisclosure.
  ///
  /// In en, this message translates to:
  /// **'This is a simulated result. No payment was made or verified.'**
  String get paymentsOutcomeDisclosure;

  /// No description provided for @paymentsLiveFinanceDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Payment and refund statuses reflect records returned by the Mobile API; this screen does not initiate or independently verify a transaction.'**
  String get paymentsLiveFinanceDisclosure;

  /// No description provided for @paymentsRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get paymentsRefreshStatus;

  /// No description provided for @paymentsRetryPayment.
  ///
  /// In en, this message translates to:
  /// **'Try another demo attempt'**
  String get paymentsRetryPayment;

  /// No description provided for @paymentsReturnToBilling.
  ///
  /// In en, this message translates to:
  /// **'Return to billing'**
  String get paymentsReturnToBilling;

  /// No description provided for @paymentsReturnToBooking.
  ///
  /// In en, this message translates to:
  /// **'Return to booking'**
  String get paymentsReturnToBooking;

  /// No description provided for @paymentsBillingCenter.
  ///
  /// In en, this message translates to:
  /// **'Billing center'**
  String get paymentsBillingCenter;

  /// No description provided for @paymentsHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentsHistory;

  /// No description provided for @paymentsInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices & receipts'**
  String get paymentsInvoices;

  /// No description provided for @paymentsRefunds.
  ///
  /// In en, this message translates to:
  /// **'Refund tracking'**
  String get paymentsRefunds;

  /// No description provided for @paymentsBenefits.
  ///
  /// In en, this message translates to:
  /// **'Healthcare benefits'**
  String get paymentsBenefits;

  /// No description provided for @paymentsOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers & coupons'**
  String get paymentsOffers;

  /// No description provided for @paymentsFamilyBilling.
  ///
  /// In en, this message translates to:
  /// **'Family billing'**
  String get paymentsFamilyBilling;

  /// No description provided for @paymentsNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No payment activity yet.'**
  String get paymentsNoActivity;

  /// No description provided for @paymentsNoInvoices.
  ///
  /// In en, this message translates to:
  /// **'No invoices are available.'**
  String get paymentsNoInvoices;

  /// No description provided for @paymentsNoRefunds.
  ///
  /// In en, this message translates to:
  /// **'No refund updates are available.'**
  String get paymentsNoRefunds;

  /// No description provided for @paymentsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search service or branch'**
  String get paymentsSearch;

  /// No description provided for @paymentsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get paymentsFilterAll;

  /// No description provided for @paymentsFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get paymentsFilterPending;

  /// No description provided for @paymentsFilterPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentsFilterPaid;

  /// No description provided for @paymentsFilterFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get paymentsFilterFailed;

  /// No description provided for @paymentsInvoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Receipt details'**
  String get paymentsInvoiceDetails;

  /// No description provided for @paymentsDownloadReceipt.
  ///
  /// In en, this message translates to:
  /// **'Download receipt'**
  String get paymentsDownloadReceipt;

  /// No description provided for @paymentsShareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share receipt'**
  String get paymentsShareReceipt;

  /// No description provided for @paymentsShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this financial document?'**
  String get paymentsShareTitle;

  /// No description provided for @paymentsShareBody.
  ///
  /// In en, this message translates to:
  /// **'Only continue if you trust the person or app receiving it.'**
  String get paymentsShareBody;

  /// No description provided for @paymentsNoPdf.
  ///
  /// In en, this message translates to:
  /// **'A receipt file is not available in this demo. Nothing was downloaded.'**
  String get paymentsNoPdf;

  /// No description provided for @paymentsReceiptPdfUnavailable.
  ///
  /// In en, this message translates to:
  /// **'A receipt PDF is not available from the Mobile API. No file was downloaded.'**
  String get paymentsReceiptPdfUnavailable;

  /// No description provided for @paymentsInvoiceLineItemsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service line items are not provided by the Mobile API.'**
  String get paymentsInvoiceLineItemsUnavailable;

  /// No description provided for @paymentsReceiptPatient.
  ///
  /// In en, this message translates to:
  /// **'Demo patient'**
  String get paymentsReceiptPatient;

  /// No description provided for @paymentsReceiptBranch.
  ///
  /// In en, this message translates to:
  /// **'Sample branch'**
  String get paymentsReceiptBranch;

  /// No description provided for @paymentsReceiptBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get paymentsReceiptBranchLabel;

  /// No description provided for @paymentsReceiptDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get paymentsReceiptDate;

  /// No description provided for @paymentsReceiptService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get paymentsReceiptService;

  /// No description provided for @paymentsReceiptReference.
  ///
  /// In en, this message translates to:
  /// **'Payment reference'**
  String get paymentsReceiptReference;

  /// No description provided for @paymentsReceiptAmount.
  ///
  /// In en, this message translates to:
  /// **'Invoice amount'**
  String get paymentsReceiptAmount;

  /// No description provided for @paymentsReceiptTotal.
  ///
  /// In en, this message translates to:
  /// **'Invoice total'**
  String get paymentsReceiptTotal;

  /// No description provided for @paymentsReceiptDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get paymentsReceiptDiscount;

  /// No description provided for @paymentsReceiptTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get paymentsReceiptTax;

  /// No description provided for @paymentsReceiptFinalAmount.
  ///
  /// In en, this message translates to:
  /// **'Final amount'**
  String get paymentsReceiptFinalAmount;

  /// No description provided for @paymentsTaxNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Tax information is not present in this sample receipt.'**
  String get paymentsTaxNotProvided;

  /// No description provided for @paymentsRefundOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original transaction'**
  String get paymentsRefundOriginal;

  /// No description provided for @paymentsRefundAmount.
  ///
  /// In en, this message translates to:
  /// **'Requested amount'**
  String get paymentsRefundAmount;

  /// No description provided for @paymentsRefundApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved amount'**
  String get paymentsRefundApproved;

  /// No description provided for @paymentsRefundReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get paymentsRefundReason;

  /// No description provided for @paymentsRefundRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get paymentsRefundRequested;

  /// No description provided for @paymentsRefundCompletionUnknown.
  ///
  /// In en, this message translates to:
  /// **'No completion date is available.'**
  String get paymentsRefundCompletionUnknown;

  /// No description provided for @paymentsRefundStatusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Status unverified'**
  String get paymentsRefundStatusUnverified;

  /// No description provided for @paymentsDateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not provided by the Mobile API'**
  String get paymentsDateUnavailable;

  /// No description provided for @paymentsRefundReasonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Reason not provided by the Mobile API'**
  String get paymentsRefundReasonUnavailable;

  /// No description provided for @paymentsBenefitsDescription.
  ///
  /// In en, this message translates to:
  /// **'Explore sample discounts and non-monetary care benefits.'**
  String get paymentsBenefitsDescription;

  /// No description provided for @paymentsLiveBillingDescription.
  ///
  /// In en, this message translates to:
  /// **'Review your patient payment and invoice history.'**
  String get paymentsLiveBillingDescription;

  /// No description provided for @paymentsWalletUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Wallet balance and top-ups are not available.'**
  String get paymentsWalletUnavailable;

  /// No description provided for @paymentsOfferCode.
  ///
  /// In en, this message translates to:
  /// **'Offer code'**
  String get paymentsOfferCode;

  /// No description provided for @paymentsApplyOffer.
  ///
  /// In en, this message translates to:
  /// **'Apply offer'**
  String get paymentsApplyOffer;

  /// No description provided for @paymentsOfferApplied.
  ///
  /// In en, this message translates to:
  /// **'Sample offer applied to this estimate.'**
  String get paymentsOfferApplied;

  /// No description provided for @paymentsRemoveOffer.
  ///
  /// In en, this message translates to:
  /// **'Remove offer'**
  String get paymentsRemoveOffer;

  /// No description provided for @paymentsOfferInvalid.
  ///
  /// In en, this message translates to:
  /// **'This offer is not valid or has expired.'**
  String get paymentsOfferInvalid;

  /// No description provided for @paymentsOfferDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Demo offer only · eligibility and discounts must be verified by the ERP in live mode.'**
  String get paymentsOfferDisclosure;

  /// No description provided for @paymentsFamilyBoundaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Family billing needs authorization'**
  String get paymentsFamilyBoundaryTitle;

  /// No description provided for @paymentsFamilyBoundary.
  ///
  /// In en, this message translates to:
  /// **'A payer is not automatically authorized to view another patient\'s records or financial details.'**
  String get paymentsFamilyBoundary;

  /// No description provided for @paymentsFamilyRoles.
  ///
  /// In en, this message translates to:
  /// **'Patient, booking owner, payer, and invoice recipient may be different people.'**
  String get paymentsFamilyRoles;

  /// No description provided for @paymentsInvoiceRecipient.
  ///
  /// In en, this message translates to:
  /// **'Invoice recipient'**
  String get paymentsInvoiceRecipient;

  /// No description provided for @paymentsNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment notifications'**
  String get paymentsNotificationTitle;

  /// No description provided for @paymentsNotificationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notifications omit patient, service, and amount details by default.'**
  String get paymentsNotificationPrivacy;

  /// No description provided for @paymentsNoNotifications.
  ///
  /// In en, this message translates to:
  /// **'No financial notifications in this demo.'**
  String get paymentsNoNotifications;

  /// No description provided for @paymentsNotificationConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Sample payment confirmed'**
  String get paymentsNotificationConfirmed;

  /// No description provided for @paymentsNotificationPending.
  ///
  /// In en, this message translates to:
  /// **'Sample payment awaiting confirmation'**
  String get paymentsNotificationPending;

  /// No description provided for @paymentsNotificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Sample payment not completed'**
  String get paymentsNotificationFailed;

  /// No description provided for @paymentsNotificationInvoice.
  ///
  /// In en, this message translates to:
  /// **'Sample receipt available'**
  String get paymentsNotificationInvoice;

  /// No description provided for @paymentsNotificationRefund.
  ///
  /// In en, this message translates to:
  /// **'Sample refund update'**
  String get paymentsNotificationRefund;

  /// No description provided for @paymentsSampleUpdate.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get paymentsSampleUpdate;

  /// No description provided for @paymentsRefundUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get paymentsRefundUnderReview;

  /// No description provided for @paymentsRefundApprovedStatus.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get paymentsRefundApprovedStatus;

  /// No description provided for @paymentsRefundInitiated.
  ///
  /// In en, this message translates to:
  /// **'Initiated'**
  String get paymentsRefundInitiated;

  /// No description provided for @paymentsRefundProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get paymentsRefundProcessing;

  /// No description provided for @paymentsRefundCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get paymentsRefundCompleted;

  /// No description provided for @paymentsRefundResultBody.
  ///
  /// In en, this message translates to:
  /// **'The Mobile API confirms that this payment has been refunded.'**
  String get paymentsRefundResultBody;

  /// No description provided for @paymentsRefundRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get paymentsRefundRejected;

  /// No description provided for @paymentsRefundFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get paymentsRefundFailed;

  /// No description provided for @paymentsSampleOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'A little more care, for less'**
  String get paymentsSampleOfferTitle;

  /// No description provided for @paymentsSampleOfferDescription.
  ///
  /// In en, this message translates to:
  /// **'Sample 10% offer on eligible demo bookings.'**
  String get paymentsSampleOfferDescription;

  /// No description provided for @paymentsDateFilter.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get paymentsDateFilter;

  /// No description provided for @paymentsLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get paymentsLast30Days;

  /// No description provided for @paymentsMethodUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get paymentsMethodUpi;

  /// No description provided for @paymentsMethodDebitCard.
  ///
  /// In en, this message translates to:
  /// **'Debit card'**
  String get paymentsMethodDebitCard;

  /// No description provided for @paymentsMethodCreditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get paymentsMethodCreditCard;

  /// No description provided for @paymentsMethodNetBanking.
  ///
  /// In en, this message translates to:
  /// **'Net banking'**
  String get paymentsMethodNetBanking;

  /// No description provided for @paymentsSampleReference.
  ///
  /// In en, this message translates to:
  /// **'Demo preview'**
  String get paymentsSampleReference;

  /// No description provided for @paymentsNotSelected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get paymentsNotSelected;

  /// No description provided for @paymentsResultSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo result · paid'**
  String get paymentsResultSuccessTitle;

  /// No description provided for @paymentsResultPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirmation is pending'**
  String get paymentsResultPendingTitle;

  /// No description provided for @paymentsResultFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment was not completed'**
  String get paymentsResultFailedTitle;

  /// No description provided for @paymentsStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentsStatusConfirmed;

  /// No description provided for @paymentsStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Status unavailable'**
  String get paymentsStatusUnavailable;

  /// No description provided for @paymentsStatusUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'We could not retrieve a payment status. Check billing or contact support before trying again.'**
  String get paymentsStatusUnavailableBody;

  /// No description provided for @paymentsResultSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'This was a simulated outcome. No real payment or booking was created.'**
  String get paymentsResultSuccessBody;

  /// No description provided for @paymentsResultPendingBody.
  ///
  /// In en, this message translates to:
  /// **'We cannot confirm a payment yet. Check again later; do not start a second payment.'**
  String get paymentsResultPendingBody;

  /// No description provided for @paymentsResultFailedBody.
  ///
  /// In en, this message translates to:
  /// **'This sample attempt did not complete. No real charge was made.'**
  String get paymentsResultFailedBody;

  /// No description provided for @paymentsPaymentReference.
  ///
  /// In en, this message translates to:
  /// **'Payment reference'**
  String get paymentsPaymentReference;

  /// No description provided for @paymentsViewReceipt.
  ///
  /// In en, this message translates to:
  /// **'View sample receipt'**
  String get paymentsViewReceipt;

  /// No description provided for @paymentsSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get paymentsSupport;

  /// No description provided for @collectionHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home collection'**
  String get collectionHomeTitle;

  /// No description provided for @collectionHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Quality Diagnostics, at Your Doorstep'**
  String get collectionHeroTitle;

  /// No description provided for @collectionHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Book eligible diagnostic services from home with a clear request and status journey.'**
  String get collectionHeroBody;

  /// No description provided for @collectionBookNow.
  ///
  /// In en, this message translates to:
  /// **'Book home collection'**
  String get collectionBookNow;

  /// No description provided for @collectionExploreTests.
  ///
  /// In en, this message translates to:
  /// **'Explore tests'**
  String get collectionExploreTests;

  /// No description provided for @collectionEyebrow.
  ///
  /// In en, this message translates to:
  /// **'CARE, AT HOME'**
  String get collectionEyebrow;

  /// No description provided for @collectionHeroDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo preview · no real collection is booked.'**
  String get collectionHeroDemoNote;

  /// No description provided for @collectionPopularTests.
  ///
  /// In en, this message translates to:
  /// **'Popular tests'**
  String get collectionPopularTests;

  /// No description provided for @collectionSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get collectionSeeAll;

  /// No description provided for @collectionSampleData.
  ///
  /// In en, this message translates to:
  /// **'sample'**
  String get collectionSampleData;

  /// No description provided for @collectionSelectTest.
  ///
  /// In en, this message translates to:
  /// **'Choose test'**
  String get collectionSelectTest;

  /// No description provided for @collectionCatalogUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tests could not be loaded'**
  String get collectionCatalogUnavailable;

  /// No description provided for @collectionRetryOrExplore.
  ///
  /// In en, this message translates to:
  /// **'Try loading the catalogue again or explore available services.'**
  String get collectionRetryOrExplore;

  /// No description provided for @collectionNoEligibleTests.
  ///
  /// In en, this message translates to:
  /// **'No home-eligible tests are available'**
  String get collectionNoEligibleTests;

  /// No description provided for @collectionEligibilityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Home collection eligibility must be provided by the diagnostic catalogue.'**
  String get collectionEligibilityUnavailable;

  /// No description provided for @collectionHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'How home collection works'**
  String get collectionHowItWorks;

  /// No description provided for @collectionHowItWorksBody.
  ///
  /// In en, this message translates to:
  /// **'A simple request, with confirmation from the diagnostic branch.'**
  String get collectionHowItWorksBody;

  /// No description provided for @collectionStepChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose your tests'**
  String get collectionStepChoose;

  /// No description provided for @collectionStepChooseBody.
  ///
  /// In en, this message translates to:
  /// **'Browse the current diagnostic catalogue and select tests.'**
  String get collectionStepChooseBody;

  /// No description provided for @collectionStepAddress.
  ///
  /// In en, this message translates to:
  /// **'Add your collection address'**
  String get collectionStepAddress;

  /// No description provided for @collectionStepAddressBody.
  ///
  /// In en, this message translates to:
  /// **'Enter a serviceable address. The branch must confirm availability.'**
  String get collectionStepAddressBody;

  /// No description provided for @collectionStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Choose a preferred window'**
  String get collectionStepConfirm;

  /// No description provided for @collectionStepConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'A preferred window is a request, not a confirmed appointment.'**
  String get collectionStepConfirmBody;

  /// No description provided for @collectionWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Care with clarity'**
  String get collectionWhyTitle;

  /// No description provided for @collectionWhyBody.
  ///
  /// In en, this message translates to:
  /// **'See the branch, request status, and verified updates in one place. No live staff location is shown.'**
  String get collectionWhyBody;

  /// No description provided for @collectionCoverageTitle.
  ///
  /// In en, this message translates to:
  /// **'Check collection coverage'**
  String get collectionCoverageTitle;

  /// No description provided for @collectionCoverageBody.
  ///
  /// In en, this message translates to:
  /// **'Branch and PIN-code matching is shown only when supported by verified service data.'**
  String get collectionCoverageBody;

  /// No description provided for @collectionAddresses.
  ///
  /// In en, this message translates to:
  /// **'Manage addresses'**
  String get collectionAddresses;

  /// No description provided for @collectionDefaultAddress.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get collectionDefaultAddress;

  /// No description provided for @collectionSetDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get collectionSetDefault;

  /// No description provided for @collectionAddressHomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get collectionAddressHomeLabel;

  /// No description provided for @collectionAddressWorkLabel.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get collectionAddressWorkLabel;

  /// No description provided for @collectionAddressOtherLabel.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get collectionAddressOtherLabel;

  /// No description provided for @collectionUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your next collection'**
  String get collectionUpcomingTitle;

  /// No description provided for @collectionUpcomingBody.
  ///
  /// In en, this message translates to:
  /// **'Only your account\'s home collection requests are shown.'**
  String get collectionUpcomingBody;

  /// No description provided for @collectionPrivateBookings.
  ///
  /// In en, this message translates to:
  /// **'Your collections are private'**
  String get collectionPrivateBookings;

  /// No description provided for @collectionPrivateBookingsBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view home collection requests linked to your account.'**
  String get collectionPrivateBookingsBody;

  /// No description provided for @collectionNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming collections'**
  String get collectionNoUpcoming;

  /// No description provided for @collectionNoUpcomingBody.
  ///
  /// In en, this message translates to:
  /// **'A home collection request will appear here after it is created.'**
  String get collectionNoUpcomingBody;

  /// No description provided for @collectionPreparationTitle.
  ///
  /// In en, this message translates to:
  /// **'Preparation guidance'**
  String get collectionPreparationTitle;

  /// No description provided for @collectionPreparationBody.
  ///
  /// In en, this message translates to:
  /// **'Follow only the verified instructions for the selected test.'**
  String get collectionPreparationBody;

  /// No description provided for @collectionPreparationQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where can I find preparation instructions?'**
  String get collectionPreparationQuestion;

  /// No description provided for @collectionPreparationAnswer.
  ///
  /// In en, this message translates to:
  /// **'Preparation requirements vary by test. Review the selected test\'s published instructions or contact the diagnostic branch. This app does not provide medical advice.'**
  String get collectionPreparationAnswer;

  /// No description provided for @collectionFaqQuestion.
  ///
  /// In en, this message translates to:
  /// **'Is my preferred collection time confirmed?'**
  String get collectionFaqQuestion;

  /// No description provided for @collectionFaqAnswer.
  ///
  /// In en, this message translates to:
  /// **'No. A preferred window is a request until the diagnostic branch confirms it. Do not rely on an unconfirmed time.'**
  String get collectionFaqAnswer;

  /// No description provided for @collectionCartConflict.
  ///
  /// In en, this message translates to:
  /// **'This test could not be added. Review your current booking cart first.'**
  String get collectionCartConflict;

  /// No description provided for @collectionAddressesIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a saved address or add one for this demo session.'**
  String get collectionAddressesIntro;

  /// No description provided for @collectionAddressesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Saved addresses are unavailable until an approved patient address service is connected.'**
  String get collectionAddressesUnavailable;

  /// No description provided for @collectionAddressDemoNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo addresses are fictional and remain in memory for this app session only. They are not sent to a service.'**
  String get collectionAddressDemoNotice;

  /// No description provided for @collectionAddAddress.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get collectionAddAddress;

  /// No description provided for @collectionEditAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit address'**
  String get collectionEditAddress;

  /// No description provided for @collectionDeleteAddress.
  ///
  /// In en, this message translates to:
  /// **'Delete address'**
  String get collectionDeleteAddress;

  /// No description provided for @collectionDeleteAddressConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this address from this demo session?'**
  String get collectionDeleteAddressConfirm;

  /// No description provided for @collectionAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address label'**
  String get collectionAddressLabel;

  /// No description provided for @collectionCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get collectionCity;

  /// No description provided for @collectionFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a value to continue.'**
  String get collectionFieldRequired;

  /// No description provided for @collectionChooseSavedAddress.
  ///
  /// In en, this message translates to:
  /// **'Choose a saved address'**
  String get collectionChooseSavedAddress;

  /// No description provided for @collectionPatientTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient for collection'**
  String get collectionPatientTitle;

  /// No description provided for @collectionPatientDemoNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo mode uses a synthetic patient context. No patient identity is verified.'**
  String get collectionPatientDemoNotice;

  /// No description provided for @collectionCurrentPatient.
  ///
  /// In en, this message translates to:
  /// **'Current account'**
  String get collectionCurrentPatient;

  /// No description provided for @collectionCurrentPatientBody.
  ///
  /// In en, this message translates to:
  /// **'The authenticated account determines patient ownership. In demo mode this is a sample identity.'**
  String get collectionCurrentPatientBody;

  /// No description provided for @collectionFamilyPatient.
  ///
  /// In en, this message translates to:
  /// **'Another family member'**
  String get collectionFamilyPatient;

  /// No description provided for @collectionFamilyPatientBody.
  ///
  /// In en, this message translates to:
  /// **'Family records are unavailable until verified consent and authorization are supported.'**
  String get collectionFamilyPatientBody;

  /// No description provided for @collectionFamilyConsentBoundary.
  ///
  /// In en, this message translates to:
  /// **'A relationship or shared mobile number does not grant access. Live family booking requires backend-verified consent.'**
  String get collectionFamilyConsentBoundary;

  /// No description provided for @collectionContinueForCurrent.
  ///
  /// In en, this message translates to:
  /// **'Continue for this account'**
  String get collectionContinueForCurrent;

  /// No description provided for @collectionHistory.
  ///
  /// In en, this message translates to:
  /// **'Collection history'**
  String get collectionHistory;

  /// No description provided for @collectionHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Collection history could not be loaded.'**
  String get collectionHistoryUnavailable;

  /// No description provided for @collectionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search collections'**
  String get collectionSearch;

  /// No description provided for @collectionFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get collectionFilterAll;

  /// No description provided for @collectionFilterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get collectionFilterUpcoming;

  /// No description provided for @collectionFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get collectionFilterPending;

  /// No description provided for @collectionFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get collectionFilterCompleted;

  /// No description provided for @collectionFilterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get collectionFilterCancelled;

  /// No description provided for @collectionNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No matching collections'**
  String get collectionNoHistory;

  /// No description provided for @collectionNoHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Try another filter or search term.'**
  String get collectionNoHistoryBody;

  /// No description provided for @collectionTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection details'**
  String get collectionTrackingTitle;

  /// No description provided for @collectionAppointmentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This collection is unavailable or not authorized for this account.'**
  String get collectionAppointmentUnavailable;

  /// No description provided for @collectionDateToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Date to be confirmed'**
  String get collectionDateToConfirm;

  /// No description provided for @collectionStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get collectionStatusPending;

  /// No description provided for @collectionStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Booking confirmed'**
  String get collectionStatusConfirmed;

  /// No description provided for @collectionStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Collection staff assigned'**
  String get collectionStatusAssigned;

  /// No description provided for @collectionStatusOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'Staff on the way'**
  String get collectionStatusOnTheWay;

  /// No description provided for @collectionStatusArrived.
  ///
  /// In en, this message translates to:
  /// **'Staff arrived'**
  String get collectionStatusArrived;

  /// No description provided for @collectionStatusCollected.
  ///
  /// In en, this message translates to:
  /// **'Sample collected'**
  String get collectionStatusCollected;

  /// No description provided for @collectionStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'Sample received at laboratory'**
  String get collectionStatusReceived;

  /// No description provided for @collectionStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Sample processing'**
  String get collectionStatusProcessing;

  /// No description provided for @collectionStatusReportReady.
  ///
  /// In en, this message translates to:
  /// **'Report ready'**
  String get collectionStatusReportReady;

  /// No description provided for @collectionStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Collection unsuccessful'**
  String get collectionStatusFailed;

  /// No description provided for @collectionSampleDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo record · not a real collection, appointment, staff assignment, or medical result.'**
  String get collectionSampleDisclosure;

  /// No description provided for @collectionPreferredDate.
  ///
  /// In en, this message translates to:
  /// **'Preferred collection'**
  String get collectionPreferredDate;

  /// No description provided for @collectionTimeline.
  ///
  /// In en, this message translates to:
  /// **'Status updates'**
  String get collectionTimeline;

  /// No description provided for @collectionTimelineOnlyCurrent.
  ///
  /// In en, this message translates to:
  /// **'Only the latest status is available from the connected booking record. Event history is not provided.'**
  String get collectionTimelineOnlyCurrent;

  /// No description provided for @collectionStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection professional'**
  String get collectionStaffTitle;

  /// No description provided for @collectionStaffUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Staff assignment details are not available. No staff location or private contact is shown.'**
  String get collectionStaffUnavailable;

  /// No description provided for @collectionCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel collection request?'**
  String get collectionCancelTitle;

  /// No description provided for @collectionCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Cancellation is sent only through the supported booking service. A refund is not guaranteed by this action.'**
  String get collectionCancelBody;

  /// No description provided for @collectionCancelReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get collectionCancelReason;

  /// No description provided for @collectionCancellationSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Cancellation request submitted to the booking service.'**
  String get collectionCancellationSubmitted;

  /// No description provided for @collectionActionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This action is unavailable for this collection.'**
  String get collectionActionUnavailable;

  /// No description provided for @collectionRescheduleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Rescheduling is unavailable until an approved patient reschedule service is connected.'**
  String get collectionRescheduleUnavailable;

  /// No description provided for @collectionPreferredWindow.
  ///
  /// In en, this message translates to:
  /// **'Choose a preferred window'**
  String get collectionPreferredWindow;

  /// No description provided for @collectionReschedulePending.
  ///
  /// In en, this message translates to:
  /// **'Demo request updated. The preferred window is not a confirmed appointment.'**
  String get collectionReschedulePending;

  /// No description provided for @collectionRequestReschedule.
  ///
  /// In en, this message translates to:
  /// **'Request another time'**
  String get collectionRequestReschedule;

  /// No description provided for @collectionNoGpsDisclosure.
  ///
  /// In en, this message translates to:
  /// **'No live GPS tracking or estimated arrival time is available.'**
  String get collectionNoGpsDisclosure;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @accountDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get accountDashboardTitle;

  /// No description provided for @accountLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get accountLanguage;

  /// No description provided for @accountEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get accountEnglish;

  /// No description provided for @accountDashboardHeading.
  ///
  /// In en, this message translates to:
  /// **'Care, organized around you'**
  String get accountDashboardHeading;

  /// No description provided for @accountDashboardBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile and account tools in one private space.'**
  String get accountDashboardBody;

  /// No description provided for @accountDemoIdentity.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo profile · no real patient account'**
  String get accountDemoIdentity;

  /// No description provided for @accountVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified account'**
  String get accountVerified;

  /// No description provided for @accountVerificationPending.
  ///
  /// In en, this message translates to:
  /// **'Verification is not available in this demo'**
  String get accountVerificationPending;

  /// No description provided for @accountPrimaryBranch.
  ///
  /// In en, this message translates to:
  /// **'Primary branch'**
  String get accountPrimaryBranch;

  /// No description provided for @accountBranchNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not provided by the connected profile service'**
  String get accountBranchNotSet;

  /// No description provided for @accountEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get accountEditProfile;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get accountSettings;

  /// No description provided for @accountProfileCompletion.
  ///
  /// In en, this message translates to:
  /// **'Profile basics'**
  String get accountProfileCompletion;

  /// No description provided for @accountProfileCompletionBody.
  ///
  /// In en, this message translates to:
  /// **'Optional contact details only. Health information is never required for completion.'**
  String get accountProfileCompletionBody;

  /// No description provided for @accountMyHealthRecords.
  ///
  /// In en, this message translates to:
  /// **'Health records'**
  String get accountMyHealthRecords;

  /// No description provided for @accountMyAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get accountMyAppointments;

  /// No description provided for @accountMyFamily.
  ///
  /// In en, this message translates to:
  /// **'Family health'**
  String get accountMyFamily;

  /// No description provided for @accountHomeCollection.
  ///
  /// In en, this message translates to:
  /// **'Home collection'**
  String get accountHomeCollection;

  /// No description provided for @accountPaymentsInvoices.
  ///
  /// In en, this message translates to:
  /// **'Payments and invoices'**
  String get accountPaymentsInvoices;

  /// No description provided for @accountSavedAddresses.
  ///
  /// In en, this message translates to:
  /// **'Saved addresses'**
  String get accountSavedAddresses;

  /// No description provided for @accountNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get accountNotificationSettings;

  /// No description provided for @accountHelpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get accountHelpSupport;

  /// No description provided for @accountHealthProfile.
  ///
  /// In en, this message translates to:
  /// **'Health profile'**
  String get accountHealthProfile;

  /// No description provided for @accountEditProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get accountEditProfileTitle;

  /// No description provided for @accountEditProfileBody.
  ///
  /// In en, this message translates to:
  /// **'You can edit these synthetic details in this demo session only.'**
  String get accountEditProfileBody;

  /// No description provided for @accountPatientIdImmutable.
  ///
  /// In en, this message translates to:
  /// **'Patient ID is an identity field and cannot be changed here.'**
  String get accountPatientIdImmutable;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get accountName;

  /// No description provided for @accountNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get accountNameRequired;

  /// No description provided for @accountEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get accountEmailOptional;

  /// No description provided for @accountEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address or leave it blank.'**
  String get accountEmailInvalid;

  /// No description provided for @accountEmergencyContactOptional.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact (optional)'**
  String get accountEmergencyContactOptional;

  /// No description provided for @accountEmergencyContactInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid contact number or leave it blank.'**
  String get accountEmergencyContactInvalid;

  /// No description provided for @accountDiscardEditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get accountDiscardEditsTitle;

  /// No description provided for @accountDiscardEditsBody.
  ///
  /// In en, this message translates to:
  /// **'Your unsaved profile changes will be lost.'**
  String get accountDiscardEditsBody;

  /// No description provided for @accountSavedDemo.
  ///
  /// In en, this message translates to:
  /// **'Saved in this demo session only. Nothing was sent.'**
  String get accountSavedDemo;

  /// No description provided for @accountLiveEditingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Profile editing is unavailable until an approved patient update and verification service is connected.'**
  String get accountLiveEditingUnavailable;

  /// No description provided for @accountHealthProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Health profile'**
  String get accountHealthProfileTitle;

  /// No description provided for @accountSelfReportedNotice.
  ///
  /// In en, this message translates to:
  /// **'Optional, self-reported information. It is not clinician-verified and is stored only in this demo session.'**
  String get accountSelfReportedNotice;

  /// No description provided for @accountHealthEmpty.
  ///
  /// In en, this message translates to:
  /// **'No health details have been entered.'**
  String get accountHealthEmpty;

  /// No description provided for @accountBloodGroupOptional.
  ///
  /// In en, this message translates to:
  /// **'Blood group (optional)'**
  String get accountBloodGroupOptional;

  /// No description provided for @accountBloodGroupInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a recognized blood group such as A+, B-, AB+, or O-.'**
  String get accountBloodGroupInvalid;

  /// No description provided for @accountHeightCmOptional.
  ///
  /// In en, this message translates to:
  /// **'Height in cm (optional)'**
  String get accountHeightCmOptional;

  /// No description provided for @accountWeightKgOptional.
  ///
  /// In en, this message translates to:
  /// **'Weight in kg (optional)'**
  String get accountWeightKgOptional;

  /// No description provided for @accountAllergiesOptional.
  ///
  /// In en, this message translates to:
  /// **'Allergies (optional)'**
  String get accountAllergiesOptional;

  /// No description provided for @accountConditionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Existing conditions (optional)'**
  String get accountConditionsOptional;

  /// No description provided for @accountMedicationsOptional.
  ///
  /// In en, this message translates to:
  /// **'Current medications (optional)'**
  String get accountMedicationsOptional;

  /// No description provided for @accountMedicalNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Relevant notes (optional)'**
  String get accountMedicalNotesOptional;

  /// No description provided for @accountHeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a height between 30 and 270 cm.'**
  String get accountHeightInvalid;

  /// No description provided for @accountWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between 2 and 500 kg.'**
  String get accountWeightInvalid;

  /// No description provided for @accountHealthSavedDemo.
  ///
  /// In en, this message translates to:
  /// **'Health profile saved only in this demo session.'**
  String get accountHealthSavedDemo;

  /// No description provided for @accountFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Family health'**
  String get accountFamilyTitle;

  /// No description provided for @accountFamilyBody.
  ///
  /// In en, this message translates to:
  /// **'Manage relationships separately from identity and access permissions.'**
  String get accountFamilyBody;

  /// No description provided for @accountFamilyAccessNotice.
  ///
  /// In en, this message translates to:
  /// **'Adding a relationship does not link an account or grant access to reports, appointments, or billing.'**
  String get accountFamilyAccessNotice;

  /// No description provided for @accountFamilyName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get accountFamilyName;

  /// No description provided for @accountRelationshipParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get accountRelationshipParent;

  /// No description provided for @accountRelationshipSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get accountRelationshipSpouse;

  /// No description provided for @accountRelationshipOther.
  ///
  /// In en, this message translates to:
  /// **'Other family member'**
  String get accountRelationshipOther;

  /// No description provided for @accountFamilyAddDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo-only entry. No patient ID, phone number, or medical data is requested or linked.'**
  String get accountFamilyAddDisclaimer;

  /// No description provided for @accountFamilyUnlinked.
  ///
  /// In en, this message translates to:
  /// **'Not linked'**
  String get accountFamilyUnlinked;

  /// No description provided for @accountFamilyLinkPending.
  ///
  /// In en, this message translates to:
  /// **'Link request pending'**
  String get accountFamilyLinkPending;

  /// No description provided for @accountFamilyLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked identity'**
  String get accountFamilyLinked;

  /// No description provided for @accountConsentNone.
  ///
  /// In en, this message translates to:
  /// **'No authorization'**
  String get accountConsentNone;

  /// No description provided for @accountConsentPending.
  ///
  /// In en, this message translates to:
  /// **'Authorization pending'**
  String get accountConsentPending;

  /// No description provided for @accountConsentGranted.
  ///
  /// In en, this message translates to:
  /// **'Authorization granted'**
  String get accountConsentGranted;

  /// No description provided for @accountConsentRevoked.
  ///
  /// In en, this message translates to:
  /// **'Authorization revoked'**
  String get accountConsentRevoked;

  /// No description provided for @accountRequestAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Request authorization'**
  String get accountRequestAuthorization;

  /// No description provided for @accountAuthorizationPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verified consent'**
  String get accountAuthorizationPending;

  /// No description provided for @accountWithdrawAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get accountWithdrawAuthorization;

  /// No description provided for @accountRevokeAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Revoke access'**
  String get accountRevokeAuthorization;

  /// No description provided for @accountNoFamilyRecords.
  ///
  /// In en, this message translates to:
  /// **'No family records are available. Verified identity, consent, and backend authorization are required.'**
  String get accountNoFamilyRecords;

  /// No description provided for @accountRequestSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Demo request marked pending. No access was granted.'**
  String get accountRequestSubmitted;

  /// No description provided for @accountRequestWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Demo request withdrawn. No family access is active.'**
  String get accountRequestWithdrawn;

  /// No description provided for @accountFamilySavedDemo.
  ///
  /// In en, this message translates to:
  /// **'Family relationship added only to this demo session.'**
  String get accountFamilySavedDemo;

  /// No description provided for @accountRelationshipSpouseLabel.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get accountRelationshipSpouseLabel;

  /// No description provided for @accountRelationshipChildLabel.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get accountRelationshipChildLabel;

  /// No description provided for @accountSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Account security'**
  String get accountSecurityTitle;

  /// No description provided for @accountSecurityIntro.
  ///
  /// In en, this message translates to:
  /// **'Sensitive account actions remain unavailable until the required verified services are connected.'**
  String get accountSecurityIntro;

  /// No description provided for @accountPasswordChangeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Password changes require an approved reauthentication service.'**
  String get accountPasswordChangeUnavailable;

  /// No description provided for @accountMobileChangeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Mobile number changes require server-side verification.'**
  String get accountMobileChangeUnavailable;

  /// No description provided for @accountEmailVerificationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Email verification is not connected.'**
  String get accountEmailVerificationUnavailable;

  /// No description provided for @accountSessionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Active-session management is not available.'**
  String get accountSessionsUnavailable;

  /// No description provided for @accountGlobalSignoutUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Global sign-out is not supported. Signing out here clears this device\'s local session.'**
  String get accountGlobalSignoutUnavailable;

  /// No description provided for @accountDeleteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Account deletion requests require a verified service and retention review.'**
  String get accountDeleteUnavailable;

  /// No description provided for @accountRecovery.
  ///
  /// In en, this message translates to:
  /// **'Account recovery'**
  String get accountRecovery;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out on this device'**
  String get accountSignOut;

  /// No description provided for @accountSignOutError.
  ///
  /// In en, this message translates to:
  /// **'Local sign-out was completed, but server revocation could not be confirmed.'**
  String get accountSignOutError;

  /// No description provided for @accountLocalSignOutFailed.
  ///
  /// In en, this message translates to:
  /// **'This device could not confirm that its stored credentials were removed. Do not assume the session has ended.'**
  String get accountLocalSignOutFailed;

  /// No description provided for @accountNotificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get accountNotificationPreferences;

  /// No description provided for @accountNotificationsIntro.
  ///
  /// In en, this message translates to:
  /// **'These switches update only this synthetic demo session. System notification permission and server delivery are not connected.'**
  String get accountNotificationsIntro;

  /// No description provided for @accountEssentialNotifications.
  ///
  /// In en, this message translates to:
  /// **'Service updates'**
  String get accountEssentialNotifications;

  /// No description provided for @accountBookingUpdates.
  ///
  /// In en, this message translates to:
  /// **'Booking confirmations'**
  String get accountBookingUpdates;

  /// No description provided for @accountAppointmentReminders.
  ///
  /// In en, this message translates to:
  /// **'Appointment reminders'**
  String get accountAppointmentReminders;

  /// No description provided for @accountCollectionUpdates.
  ///
  /// In en, this message translates to:
  /// **'Home collection updates'**
  String get accountCollectionUpdates;

  /// No description provided for @accountReportAvailability.
  ///
  /// In en, this message translates to:
  /// **'Report availability'**
  String get accountReportAvailability;

  /// No description provided for @accountPaymentUpdates.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmations'**
  String get accountPaymentUpdates;

  /// No description provided for @accountRefundUpdates.
  ///
  /// In en, this message translates to:
  /// **'Refund updates'**
  String get accountRefundUpdates;

  /// No description provided for @accountPromotionalNotifications.
  ///
  /// In en, this message translates to:
  /// **'Optional messages'**
  String get accountPromotionalNotifications;

  /// No description provided for @accountHealthOffers.
  ///
  /// In en, this message translates to:
  /// **'Health offers'**
  String get accountHealthOffers;

  /// No description provided for @accountMarketingMessages.
  ///
  /// In en, this message translates to:
  /// **'Promotional messages'**
  String get accountMarketingMessages;

  /// No description provided for @accountDemoPreferencesSaved.
  ///
  /// In en, this message translates to:
  /// **'Preference saved in this demo session only.'**
  String get accountDemoPreferencesSaved;

  /// No description provided for @accountPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and consent'**
  String get accountPrivacyTitle;

  /// No description provided for @accountPrivacyOverview.
  ///
  /// In en, this message translates to:
  /// **'Privacy controls are not a substitute for verified backend enforcement or legal review.'**
  String get accountPrivacyOverview;

  /// No description provided for @accountPrivacyControls.
  ///
  /// In en, this message translates to:
  /// **'Available controls'**
  String get accountPrivacyControls;

  /// No description provided for @accountDataAccess.
  ///
  /// In en, this message translates to:
  /// **'Account data access'**
  String get accountDataAccess;

  /// No description provided for @accountFamilyConsent.
  ///
  /// In en, this message translates to:
  /// **'Family sharing and consent'**
  String get accountFamilyConsent;

  /// No description provided for @accountLocationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Location is not used by this profile experience.'**
  String get accountLocationPrivacy;

  /// No description provided for @accountLockScreenPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Sensitive health details are not shown in notification previews.'**
  String get accountLockScreenPrivacy;

  /// No description provided for @accountDeleteRequestUnavailable.
  ///
  /// In en, this message translates to:
  /// **'A verified account-deletion request service is not connected.'**
  String get accountDeleteRequestUnavailable;

  /// No description provided for @accountCorrectionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'A patient data-correction service is not connected.'**
  String get accountCorrectionUnavailable;

  /// No description provided for @accountLegalDocumentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Approved privacy and terms documents are not configured in this build.'**
  String get accountLegalDocumentsUnavailable;

  /// No description provided for @accountLegalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Technical UI controls do not establish legal compliance. Privacy/legal review and backend consent records are required.'**
  String get accountLegalDisclaimer;

  /// No description provided for @accountPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get accountPrivacyPolicy;

  /// No description provided for @accountTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get accountTerms;

  /// No description provided for @accountSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get accountSupportTitle;

  /// No description provided for @accountSupportIntro.
  ///
  /// In en, this message translates to:
  /// **'Browse common support topics. Contact details and ticket submission are not connected.'**
  String get accountSupportIntro;

  /// No description provided for @accountNoVerifiedContact.
  ///
  /// In en, this message translates to:
  /// **'No verified branch phone number, email, or operating hours are available in this build.'**
  String get accountNoVerifiedContact;

  /// No description provided for @accountSupportBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings and appointments'**
  String get accountSupportBookings;

  /// No description provided for @accountSupportReports.
  ///
  /// In en, this message translates to:
  /// **'Reports and records'**
  String get accountSupportReports;

  /// No description provided for @accountSupportBilling.
  ///
  /// In en, this message translates to:
  /// **'Payments and refunds'**
  String get accountSupportBilling;

  /// No description provided for @accountSupportCollection.
  ///
  /// In en, this message translates to:
  /// **'Home collection'**
  String get accountSupportCollection;

  /// No description provided for @accountSupportTicketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Support tickets are unavailable until an approved support service is connected.'**
  String get accountSupportTicketUnavailable;

  /// No description provided for @accountSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to access private account information.'**
  String get accountSignInRequired;

  /// No description provided for @accountGuestRestricted.
  ///
  /// In en, this message translates to:
  /// **'Guest preview does not include private profile, health, or family information.'**
  String get accountGuestRestricted;

  /// No description provided for @accountOpenSignIn.
  ///
  /// In en, this message translates to:
  /// **'Go to sign in'**
  String get accountOpenSignIn;

  /// No description provided for @accountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This feature is unavailable until an approved patient service is connected.'**
  String get accountUnavailable;

  /// No description provided for @notificationHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationHubTitle;

  /// No description provided for @notificationHeroEyebrow.
  ///
  /// In en, this message translates to:
  /// **'YOUR CARE, IN ONE PLACE'**
  String get notificationHeroEyebrow;

  /// No description provided for @notificationHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Updates that matter'**
  String get notificationHeroTitle;

  /// No description provided for @notificationUnreadSummary.
  ///
  /// In en, this message translates to:
  /// **'Unread updates: {count}'**
  String notificationUnreadSummary(int count);

  /// No description provided for @notificationPrivacyBanner.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get notificationPrivacyBanner;

  /// No description provided for @notificationPushDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'Push previews and real delivery are disabled. This demo contains synthetic in-app examples only.'**
  String get notificationPushDisabledBody;

  /// No description provided for @notificationCategoryAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get notificationCategoryAppointments;

  /// No description provided for @notificationCategoryReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get notificationCategoryReports;

  /// No description provided for @notificationCategoryPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get notificationCategoryPayments;

  /// No description provided for @notificationCategoryCollection.
  ///
  /// In en, this message translates to:
  /// **'Home collection'**
  String get notificationCategoryCollection;

  /// No description provided for @notificationCategoryAccount.
  ///
  /// In en, this message translates to:
  /// **'Account & security'**
  String get notificationCategoryAccount;

  /// No description provided for @notificationCategoryOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers & updates'**
  String get notificationCategoryOffers;

  /// No description provided for @notificationFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationFilterAll;

  /// No description provided for @notificationRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent updates'**
  String get notificationRecentTitle;

  /// No description provided for @notificationMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationMarkAllRead;

  /// No description provided for @notificationMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get notificationMarkRead;

  /// No description provided for @notificationMarkUnread.
  ///
  /// In en, this message translates to:
  /// **'Mark as unread'**
  String get notificationMarkUnread;

  /// No description provided for @notificationDemoLabel.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo example · no message was sent'**
  String get notificationDemoLabel;

  /// No description provided for @notificationEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get notificationEmptyTitle;

  /// No description provided for @notificationEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'New updates for this demo account will appear here.'**
  String get notificationEmptyBody;

  /// No description provided for @notificationLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Notifications could not be loaded.'**
  String get notificationLoadFailed;

  /// No description provided for @notificationLoadOlder.
  ///
  /// In en, this message translates to:
  /// **'Load older updates'**
  String get notificationLoadOlder;

  /// No description provided for @notificationLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Older updates could not be loaded. Try again.'**
  String get notificationLoadMoreFailed;

  /// No description provided for @notificationUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'This notification could not be updated.'**
  String get notificationUpdateFailed;

  /// No description provided for @notificationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Update details'**
  String get notificationDetailsTitle;

  /// No description provided for @notificationDestinationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This update is unavailable'**
  String get notificationDestinationUnavailable;

  /// No description provided for @notificationNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'It may have expired or may not belong to this account.'**
  String get notificationNoLongerAvailable;

  /// No description provided for @notificationDetailPrivacy.
  ///
  /// In en, this message translates to:
  /// **'This update contains no report result, diagnosis, patient identifier, or payment detail.'**
  String get notificationDetailPrivacy;

  /// No description provided for @notificationActionAppointments.
  ///
  /// In en, this message translates to:
  /// **'View appointments'**
  String get notificationActionAppointments;

  /// No description provided for @notificationActionRecords.
  ///
  /// In en, this message translates to:
  /// **'Open health records'**
  String get notificationActionRecords;

  /// No description provided for @notificationActionBilling.
  ///
  /// In en, this message translates to:
  /// **'Open billing'**
  String get notificationActionBilling;

  /// No description provided for @notificationActionCollection.
  ///
  /// In en, this message translates to:
  /// **'View collections'**
  String get notificationActionCollection;

  /// No description provided for @notificationActionSecurity.
  ///
  /// In en, this message translates to:
  /// **'Open security settings'**
  String get notificationActionSecurity;

  /// No description provided for @notificationActionFamily.
  ///
  /// In en, this message translates to:
  /// **'Review family access'**
  String get notificationActionFamily;

  /// No description provided for @notificationActionExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore services'**
  String get notificationActionExplore;

  /// No description provided for @notificationSampleBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample appointment confirmed'**
  String get notificationSampleBookingTitle;

  /// No description provided for @notificationSampleBookingBody.
  ///
  /// In en, this message translates to:
  /// **'A synthetic booking example is shown in this demo.'**
  String get notificationSampleBookingBody;

  /// No description provided for @notificationSampleBookingDetails.
  ///
  /// In en, this message translates to:
  /// **'This is a fictional booking update for interface demonstration. It is not a real appointment or confirmation.'**
  String get notificationSampleBookingDetails;

  /// No description provided for @notificationSampleReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample report status updated'**
  String get notificationSampleReportTitle;

  /// No description provided for @notificationSampleReportBody.
  ///
  /// In en, this message translates to:
  /// **'A synthetic report example is marked released in demo data.'**
  String get notificationSampleReportBody;

  /// No description provided for @notificationSampleReportDetails.
  ///
  /// In en, this message translates to:
  /// **'This does not represent a real patient report. No result, medical finding, PDF, or download is included.'**
  String get notificationSampleReportDetails;

  /// No description provided for @notificationSamplePaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample payment is pending'**
  String get notificationSamplePaymentTitle;

  /// No description provided for @notificationSamplePaymentBody.
  ///
  /// In en, this message translates to:
  /// **'This synthetic payment example is not a transaction.'**
  String get notificationSamplePaymentBody;

  /// No description provided for @notificationSamplePaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'No payment was initiated, charged, or verified. The demo does not contain a transaction reference.'**
  String get notificationSamplePaymentDetails;

  /// No description provided for @notificationSampleCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample collection status update'**
  String get notificationSampleCollectionTitle;

  /// No description provided for @notificationSampleCollectionBody.
  ///
  /// In en, this message translates to:
  /// **'A fictional collection status appears in this demo only.'**
  String get notificationSampleCollectionBody;

  /// No description provided for @notificationSampleCollectionDetails.
  ///
  /// In en, this message translates to:
  /// **'No collector has been assigned and no live location or arrival estimate is available.'**
  String get notificationSampleCollectionDetails;

  /// No description provided for @notificationSamplePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy information'**
  String get notificationSamplePrivacyTitle;

  /// No description provided for @notificationSamplePrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Review how this demo keeps account updates separate from medical details.'**
  String get notificationSamplePrivacyBody;

  /// No description provided for @notificationSamplePrivacyDetails.
  ///
  /// In en, this message translates to:
  /// **'This is general information, not an alert about a real account event or security incident.'**
  String get notificationSamplePrivacyDetails;

  /// No description provided for @notificationSampleHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Small steps for preventive care'**
  String get notificationSampleHealthTitle;

  /// No description provided for @notificationSampleHealthBody.
  ///
  /// In en, this message translates to:
  /// **'Explore general, non-personalized health awareness information.'**
  String get notificationSampleHealthBody;

  /// No description provided for @notificationSampleHealthDetails.
  ///
  /// In en, this message translates to:
  /// **'Educational content is not medical advice and is not personalized using health records.'**
  String get notificationSampleHealthDetails;

  /// No description provided for @notificationGenericTitle.
  ///
  /// In en, this message translates to:
  /// **'Account update'**
  String get notificationGenericTitle;

  /// No description provided for @notificationGenericBody.
  ///
  /// In en, this message translates to:
  /// **'A synthetic update is available in this demo.'**
  String get notificationGenericBody;

  /// No description provided for @notificationGenericDetails.
  ///
  /// In en, this message translates to:
  /// **'This example contains no verified live event or patient information.'**
  String get notificationGenericDetails;

  /// No description provided for @notificationPushDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Push notifications are not configured'**
  String get notificationPushDisabledTitle;

  /// No description provided for @notificationSecurityAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Important security alerts'**
  String get notificationSecurityAlertsTitle;

  /// No description provided for @notificationSecurityAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Security notices are reserved for verified backend events and cannot be disabled here.'**
  String get notificationSecurityAlertsBody;

  /// No description provided for @notificationOtherChannelsDisabled.
  ///
  /// In en, this message translates to:
  /// **'SMS and email are unavailable'**
  String get notificationOtherChannelsDisabled;

  /// No description provided for @notificationChannelsDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'No messaging provider or patient delivery preference API is configured.'**
  String get notificationChannelsDisabledBody;

  /// No description provided for @notificationPushLogoutFailed.
  ///
  /// In en, this message translates to:
  /// **'This device could not confirm push-token removal. Contact support before sharing this device.'**
  String get notificationPushLogoutFailed;

  /// No description provided for @notificationEngagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Health learning and updates'**
  String get notificationEngagementTitle;

  /// No description provided for @notificationEngagementIntro.
  ///
  /// In en, this message translates to:
  /// **'Browse general education and service information. Nothing here is based on your health records.'**
  String get notificationEngagementIntro;

  /// No description provided for @notificationEngagementHero.
  ///
  /// In en, this message translates to:
  /// **'Knowledge for your care journey'**
  String get notificationEngagementHero;

  /// No description provided for @notificationAnnouncementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get notificationAnnouncementsTitle;

  /// No description provided for @notificationSampleAnnouncementTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the care hub'**
  String get notificationSampleAnnouncementTitle;

  /// No description provided for @notificationSampleAnnouncementBody.
  ///
  /// In en, this message translates to:
  /// **'Explore available diagnostic services in this synthetic demo. No branch notice or service change is being announced.'**
  String get notificationSampleAnnouncementBody;

  /// No description provided for @notificationDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss announcement'**
  String get notificationDismiss;

  /// No description provided for @notificationAwarenessTitle.
  ///
  /// In en, this message translates to:
  /// **'Everyday health awareness'**
  String get notificationAwarenessTitle;

  /// No description provided for @notificationAwarenessBody.
  ///
  /// In en, this message translates to:
  /// **'Use trusted health sources and discuss personal questions with a qualified healthcare professional.'**
  String get notificationAwarenessBody;

  /// No description provided for @notificationScreeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Preventive screening basics'**
  String get notificationScreeningTitle;

  /// No description provided for @notificationScreeningBody.
  ///
  /// In en, this message translates to:
  /// **'Screening needs vary by person. Ask a qualified clinician what is appropriate for you.'**
  String get notificationScreeningBody;

  /// No description provided for @notificationEducationDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Educational information only'**
  String get notificationEducationDisclaimer;

  /// No description provided for @notificationEducationDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This content is general, static demo material—not a diagnosis, clinical recommendation, or substitute for care.'**
  String get notificationEducationDisclaimerBody;

  /// No description provided for @notificationExploreServices.
  ///
  /// In en, this message translates to:
  /// **'Explore diagnostic services'**
  String get notificationExploreServices;

  /// No description provided for @accountOptionalReminders.
  ///
  /// In en, this message translates to:
  /// **'Optional reminders'**
  String get accountOptionalReminders;

  /// No description provided for @accountHomeCollectionReminders.
  ///
  /// In en, this message translates to:
  /// **'Home collection reminders'**
  String get accountHomeCollectionReminders;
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
