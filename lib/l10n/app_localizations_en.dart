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
  String get servicesBannerEyebrow => 'DIAGNOSTIC SERVICES';

  @override
  String get servicesBannerTitle => 'Explore available tests';

  @override
  String get servicesBannerBody =>
      'Choose a branch to view its current catalog and pricing.';

  @override
  String get browseServices => 'Browse services';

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
  String get total => 'Total';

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
  String get cancelBooking => 'Cancel booking';

  @override
  String get cancelBookingConfirmation =>
      'Are you sure you want to cancel this booking request?';

  @override
  String get keepBooking => 'Keep booking';

  @override
  String get bookingCancellationFailed =>
      'The booking could not be cancelled. Please try again.';

  @override
  String get bookingStatus => 'Status';

  @override
  String get bookingConfirmed => 'Confirmed';

  @override
  String get bookingStatusUnavailable =>
      'Status update unavailable. Refresh to check again.';

  @override
  String get branchNameUnavailable => 'Branch details unavailable';

  @override
  String get bookingReceivedAwaitingConfirmation =>
      'Received by Branch — Awaiting Confirmation';

  @override
  String get bookingReceived => 'Booking received';

  @override
  String get awaitingBranchApproval => 'Awaiting branch confirmation';

  @override
  String get pendingConfirmation => 'Pending branch confirmation';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get rescheduled => 'Rescheduled';

  @override
  String get testInProgress => 'Test in progress';

  @override
  String get testCompleted => 'Test completed';

  @override
  String get reportReady => 'Report ready';

  @override
  String get statusTimeline => 'Booking status timeline';

  @override
  String get statusTimelineDescription =>
      'Only statuses supplied by the authorized gateway are shown.';

  @override
  String get rescheduleBooking => 'Reschedule booking';

  @override
  String get rescheduleBookingConfirmation =>
      'Choose a new date and preferred time. The branch must confirm the updated request.';

  @override
  String get rescheduleFailed =>
      'The booking could not be rescheduled. Please retry.';

  @override
  String get noAvailableTimes =>
      'No preferred times are available for this date.';

  @override
  String get choosePreferredTime => 'Choose preferred time';

  @override
  String get bookingRescheduled => 'Booking rescheduled';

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
  String get bookingConflict =>
      'This booking conflicts with an existing request or current booking status. Check its status before trying again.';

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

  @override
  String get chooseAvailableBranch =>
      'Choose a branch that offers these services';

  @override
  String get branchSearchLabel => 'Search by city or PIN code';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get branchLocationPrivacy =>
      'Verified branch distances are calculated on this device. Your location is not sent.';

  @override
  String get locationUnavailableFallback =>
      'Location is unavailable. Search by city or PIN instead.';

  @override
  String get chooseAvailableAppointmentTime =>
      'Choose an available appointment time.';

  @override
  String get chooseEligibleDiagnosticBranch =>
      'Choose an eligible diagnostic branch.';

  @override
  String get noEligibleBranches =>
      'No matching branch offers all selected services.';

  @override
  String get liveAppointmentTimes => 'Available appointment times';

  @override
  String get liveSlotsNotConfigured =>
      'Live appointment slots are not configured.';

  @override
  String get appointmentTimesUnavailable =>
      'Appointment times could not be loaded.';

  @override
  String get noRequestableTimes =>
      'No requestable times are available for this date.';

  @override
  String get requestTimesOnly =>
      'These are preferred request times, not confirmed appointments. The branch will verify availability.';

  @override
  String branchDistance(String distance) {
    return '$distance km away';
  }

  @override
  String get recordsHeader => 'Your health, thoughtfully organized';

  @override
  String get browseReports => 'Browse reports';

  @override
  String get exploreRecords => 'Explore your records';

  @override
  String get recordsDescription =>
      'Reports and care history in one secure place.';

  @override
  String get recordsHeroTitle => 'Your health records';

  @override
  String get recordsHeroBody =>
      'A clearer view of your care journey, whenever you need it.';

  @override
  String get reportsReadyCount => 'Ready';

  @override
  String get reportsPendingCount => 'In progress';

  @override
  String get recentReports => 'Recent reports';

  @override
  String get searchReports => 'Search reports';

  @override
  String get allReports => 'All';

  @override
  String get laboratoryReports => 'Laboratory';

  @override
  String get radiologyReports => 'Radiology';

  @override
  String get processingReports => 'Processing';

  @override
  String get readyReports => 'Awaiting verification';

  @override
  String get releasedReports => 'Released';

  @override
  String get allBranches => 'All branches';

  @override
  String get allDates => 'Any date';

  @override
  String get lastYear => 'Last 12 months';

  @override
  String get noReportsYet => 'Your released reports will appear here.';

  @override
  String get noReportMatches => 'No reports match these filters.';

  @override
  String get signInForReportHistory => 'Sign in to view report history';

  @override
  String get reportHistoryPrivate =>
      'Guest bookings do not include historical records.';

  @override
  String get reportHistorySignedOut =>
      'Report history is not available in guest or signed-out mode.';

  @override
  String get reportDetailsTitle => 'Report details';

  @override
  String get reportSampleDisclosure =>
      'Synthetic sample · not a medical record';

  @override
  String get sampleData => 'Sample';

  @override
  String get reportPatient => 'Patient';

  @override
  String get reportPatientId => 'Patient ID';

  @override
  String get reportBranch => 'Diagnostic branch';

  @override
  String get reportCollected => 'Sample collected';

  @override
  String get reportReleased => 'Released';

  @override
  String get reportCategory => 'Category';

  @override
  String get reportVerified => 'Verified and released';

  @override
  String get reportAwaitingVerification => 'Awaiting verification';

  @override
  String get reportProcessing => 'Processing';

  @override
  String get reportNotFinal =>
      'This report is not verified and must not be treated as final.';

  @override
  String get reportPdfPreview => 'Secure report preview';

  @override
  String get reportPdfPlaceholder =>
      'Load the released PDF securely to preview it in this app.';

  @override
  String get reportPreparation => 'Preparation';

  @override
  String get reportFollowUp => 'Follow-up information';

  @override
  String get reportDownload => 'Download report';

  @override
  String get reportPreviewAction => 'Preview report';

  @override
  String get reportDownloadFailure =>
      'The released report could not be opened securely. Please retry.';

  @override
  String get reportDownloadDemo =>
      'Report downloads are unavailable in this demo.';

  @override
  String get reportShare => 'Share report';

  @override
  String get reportShareConfirmTitle => 'Share private health information?';

  @override
  String get reportShareConfirmBody =>
      'Only continue if you trust the person or app receiving this report.';

  @override
  String get close => 'Close';

  @override
  String get reportShareUnavailable =>
      'Sharing is unavailable in this demo. No report was shared.';

  @override
  String get reportPrivacyNote =>
      'Live report access must be authorized by the server for this patient and delivered through a short-lived authenticated request.';

  @override
  String get reportTimeline => 'Health timeline';

  @override
  String get reportInsights => 'Health insights';

  @override
  String get familyRecords => 'Family records';

  @override
  String get viewAllReports => 'View all';

  @override
  String get laboratoryHistory => 'Laboratory reports';

  @override
  String get radiologyHistory => 'Radiology reports';

  @override
  String get previousAppointments => 'Previous appointments';

  @override
  String get downloadedReports => 'Downloaded reports';

  @override
  String get notifications => 'Notifications';

  @override
  String get timelineDescription =>
      'A chronological view of your diagnostic journey.';

  @override
  String get timelineAll => 'All';

  @override
  String get timelineLab => 'Lab';

  @override
  String get timelineRadiology => 'Radiology';

  @override
  String get timelineEmpty => 'Your health timeline will appear here.';

  @override
  String get healthInsightsDescription =>
      'Verified structured results only. Trends are not a diagnosis.';

  @override
  String get healthTrendReference => 'Reference range';

  @override
  String get healthTrendPrevious => 'Previous result';

  @override
  String get healthTrendProvenance => 'Data source';

  @override
  String get healthTrendSynthetic =>
      'Synthetic demonstration values · not a medical result.';

  @override
  String get healthTrendEmpty =>
      'No compatible verified structured results are available yet.';

  @override
  String get familyRecordsDescription =>
      'Each person’s records require their own verified authorization and consent.';

  @override
  String get familyAddMember => 'Add family member';

  @override
  String get familyCurrentPatient => 'Your profile';

  @override
  String get samplePatientName => 'Sample patient';

  @override
  String get sampleFamilyMemberA => 'Sample family member A';

  @override
  String get sampleFamilyMemberB => 'Sample family member B';

  @override
  String get familyRelationship => 'Relationship';

  @override
  String get familyMother => 'Mother';

  @override
  String get familyChild => 'Child';

  @override
  String get familyAccessPending => 'Authorization required';

  @override
  String get familyAccessRequest => 'Request access';

  @override
  String get familyAccessUnavailable =>
      'Family access is not available in this demo. No access was granted.';

  @override
  String get familyPrivateNotice =>
      'Relationships or shared phone numbers never grant access to another person’s health records.';

  @override
  String get notificationPrivacy =>
      'Notifications hide report and test details on the lock screen.';

  @override
  String get notificationProcessing => 'A sample report is being processed.';

  @override
  String get notificationReady => 'A sample report is ready for verification.';

  @override
  String get notificationReleased =>
      'A sample report has been verified and released.';

  @override
  String get notificationDownload =>
      'Secure report access is available after sign-in.';

  @override
  String get notificationUnavailable =>
      'Report notifications are not connected in this build.';

  @override
  String get retry => 'Retry';

  @override
  String get reportSearchClear => 'Clear search';

  @override
  String get paymentsTitle => 'Payments & billing';

  @override
  String get paymentsDemoNotice =>
      'Demo finance preview · no real charges or payment records.';

  @override
  String get paymentsCheckout => 'Checkout';

  @override
  String get paymentsSecureCheckout => 'Secure checkout';

  @override
  String get paymentsBookingSummary => 'Booking summary';

  @override
  String get paymentsBookingReference => 'Booking reference';

  @override
  String get paymentsPatient => 'Patient';

  @override
  String get paymentsAppointment => 'Appointment';

  @override
  String get paymentsPriceBreakdown => 'Price breakdown';

  @override
  String get paymentsServices => 'Services';

  @override
  String get paymentsDiscount => 'Sample offer';

  @override
  String get paymentsCollectionFee => 'Collection fee';

  @override
  String get paymentsTaxUnavailable =>
      'Tax details are not included in this demo quote.';

  @override
  String get paymentsTaxLabel => 'Tax';

  @override
  String get paymentsEstimatedTotal => 'Estimated total';

  @override
  String get paymentsQuoteDisclosure =>
      'Demo estimate only · not a server-confirmed quote.';

  @override
  String get paymentsQuoteExpired =>
      'This estimate expired. Review the booking again.';

  @override
  String get paymentsRefreshQuote => 'Refresh estimate';

  @override
  String get paymentsChangeBooking => 'Change booking';

  @override
  String get paymentsContinue => 'Continue';

  @override
  String get paymentsChooseMethod => 'Choose a payment method';

  @override
  String get paymentsSimulatedMethod => 'Simulated · no gateway will open';

  @override
  String get paymentsNoCardData =>
      'Card details are never collected in this demo.';

  @override
  String get paymentsStatus => 'Payment status';

  @override
  String get paymentsStatusAwaiting => 'Awaiting customer action';

  @override
  String get paymentsStatusPending => 'Verification pending';

  @override
  String get paymentsStatusRefunded => 'Refunded';

  @override
  String get paymentsStatusPaid => 'Paid in demo';

  @override
  String get paymentsStatusFailed => 'Not completed';

  @override
  String get paymentsStatusCancelled => 'Cancelled';

  @override
  String get paymentsStatusExpired => 'Expired';

  @override
  String get paymentsStatusReconciliation => 'Needs review';

  @override
  String get paymentsSimulatePaid => 'Simulate paid · demo only';

  @override
  String get paymentsSimulatePending => 'Simulate pending · demo only';

  @override
  String get paymentsSimulateFailed => 'Simulate failure · demo only';

  @override
  String get paymentsOutcomeDisclosure =>
      'This is a simulated result. No payment was made or verified.';

  @override
  String get paymentsLiveFinanceDisclosure =>
      'Payment and refund statuses reflect records returned by the Mobile API; this screen does not initiate or independently verify a transaction.';

  @override
  String get paymentsRefreshStatus => 'Refresh status';

  @override
  String get paymentsRetryPayment => 'Try another demo attempt';

  @override
  String get paymentsReturnToBilling => 'Return to billing';

  @override
  String get paymentsReturnToBooking => 'Return to booking';

  @override
  String get paymentsBillingCenter => 'Billing center';

  @override
  String get paymentsHistory => 'Payment history';

  @override
  String get paymentsInvoices => 'Invoices & receipts';

  @override
  String get paymentsRefunds => 'Refund tracking';

  @override
  String get paymentsBenefits => 'Healthcare benefits';

  @override
  String get paymentsOffers => 'Offers & coupons';

  @override
  String get paymentsFamilyBilling => 'Family billing';

  @override
  String get paymentsNoActivity => 'No payment activity yet.';

  @override
  String get paymentsNoInvoices => 'No invoices are available.';

  @override
  String get paymentsNoRefunds => 'No refund updates are available.';

  @override
  String get paymentsSearch => 'Search service or branch';

  @override
  String get paymentsFilterAll => 'All';

  @override
  String get paymentsFilterPending => 'Pending';

  @override
  String get paymentsFilterPaid => 'Paid';

  @override
  String get paymentsFilterFailed => 'Failed';

  @override
  String get paymentsInvoiceDetails => 'Receipt details';

  @override
  String get paymentsDownloadReceipt => 'Download receipt';

  @override
  String get paymentsShareReceipt => 'Share receipt';

  @override
  String get paymentsShareTitle => 'Share this financial document?';

  @override
  String get paymentsShareBody =>
      'Only continue if you trust the person or app receiving it.';

  @override
  String get paymentsNoPdf =>
      'A receipt file is not available in this demo. Nothing was downloaded.';

  @override
  String get paymentsReceiptPdfUnavailable =>
      'A receipt PDF is not available from the Mobile API. No file was downloaded.';

  @override
  String get paymentsInvoiceLineItemsUnavailable =>
      'Service line items are not provided by the Mobile API.';

  @override
  String get paymentsReceiptPatient => 'Demo patient';

  @override
  String get paymentsReceiptBranch => 'Sample branch';

  @override
  String get paymentsReceiptBranchLabel => 'Branch';

  @override
  String get paymentsReceiptDate => 'Date';

  @override
  String get paymentsReceiptService => 'Service';

  @override
  String get paymentsReceiptReference => 'Payment reference';

  @override
  String get paymentsReceiptAmount => 'Invoice amount';

  @override
  String get paymentsReceiptTotal => 'Invoice total';

  @override
  String get paymentsReceiptDiscount => 'Discount';

  @override
  String get paymentsReceiptTax => 'Tax';

  @override
  String get paymentsReceiptFinalAmount => 'Final amount';

  @override
  String get paymentsTaxNotProvided =>
      'Tax information is not present in this sample receipt.';

  @override
  String get paymentsRefundOriginal => 'Original transaction';

  @override
  String get paymentsRefundAmount => 'Requested amount';

  @override
  String get paymentsRefundApproved => 'Approved amount';

  @override
  String get paymentsRefundReason => 'Reason';

  @override
  String get paymentsRefundRequested => 'Requested';

  @override
  String get paymentsRefundCompletionUnknown =>
      'No completion date is available.';

  @override
  String get paymentsRefundStatusUnverified => 'Status unverified';

  @override
  String get paymentsDateUnavailable => 'Not provided by the Mobile API';

  @override
  String get paymentsRefundReasonUnavailable =>
      'Reason not provided by the Mobile API';

  @override
  String get paymentsBenefitsDescription =>
      'Explore sample discounts and non-monetary care benefits.';

  @override
  String get paymentsLiveBillingDescription =>
      'Review your patient payment and invoice history.';

  @override
  String get paymentsWalletUnavailable =>
      'Wallet balance and top-ups are not available.';

  @override
  String get paymentsOfferCode => 'Offer code';

  @override
  String get paymentsApplyOffer => 'Apply offer';

  @override
  String get paymentsOfferApplied => 'Sample offer applied to this estimate.';

  @override
  String get paymentsRemoveOffer => 'Remove offer';

  @override
  String get paymentsOfferInvalid => 'This offer is not valid or has expired.';

  @override
  String get paymentsOfferDisclosure =>
      'Demo offer only · eligibility and discounts must be verified by the ERP in live mode.';

  @override
  String get paymentsFamilyBoundaryTitle =>
      'Family billing needs authorization';

  @override
  String get paymentsFamilyBoundary =>
      'A payer is not automatically authorized to view another patient\'s records or financial details.';

  @override
  String get paymentsFamilyRoles =>
      'Patient, booking owner, payer, and invoice recipient may be different people.';

  @override
  String get paymentsInvoiceRecipient => 'Invoice recipient';

  @override
  String get paymentsNotificationTitle => 'Payment notifications';

  @override
  String get paymentsNotificationPrivacy =>
      'Notifications omit patient, service, and amount details by default.';

  @override
  String get paymentsNoNotifications =>
      'No financial notifications in this demo.';

  @override
  String get paymentsNotificationConfirmed => 'Sample payment confirmed';

  @override
  String get paymentsNotificationPending =>
      'Sample payment awaiting confirmation';

  @override
  String get paymentsNotificationFailed => 'Sample payment not completed';

  @override
  String get paymentsNotificationInvoice => 'Sample receipt available';

  @override
  String get paymentsNotificationRefund => 'Sample refund update';

  @override
  String get paymentsSampleUpdate => 'Sample';

  @override
  String get paymentsRefundUnderReview => 'Under review';

  @override
  String get paymentsRefundApprovedStatus => 'Approved';

  @override
  String get paymentsRefundInitiated => 'Initiated';

  @override
  String get paymentsRefundProcessing => 'Processing';

  @override
  String get paymentsRefundCompleted => 'Completed';

  @override
  String get paymentsRefundResultBody =>
      'The Mobile API confirms that this payment has been refunded.';

  @override
  String get paymentsRefundRejected => 'Rejected';

  @override
  String get paymentsRefundFailed => 'Failed';

  @override
  String get paymentsSampleOfferTitle => 'A little more care, for less';

  @override
  String get paymentsSampleOfferDescription =>
      'Sample 10% offer on eligible demo bookings.';

  @override
  String get paymentsDateFilter => 'Date range';

  @override
  String get paymentsLast30Days => 'Last 30 days';

  @override
  String get paymentsMethodUpi => 'UPI';

  @override
  String get paymentsMethodDebitCard => 'Debit card';

  @override
  String get paymentsMethodCreditCard => 'Credit card';

  @override
  String get paymentsMethodNetBanking => 'Net banking';

  @override
  String get paymentsSampleReference => 'Demo preview';

  @override
  String get paymentsNotSelected => 'Not selected';

  @override
  String get paymentsResultSuccessTitle => 'Demo result · paid';

  @override
  String get paymentsResultPendingTitle => 'Confirmation is pending';

  @override
  String get paymentsResultFailedTitle => 'Payment was not completed';

  @override
  String get paymentsStatusConfirmed => 'Paid';

  @override
  String get paymentsStatusUnavailable => 'Status unavailable';

  @override
  String get paymentsStatusUnavailableBody =>
      'We could not retrieve a payment status. Check billing or contact support before trying again.';

  @override
  String get paymentsResultSuccessBody =>
      'This was a simulated outcome. No real payment or booking was created.';

  @override
  String get paymentsResultPendingBody =>
      'We cannot confirm a payment yet. Check again later; do not start a second payment.';

  @override
  String get paymentsResultFailedBody =>
      'This sample attempt did not complete. No real charge was made.';

  @override
  String get paymentsPaymentReference => 'Payment reference';

  @override
  String get paymentsViewReceipt => 'View sample receipt';

  @override
  String get paymentsSupport => 'Contact support';

  @override
  String get collectionHomeTitle => 'Home collection';

  @override
  String get collectionHeroTitle => 'Quality Diagnostics, at Your Doorstep';

  @override
  String get collectionHeroBody =>
      'Book eligible diagnostic services from home with a clear request and status journey.';

  @override
  String get collectionBookNow => 'Book home collection';

  @override
  String get collectionExploreTests => 'Explore tests';

  @override
  String get collectionEyebrow => 'CARE, AT HOME';

  @override
  String get collectionHeroDemoNote =>
      'Demo preview · no real collection is booked.';

  @override
  String get collectionPopularTests => 'Popular tests';

  @override
  String get collectionSeeAll => 'See all';

  @override
  String get collectionSampleData => 'sample';

  @override
  String get collectionSelectTest => 'Choose test';

  @override
  String get collectionCatalogUnavailable => 'Tests could not be loaded';

  @override
  String get collectionRetryOrExplore =>
      'Try loading the catalogue again or explore available services.';

  @override
  String get collectionNoEligibleTests =>
      'No home-eligible tests are available';

  @override
  String get collectionEligibilityUnavailable =>
      'Home collection eligibility must be provided by the diagnostic catalogue.';

  @override
  String get collectionHowItWorks => 'How home collection works';

  @override
  String get collectionHowItWorksBody =>
      'A simple request, with confirmation from the diagnostic branch.';

  @override
  String get collectionStepChoose => 'Choose your tests';

  @override
  String get collectionStepChooseBody =>
      'Browse the current diagnostic catalogue and select tests.';

  @override
  String get collectionStepAddress => 'Add your collection address';

  @override
  String get collectionStepAddressBody =>
      'Enter a serviceable address. The branch must confirm availability.';

  @override
  String get collectionStepConfirm => 'Choose a preferred window';

  @override
  String get collectionStepConfirmBody =>
      'A preferred window is a request, not a confirmed appointment.';

  @override
  String get collectionWhyTitle => 'Care with clarity';

  @override
  String get collectionWhyBody =>
      'See the branch, request status, and verified updates in one place. No live staff location is shown.';

  @override
  String get collectionCoverageTitle => 'Check collection coverage';

  @override
  String get collectionCoverageBody =>
      'Branch and PIN-code matching is shown only when supported by verified service data.';

  @override
  String get collectionAddresses => 'Manage addresses';

  @override
  String get collectionDefaultAddress => 'Default';

  @override
  String get collectionSetDefault => 'Set as default';

  @override
  String get collectionAddressHomeLabel => 'Home';

  @override
  String get collectionAddressWorkLabel => 'Work';

  @override
  String get collectionAddressOtherLabel => 'Other';

  @override
  String get collectionUpcomingTitle => 'Your next collection';

  @override
  String get collectionUpcomingBody =>
      'Only your account\'s home collection requests are shown.';

  @override
  String get collectionPrivateBookings => 'Your collections are private';

  @override
  String get collectionPrivateBookingsBody =>
      'Sign in to view home collection requests linked to your account.';

  @override
  String get collectionNoUpcoming => 'No upcoming collections';

  @override
  String get collectionNoUpcomingBody =>
      'A home collection request will appear here after it is created.';

  @override
  String get collectionPreparationTitle => 'Preparation guidance';

  @override
  String get collectionPreparationBody =>
      'Follow only the verified instructions for the selected test.';

  @override
  String get collectionPreparationQuestion =>
      'Where can I find preparation instructions?';

  @override
  String get collectionPreparationAnswer =>
      'Preparation requirements vary by test. Review the selected test\'s published instructions or contact the diagnostic branch. This app does not provide medical advice.';

  @override
  String get collectionFaqQuestion =>
      'Is my preferred collection time confirmed?';

  @override
  String get collectionFaqAnswer =>
      'No. A preferred window is a request until the diagnostic branch confirms it. Do not rely on an unconfirmed time.';

  @override
  String get collectionCartConflict =>
      'This test could not be added. Review your current booking cart first.';

  @override
  String get collectionAddressesIntro =>
      'Choose a saved address or add one for this demo session.';

  @override
  String get collectionAddressesUnavailable =>
      'Saved addresses are unavailable until an approved patient address service is connected.';

  @override
  String get collectionAddressDemoNotice =>
      'Demo addresses are fictional and remain in memory for this app session only. They are not sent to a service.';

  @override
  String get collectionAddAddress => 'Add address';

  @override
  String get collectionEditAddress => 'Edit address';

  @override
  String get collectionDeleteAddress => 'Delete address';

  @override
  String get collectionDeleteAddressConfirm =>
      'Remove this address from this demo session?';

  @override
  String get collectionAddressLabel => 'Address label';

  @override
  String get collectionCity => 'City';

  @override
  String get collectionFieldRequired => 'Enter a value to continue.';

  @override
  String get collectionChooseSavedAddress => 'Choose a saved address';

  @override
  String get collectionPatientTitle => 'Patient for collection';

  @override
  String get collectionPatientDemoNotice =>
      'Demo mode uses a synthetic patient context. No patient identity is verified.';

  @override
  String get collectionCurrentPatient => 'Current account';

  @override
  String get collectionCurrentPatientBody =>
      'The authenticated account determines patient ownership. In demo mode this is a sample identity.';

  @override
  String get collectionFamilyPatient => 'Another family member';

  @override
  String get collectionFamilyPatientBody =>
      'Family records are unavailable until verified consent and authorization are supported.';

  @override
  String get collectionFamilyConsentBoundary =>
      'A relationship or shared mobile number does not grant access. Live family booking requires backend-verified consent.';

  @override
  String get collectionContinueForCurrent => 'Continue for this account';

  @override
  String get collectionHistory => 'Collection history';

  @override
  String get collectionHistoryUnavailable =>
      'Collection history could not be loaded.';

  @override
  String get collectionSearch => 'Search collections';

  @override
  String get collectionFilterAll => 'All';

  @override
  String get collectionFilterUpcoming => 'Upcoming';

  @override
  String get collectionFilterPending => 'Pending';

  @override
  String get collectionFilterCompleted => 'Completed';

  @override
  String get collectionFilterCancelled => 'Cancelled';

  @override
  String get collectionNoHistory => 'No matching collections';

  @override
  String get collectionNoHistoryBody => 'Try another filter or search term.';

  @override
  String get collectionTrackingTitle => 'Collection details';

  @override
  String get collectionAppointmentUnavailable =>
      'This collection is unavailable or not authorized for this account.';

  @override
  String get collectionDateToConfirm => 'Date to be confirmed';

  @override
  String get collectionStatusPending => 'Awaiting confirmation';

  @override
  String get collectionStatusConfirmed => 'Booking confirmed';

  @override
  String get collectionStatusAssigned => 'Collection staff assigned';

  @override
  String get collectionStatusOnTheWay => 'Staff on the way';

  @override
  String get collectionStatusArrived => 'Staff arrived';

  @override
  String get collectionStatusCollected => 'Sample collected';

  @override
  String get collectionStatusReceived => 'Sample received at laboratory';

  @override
  String get collectionStatusProcessing => 'Sample processing';

  @override
  String get collectionStatusReportReady => 'Report ready';

  @override
  String get collectionStatusFailed => 'Collection unsuccessful';

  @override
  String get collectionSampleDisclosure =>
      'Synthetic demo record · not a real collection, appointment, staff assignment, or medical result.';

  @override
  String get collectionPreferredDate => 'Preferred collection';

  @override
  String get collectionTimeline => 'Status updates';

  @override
  String get collectionTimelineOnlyCurrent =>
      'Only the latest status is available from the connected booking record. Event history is not provided.';

  @override
  String get collectionStaffTitle => 'Collection professional';

  @override
  String get collectionStaffUnavailable =>
      'Staff assignment details are not available. No staff location or private contact is shown.';

  @override
  String get collectionCancelTitle => 'Cancel collection request?';

  @override
  String get collectionCancelBody =>
      'Cancellation is sent only through the supported booking service. A refund is not guaranteed by this action.';

  @override
  String get collectionCancelReason => 'Reason (optional)';

  @override
  String get collectionCancellationSubmitted =>
      'Cancellation request submitted to the booking service.';

  @override
  String get collectionActionUnavailable =>
      'This action is unavailable for this collection.';

  @override
  String get collectionRescheduleUnavailable =>
      'Rescheduling is unavailable until an approved patient reschedule service is connected.';

  @override
  String get collectionPreferredWindow => 'Choose a preferred window';

  @override
  String get collectionReschedulePending =>
      'Demo request updated. The preferred window is not a confirmed appointment.';

  @override
  String get collectionRequestReschedule => 'Request another time';

  @override
  String get collectionNoGpsDisclosure =>
      'No live GPS tracking or estimated arrival time is available.';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get accountDashboardTitle => 'Your account';

  @override
  String get accountLanguage => 'Language';

  @override
  String get accountEnglish => 'English';

  @override
  String get accountDashboardHeading => 'Care, organized around you';

  @override
  String get accountDashboardBody =>
      'Your profile and account tools in one private space.';

  @override
  String get accountDemoIdentity =>
      'Synthetic demo profile · no real patient account';

  @override
  String get accountVerified => 'Verified account';

  @override
  String get accountVerificationPending =>
      'Verification is not available in this demo';

  @override
  String get accountPrimaryBranch => 'Primary branch';

  @override
  String get accountBranchNotSet =>
      'Not provided by the connected profile service';

  @override
  String get accountEditProfile => 'Personal details';

  @override
  String get accountSettings => 'Account settings';

  @override
  String get accountProfileCompletion => 'Profile basics';

  @override
  String get accountProfileCompletionBody =>
      'Optional contact details only. Health information is never required for completion.';

  @override
  String get accountMyHealthRecords => 'Health records';

  @override
  String get accountMyAppointments => 'Appointments';

  @override
  String get accountMyFamily => 'Family health';

  @override
  String get accountHomeCollection => 'Home collection';

  @override
  String get accountPaymentsInvoices => 'Payments and invoices';

  @override
  String get accountSavedAddresses => 'Saved addresses';

  @override
  String get accountNotificationSettings => 'Notification preferences';

  @override
  String get accountHelpSupport => 'Help and support';

  @override
  String get accountHealthProfile => 'Health profile';

  @override
  String get accountEditProfileTitle => 'Personal details';

  @override
  String get accountEditProfileBody =>
      'You can edit these synthetic details in this demo session only.';

  @override
  String get accountPatientIdImmutable =>
      'Patient ID is an identity field and cannot be changed here.';

  @override
  String get accountName => 'Full name';

  @override
  String get accountNameRequired => 'Enter a name.';

  @override
  String get accountEmailOptional => 'Email (optional)';

  @override
  String get accountEmailInvalid =>
      'Enter a valid email address or leave it blank.';

  @override
  String get accountEmergencyContactOptional => 'Emergency contact (optional)';

  @override
  String get accountEmergencyContactInvalid =>
      'Enter a valid contact number or leave it blank.';

  @override
  String get accountDiscardEditsTitle => 'Discard changes?';

  @override
  String get accountDiscardEditsBody =>
      'Your unsaved profile changes will be lost.';

  @override
  String get accountSavedDemo =>
      'Saved in this demo session only. Nothing was sent.';

  @override
  String get accountLiveEditingUnavailable =>
      'Profile editing is unavailable until an approved patient update and verification service is connected.';

  @override
  String get accountHealthProfileTitle => 'Health profile';

  @override
  String get accountSelfReportedNotice =>
      'Optional, self-reported information. It is not clinician-verified and is stored only in this demo session.';

  @override
  String get accountHealthEmpty => 'No health details have been entered.';

  @override
  String get accountBloodGroupOptional => 'Blood group (optional)';

  @override
  String get accountBloodGroupInvalid =>
      'Enter a recognized blood group such as A+, B-, AB+, or O-.';

  @override
  String get accountHeightCmOptional => 'Height in cm (optional)';

  @override
  String get accountWeightKgOptional => 'Weight in kg (optional)';

  @override
  String get accountAllergiesOptional => 'Allergies (optional)';

  @override
  String get accountConditionsOptional => 'Existing conditions (optional)';

  @override
  String get accountMedicationsOptional => 'Current medications (optional)';

  @override
  String get accountMedicalNotesOptional => 'Relevant notes (optional)';

  @override
  String get accountHeightInvalid => 'Enter a height between 30 and 270 cm.';

  @override
  String get accountWeightInvalid => 'Enter a weight between 2 and 500 kg.';

  @override
  String get accountHealthSavedDemo =>
      'Health profile saved only in this demo session.';

  @override
  String get accountFamilyTitle => 'Family health';

  @override
  String get accountFamilyBody =>
      'Manage relationships separately from identity and access permissions.';

  @override
  String get accountFamilyAccessNotice =>
      'Adding a relationship does not link an account or grant access to reports, appointments, or billing.';

  @override
  String get accountFamilyName => 'Display name';

  @override
  String get accountRelationshipParent => 'Parent';

  @override
  String get accountRelationshipSpouse => 'Spouse';

  @override
  String get accountRelationshipOther => 'Other family member';

  @override
  String get accountFamilyAddDisclaimer =>
      'Demo-only entry. No patient ID, phone number, or medical data is requested or linked.';

  @override
  String get accountFamilyUnlinked => 'Not linked';

  @override
  String get accountFamilyLinkPending => 'Link request pending';

  @override
  String get accountFamilyLinked => 'Linked identity';

  @override
  String get accountConsentNone => 'No authorization';

  @override
  String get accountConsentPending => 'Authorization pending';

  @override
  String get accountConsentGranted => 'Authorization granted';

  @override
  String get accountConsentRevoked => 'Authorization revoked';

  @override
  String get accountRequestAuthorization => 'Request authorization';

  @override
  String get accountAuthorizationPending => 'Awaiting verified consent';

  @override
  String get accountWithdrawAuthorization => 'Withdraw request';

  @override
  String get accountRevokeAuthorization => 'Revoke access';

  @override
  String get accountNoFamilyRecords =>
      'No family records are available. Verified identity, consent, and backend authorization are required.';

  @override
  String get accountRequestSubmitted =>
      'Demo request marked pending. No access was granted.';

  @override
  String get accountRequestWithdrawn =>
      'Demo request withdrawn. No family access is active.';

  @override
  String get accountFamilySavedDemo =>
      'Family relationship added only to this demo session.';

  @override
  String get accountRelationshipSpouseLabel => 'Spouse';

  @override
  String get accountRelationshipChildLabel => 'Child';

  @override
  String get accountSecurityTitle => 'Account security';

  @override
  String get accountSecurityIntro =>
      'Sensitive account actions remain unavailable until the required verified services are connected.';

  @override
  String get accountPasswordChangeUnavailable =>
      'Password changes require an approved reauthentication service.';

  @override
  String get accountMobileChangeUnavailable =>
      'Mobile number changes require server-side verification.';

  @override
  String get accountEmailVerificationUnavailable =>
      'Email verification is not connected.';

  @override
  String get accountSessionsUnavailable =>
      'Active-session management is not available.';

  @override
  String get accountGlobalSignoutUnavailable =>
      'Global sign-out is not supported. Signing out here clears this device\'s local session.';

  @override
  String get accountDeleteUnavailable =>
      'Account deletion requests require a verified service and retention review.';

  @override
  String get accountRecovery => 'Account recovery';

  @override
  String get accountSignOut => 'Sign out on this device';

  @override
  String get accountSignOutError =>
      'Local sign-out was completed, but server revocation could not be confirmed.';

  @override
  String get accountLocalSignOutFailed =>
      'This device could not confirm that its stored credentials were removed. Do not assume the session has ended.';

  @override
  String get accountNotificationPreferences => 'Notification preferences';

  @override
  String get accountNotificationsIntro =>
      'These switches update only this synthetic demo session. System notification permission and server delivery are not connected.';

  @override
  String get accountEssentialNotifications => 'Service updates';

  @override
  String get accountBookingUpdates => 'Booking confirmations';

  @override
  String get accountAppointmentReminders => 'Appointment reminders';

  @override
  String get accountCollectionUpdates => 'Home collection updates';

  @override
  String get accountReportAvailability => 'Report availability';

  @override
  String get accountPaymentUpdates => 'Payment confirmations';

  @override
  String get accountRefundUpdates => 'Refund updates';

  @override
  String get accountPromotionalNotifications => 'Optional messages';

  @override
  String get accountHealthOffers => 'Health offers';

  @override
  String get accountMarketingMessages => 'Promotional messages';

  @override
  String get accountDemoPreferencesSaved =>
      'Preference saved in this demo session only.';

  @override
  String get accountPrivacyTitle => 'Privacy and consent';

  @override
  String get accountPrivacyOverview =>
      'Privacy controls are not a substitute for verified backend enforcement or legal review.';

  @override
  String get accountPrivacyControls => 'Available controls';

  @override
  String get accountDataAccess => 'Account data access';

  @override
  String get accountFamilyConsent => 'Family sharing and consent';

  @override
  String get accountLocationPrivacy =>
      'Location is not used by this profile experience.';

  @override
  String get accountLockScreenPrivacy =>
      'Sensitive health details are not shown in notification previews.';

  @override
  String get accountDeleteRequestUnavailable =>
      'A verified account-deletion request service is not connected.';

  @override
  String get accountCorrectionUnavailable =>
      'A patient data-correction service is not connected.';

  @override
  String get accountLegalDocumentsUnavailable =>
      'Approved privacy and terms documents are not configured in this build.';

  @override
  String get accountLegalDisclaimer =>
      'Technical UI controls do not establish legal compliance. Privacy/legal review and backend consent records are required.';

  @override
  String get accountPrivacyPolicy => 'Privacy policy';

  @override
  String get accountTerms => 'Terms of service';

  @override
  String get accountSupportTitle => 'Help and support';

  @override
  String get accountSupportIntro =>
      'Browse common support topics. Contact details and ticket submission are not connected.';

  @override
  String get accountNoVerifiedContact =>
      'No verified branch phone number, email, or operating hours are available in this build.';

  @override
  String get accountSupportBookings => 'Bookings and appointments';

  @override
  String get accountSupportReports => 'Reports and records';

  @override
  String get accountSupportBilling => 'Payments and refunds';

  @override
  String get accountSupportCollection => 'Home collection';

  @override
  String get accountSupportTicketUnavailable =>
      'Support tickets are unavailable until an approved support service is connected.';

  @override
  String get accountSignInRequired =>
      'Sign in to access private account information.';

  @override
  String get accountGuestRestricted =>
      'Guest preview does not include private profile, health, or family information.';

  @override
  String get accountOpenSignIn => 'Go to sign in';

  @override
  String get accountUnavailable =>
      'This feature is unavailable until an approved patient service is connected.';

  @override
  String get notificationHubTitle => 'Notifications';

  @override
  String get notificationHeroEyebrow => 'YOUR CARE, IN ONE PLACE';

  @override
  String get notificationHeroTitle => 'Updates that matter';

  @override
  String notificationUnreadSummary(int count) {
    return 'Unread updates: $count';
  }

  @override
  String get notificationPrivacyBanner => 'Private by design';

  @override
  String get notificationPushDisabledBody =>
      'Push previews and real delivery are disabled. This demo contains synthetic in-app examples only.';

  @override
  String get notificationCategoryAppointments => 'Appointments';

  @override
  String get notificationCategoryReports => 'Reports';

  @override
  String get notificationCategoryPayments => 'Payments';

  @override
  String get notificationCategoryCollection => 'Home collection';

  @override
  String get notificationCategoryAccount => 'Account & security';

  @override
  String get notificationCategoryOffers => 'Offers & updates';

  @override
  String get notificationFilterAll => 'All';

  @override
  String get notificationRecentTitle => 'Recent updates';

  @override
  String get notificationMarkAllRead => 'Mark all read';

  @override
  String get notificationMarkRead => 'Mark as read';

  @override
  String get notificationMarkUnread => 'Mark as unread';

  @override
  String get notificationDemoLabel =>
      'Synthetic demo example · no message was sent';

  @override
  String get notificationEmptyTitle => 'You\'re all caught up';

  @override
  String get notificationEmptyBody =>
      'New updates for this demo account will appear here.';

  @override
  String get notificationLoadFailed => 'Notifications could not be loaded.';

  @override
  String get notificationLoadOlder => 'Load older updates';

  @override
  String get notificationLoadMoreFailed =>
      'Older updates could not be loaded. Try again.';

  @override
  String get notificationUpdateFailed =>
      'This notification could not be updated.';

  @override
  String get notificationDetailsTitle => 'Update details';

  @override
  String get notificationDestinationUnavailable => 'This update is unavailable';

  @override
  String get notificationNoLongerAvailable =>
      'It may have expired or may not belong to this account.';

  @override
  String get notificationDetailPrivacy =>
      'This update contains no report result, diagnosis, patient identifier, or payment detail.';

  @override
  String get notificationActionAppointments => 'View appointments';

  @override
  String get notificationActionRecords => 'Open health records';

  @override
  String get notificationActionBilling => 'Open billing';

  @override
  String get notificationActionCollection => 'View collections';

  @override
  String get notificationActionSecurity => 'Open security settings';

  @override
  String get notificationActionFamily => 'Review family access';

  @override
  String get notificationActionExplore => 'Explore services';

  @override
  String get notificationSampleBookingTitle => 'Sample appointment confirmed';

  @override
  String get notificationSampleBookingBody =>
      'A synthetic booking example is shown in this demo.';

  @override
  String get notificationSampleBookingDetails =>
      'This is a fictional booking update for interface demonstration. It is not a real appointment or confirmation.';

  @override
  String get notificationSampleReportTitle => 'Sample report status updated';

  @override
  String get notificationSampleReportBody =>
      'A synthetic report example is marked released in demo data.';

  @override
  String get notificationSampleReportDetails =>
      'This does not represent a real patient report. No result, medical finding, PDF, or download is included.';

  @override
  String get notificationSamplePaymentTitle => 'Sample payment is pending';

  @override
  String get notificationSamplePaymentBody =>
      'This synthetic payment example is not a transaction.';

  @override
  String get notificationSamplePaymentDetails =>
      'No payment was initiated, charged, or verified. The demo does not contain a transaction reference.';

  @override
  String get notificationSampleCollectionTitle =>
      'Sample collection status update';

  @override
  String get notificationSampleCollectionBody =>
      'A fictional collection status appears in this demo only.';

  @override
  String get notificationSampleCollectionDetails =>
      'No collector has been assigned and no live location or arrival estimate is available.';

  @override
  String get notificationSamplePrivacyTitle => 'Privacy information';

  @override
  String get notificationSamplePrivacyBody =>
      'Review how this demo keeps account updates separate from medical details.';

  @override
  String get notificationSamplePrivacyDetails =>
      'This is general information, not an alert about a real account event or security incident.';

  @override
  String get notificationSampleHealthTitle => 'Small steps for preventive care';

  @override
  String get notificationSampleHealthBody =>
      'Explore general, non-personalized health awareness information.';

  @override
  String get notificationSampleHealthDetails =>
      'Educational content is not medical advice and is not personalized using health records.';

  @override
  String get notificationGenericTitle => 'Account update';

  @override
  String get notificationGenericBody =>
      'A synthetic update is available in this demo.';

  @override
  String get notificationGenericDetails =>
      'This example contains no verified live event or patient information.';

  @override
  String get notificationPushDisabledTitle =>
      'Push notifications are not configured';

  @override
  String get notificationSecurityAlertsTitle => 'Important security alerts';

  @override
  String get notificationSecurityAlertsBody =>
      'Security notices are reserved for verified backend events and cannot be disabled here.';

  @override
  String get notificationOtherChannelsDisabled =>
      'SMS and email are unavailable';

  @override
  String get notificationChannelsDisabledBody =>
      'No messaging provider or patient delivery preference API is configured.';

  @override
  String get notificationPushLogoutFailed =>
      'This device could not confirm push-token removal. Contact support before sharing this device.';

  @override
  String get notificationEngagementTitle => 'Health learning and updates';

  @override
  String get notificationEngagementIntro =>
      'Browse general education and service information. Nothing here is based on your health records.';

  @override
  String get notificationEngagementHero => 'Knowledge for your care journey';

  @override
  String get notificationAnnouncementsTitle => 'Announcements';

  @override
  String get notificationSampleAnnouncementTitle => 'Welcome to the care hub';

  @override
  String get notificationSampleAnnouncementBody =>
      'Explore available diagnostic services in this synthetic demo. No branch notice or service change is being announced.';

  @override
  String get notificationDismiss => 'Dismiss announcement';

  @override
  String get notificationAwarenessTitle => 'Everyday health awareness';

  @override
  String get notificationAwarenessBody =>
      'Use trusted health sources and discuss personal questions with a qualified healthcare professional.';

  @override
  String get notificationScreeningTitle => 'Preventive screening basics';

  @override
  String get notificationScreeningBody =>
      'Screening needs vary by person. Ask a qualified clinician what is appropriate for you.';

  @override
  String get notificationEducationDisclaimer => 'Educational information only';

  @override
  String get notificationEducationDisclaimerBody =>
      'This content is general, static demo material—not a diagnosis, clinical recommendation, or substitute for care.';

  @override
  String get notificationExploreServices => 'Explore diagnostic services';

  @override
  String get accountOptionalReminders => 'Optional reminders';

  @override
  String get accountHomeCollectionReminders => 'Home collection reminders';
}
