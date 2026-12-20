// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'वैद्यविहार';

  @override
  String get servicesBannerEyebrow => 'जाँच सेवाएँ';

  @override
  String get servicesBannerTitle => 'उपलब्ध जाँचें देखें';

  @override
  String get servicesBannerBody =>
      'उस शाखा की मौजूदा सूची और कीमतें देखने के लिए शाखा चुनें।';

  @override
  String get browseServices => 'सेवाएँ देखें';

  @override
  String get welcomeHeadline => 'स्वास्थ्य सेवाएँ, अब और आसान।';

  @override
  String get welcomeBody =>
      'जाँच सेवाएँ बुक करें, अपॉइंटमेंट सँभालें और अपनी देखभाल की जानकारी एक जगह रखें।';

  @override
  String get patientSignIn => 'मरीज़ साइन इन';

  @override
  String get continueAsGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get exploreSampleApp => 'डेमो ऐप देखें';

  @override
  String get home => 'होम';

  @override
  String get explore => 'खोजें';

  @override
  String get activity => 'बुकिंग';

  @override
  String get records => 'रिपोर्ट';

  @override
  String get profile => 'खाता';

  @override
  String get demoNotice =>
      'डेमो अनुभव · केवल नमूना डेटा। कोई वास्तविक बुकिंग, भुगतान, फ़ोन सत्यापन या मेडिकल रिकॉर्ड एक्सेस नहीं होता।';

  @override
  String get bookingCart => 'बुकिंग कार्ट';

  @override
  String get cartEmpty => 'आपका कार्ट खाली है';

  @override
  String get cartEmptyHint =>
      'डेमो बुकिंग शुरू करने के लिए कोई नमूना जाँच सेवा जोड़ें।';

  @override
  String get continueShopping => 'सेवाएँ देखें';

  @override
  String get removeFromCart => 'हटाएँ';

  @override
  String get addToCart => 'कार्ट में जोड़ें';

  @override
  String get bookNow => 'अभी बुक करें';

  @override
  String get selectedServices => 'चुनी गई सेवाएँ';

  @override
  String get subtotal => 'उप-योग';

  @override
  String get collectionFee => 'सैंपल कलेक्शन शुल्क';

  @override
  String get total => 'कुल';

  @override
  String get continueToSchedule => 'शाखा और समय चुनें';

  @override
  String get chooseBranch => 'नमूना शाखा चुनें';

  @override
  String get collectionMode => 'सैंपल लेने का तरीका';

  @override
  String get atCentre => 'केंद्र पर';

  @override
  String get homeCollection => 'घर से सैंपल संग्रह';

  @override
  String get chooseDate => 'तारीख चुनें';

  @override
  String get availableSlots => 'नमूना समय स्लॉट';

  @override
  String get slotUnavailable => 'उपलब्ध नहीं';

  @override
  String get addressLine => 'पता';

  @override
  String get pincode => 'पिन कोड';

  @override
  String get serviceabilitySimulated =>
      'इस डेमो में सेवा-उपलब्धता केवल सिम्युलेटेड है।';

  @override
  String get continueToReview => 'बुकिंग की समीक्षा करें';

  @override
  String get bookingReview => 'डेमो बुकिंग की समीक्षा';

  @override
  String get reviewDisclosure =>
      'केवल समीक्षा · कुछ भी आरक्षित या डायग्नोस्टिक केंद्र को भेजा नहीं जाएगा।';

  @override
  String get confirmDemoBooking => 'डेमो बुकिंग तैयार करें';

  @override
  String get demoBookingPrepared => 'डेमो बुकिंग तैयार है';

  @override
  String get demoBookingReference => 'डेमो संदर्भ';

  @override
  String get notARealAppointment =>
      'यह वास्तविक अपॉइंटमेंट नहीं है। कोई बुकिंग नहीं बनाई गई।';

  @override
  String get demoIdentity => 'डेमो पहचान · प्रमाणित नहीं';

  @override
  String get editBooking => 'बुकिंग बदलें';

  @override
  String get branch => 'शाखा';

  @override
  String get dateAndTime => 'तारीख और समय';

  @override
  String get collectionAddress => 'सैंपल संग्रह का पता';

  @override
  String get addressRequired => 'डेमो संग्रह का पता दर्ज करें।';

  @override
  String get pincodeInvalid => '6 अंकों का डेमो पिन कोड दर्ज करें।';

  @override
  String get addServiceFirst => 'आगे बढ़ने के लिए कम से कम एक सेवा जोड़ें।';

  @override
  String get upcoming => 'आगामी';

  @override
  String get past => 'पिछली';

  @override
  String get demoOnlyStatus => 'केवल डेमो · अपॉइंटमेंट नहीं बनाई गई';

  @override
  String serviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेवाएँ',
      one: '1 सेवा',
    );
    return '$_temp0';
  }

  @override
  String get homeCollectionUnavailableAtBranch =>
      'इस नमूना शाखा में घर से संग्रह सक्षम नहीं है। डेमो देखने के लिए North Collection Centre चुनें।';

  @override
  String get demoBookingUnavailable => 'यह डेमो बुकिंग उपलब्ध नहीं है।';

  @override
  String get reschedulingUnavailable => 'इस डेमो में समय बदलना उपलब्ध नहीं है।';

  @override
  String get rescheduleCancelNotice =>
      'कोई वास्तविक अपॉइंटमेंट नहीं बनाई गई, इसलिए इसे बदला या रद्द नहीं किया जा सकता।';

  @override
  String get cancelBooking => 'बुकिंग रद्द करें';

  @override
  String get cancelBookingConfirmation =>
      'क्या आप वाकई इस बुकिंग अनुरोध को रद्द करना चाहते हैं?';

  @override
  String get keepBooking => 'बुकिंग जारी रखें';

  @override
  String get bookingCancellationFailed =>
      'बुकिंग रद्द नहीं हो सकी। कृपया फिर प्रयास करें।';

  @override
  String get bookingStatus => 'स्थिति';

  @override
  String get bookingConfirmed => 'पुष्ट';

  @override
  String get bookingStatusUnavailable =>
      'स्थिति अपडेट उपलब्ध नहीं है। फिर से जाँचने के लिए रीफ़्रेश करें।';

  @override
  String get branchNameUnavailable => 'शाखा का विवरण उपलब्ध नहीं है';

  @override
  String get bookingReceivedAwaitingConfirmation =>
      'शाखा को प्राप्त — पुष्टि की प्रतीक्षा में';

  @override
  String get bookingReceived => 'बुकिंग प्राप्त';

  @override
  String get awaitingBranchApproval => 'शाखा की पुष्टि की प्रतीक्षा में';

  @override
  String get pendingConfirmation => 'शाखा से पुष्टि लंबित';

  @override
  String get cancelled => 'रद्द';

  @override
  String get rescheduled => 'पुनर्निर्धारित';

  @override
  String get testInProgress => 'जाँच जारी';

  @override
  String get testCompleted => 'जाँच पूर्ण';

  @override
  String get reportReady => 'रिपोर्ट तैयार';

  @override
  String get statusTimeline => 'बुकिंग स्थिति समयरेखा';

  @override
  String get statusTimelineDescription =>
      'केवल अधिकृत गेटवे द्वारा दी गई स्थितियाँ दिखती हैं।';

  @override
  String get rescheduleBooking => 'बुकिंग पुनर्निर्धारित करें';

  @override
  String get rescheduleBookingConfirmation =>
      'नई तारीख और पसंदीदा समय चुनें। शाखा को अपडेट अनुरोध की पुष्टि करनी होगी।';

  @override
  String get rescheduleFailed =>
      'बुकिंग पुनर्निर्धारित नहीं हो सकी। कृपया फिर प्रयास करें।';

  @override
  String get noAvailableTimes =>
      'इस तारीख के लिए कोई पसंदीदा समय उपलब्ध नहीं है।';

  @override
  String get choosePreferredTime => 'पसंदीदा समय चुनें';

  @override
  String get bookingRescheduled => 'बुकिंग पुनर्निर्धारित';

  @override
  String get reference => 'संदर्भ';

  @override
  String get date => 'तारीख';

  @override
  String get time => 'समय';

  @override
  String get location => 'स्थान';

  @override
  String get collection => 'सैंपल संग्रह';

  @override
  String get demoTotal => 'डेमो कुल';

  @override
  String get illustrativeDemoBranchArt => 'नमूना शाखा का सांकेतिक चित्र';

  @override
  String get patientWelcomeBack => 'वापस स्वागत है';

  @override
  String get patientLoginDescription =>
      'अपने डायग्नोस्टिक प्रदाता द्वारा दिए गए विवरण से साइन इन करें।';

  @override
  String get patientIdLabel => 'मरीज़ आईडी';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get patientIdRequired => 'अपनी मरीज़ आईडी दर्ज करें।';

  @override
  String get passwordRequired => 'अपना पासवर्ड दर्ज करें।';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get signInUnavailable =>
      'साइन इन उपलब्ध नहीं है। बाद में फिर प्रयास करें या डेमो देखें।';

  @override
  String get liveSignInDisabled =>
      'स्वीकृत मोबाइल API कॉन्फ़िगर होने तक लाइव साइन इन बंद है। डेमो मोड में कोई विवरण नहीं भेजा जाता।';

  @override
  String get previewSamplePatientApp => 'नमूना मरीज़ ऐप देखें';

  @override
  String get exploreAsGuest => 'अतिथि के रूप में देखें';

  @override
  String get verifyMobileNumber => 'मोबाइल नंबर सत्यापित करें';

  @override
  String get guestDemoExplanation =>
      'अतिथि डेमो के लिए फ़ोन नंबर की आवश्यकता नहीं है। OTP नहीं भेजा या सत्यापित किया जाता।';

  @override
  String get guestOtpExplanation =>
      'इस मोबाइल नंबर को सत्यापित करने के लिए एक बार उपयोग होने वाला कोड भेजा जाएगा।';

  @override
  String get continueToGuestDemo => 'अतिथि डेमो जारी रखें';

  @override
  String get guestDemoPrivacy =>
      'अतिथि डेमो पहचान सत्यापित नहीं करता और मरीज़ की रिपोर्ट का इतिहास नहीं दिखाता।';

  @override
  String get mobileNumberLabel => 'मोबाइल नंबर';

  @override
  String get validMobileNumber => '10 अंकों का सही मोबाइल नंबर दर्ज करें।';

  @override
  String get sendVerificationCode => 'सत्यापन कोड भेजें';

  @override
  String get otpRequestFailed =>
      'सत्यापन कोड का अनुरोध नहीं हो सका। बाद में फिर प्रयास करें।';

  @override
  String get verificationCodeLabel => '6 अंकों का सत्यापन कोड';

  @override
  String otpExpiresAt(String time) {
    return 'कोड $time बजे समाप्त होगा।';
  }

  @override
  String get codeExpired => 'यह कोड समाप्त हो गया है। नया कोड माँगें।';

  @override
  String get requestCodeFirst => 'पहले सत्यापन कोड माँगें।';

  @override
  String get validVerificationCode => '6 अंकों का सत्यापन कोड दर्ज करें।';

  @override
  String get verifyAndContinue => 'सत्यापित करें और जारी रखें';

  @override
  String get resendVerificationCode => 'सत्यापन कोड फिर भेजें';

  @override
  String get useDifferentNumber => 'दूसरा नंबर इस्तेमाल करें';

  @override
  String get otpVerificationFailed =>
      'सत्यापन कोड की पुष्टि नहीं हो सकी। फिर प्रयास करें।';

  @override
  String get networkTimeout =>
      'सेवा से जवाब मिलने में अधिक समय लगा। फिर प्रयास करें।';

  @override
  String get networkUnavailable => 'सेवा उपलब्ध नहीं है। अपना कनेक्शन जाँचें।';

  @override
  String get authenticationRequired =>
      'आपका साइन इन सत्यापित नहीं हो सका। फिर साइन इन करें।';

  @override
  String get rateLimited =>
      'बहुत अधिक प्रयास हुए। थोड़ी देर बाद फिर प्रयास करें।';

  @override
  String get serviceUnavailable =>
      'सेवा अभी उपलब्ध नहीं है। बाद में फिर प्रयास करें।';

  @override
  String get bookingConflict =>
      'यह बुकिंग मौजूदा अनुरोध या स्थिति से मेल नहीं खाती। फिर प्रयास करने से पहले इसकी स्थिति जाँचें।';

  @override
  String get invalidRequest => 'जानकारी जाँचकर फिर प्रयास करें।';

  @override
  String get requestCancelled => 'अनुरोध रद्द कर दिया गया।';

  @override
  String get requestFailed => 'अनुरोध पूरा नहीं हो सका।';

  @override
  String get liveModeDisabledTitle => 'लाइव सेवाएँ सक्षम नहीं हैं';

  @override
  String get liveModeDisabledBody =>
      'यह बिल्ड नमूना डेटा को लाइव मरीज़ डेटा के रूप में नहीं दिखाएगा। स्वीकृत API अनुबंध और API-आधारित स्क्रीन उपलब्ध होने के बाद ही ऐप सक्षम करें।';

  @override
  String get chooseAvailableBranch => 'इन सेवाओं वाली शाखा चुनें';

  @override
  String get branchSearchLabel => 'शहर या पिन कोड से खोजें';

  @override
  String get useMyLocation => 'मेरी लोकेशन इस्तेमाल करें';

  @override
  String get branchLocationPrivacy =>
      'सत्यापित शाखाओं की दूरी इसी डिवाइस पर निकाली जाती है। आपकी लोकेशन नहीं भेजी जाती।';

  @override
  String get locationUnavailableFallback =>
      'लोकेशन उपलब्ध नहीं है। शहर या पिन कोड से खोजें।';

  @override
  String get chooseAvailableAppointmentTime => 'उपलब्ध अपॉइंटमेंट समय चुनें।';

  @override
  String get chooseEligibleDiagnosticBranch =>
      'उपयुक्त डायग्नोस्टिक शाखा चुनें।';

  @override
  String get noEligibleBranches =>
      'कोई मिलती-जुलती शाखा सभी चुनी गई सेवाएँ नहीं देती।';

  @override
  String get liveAppointmentTimes => 'उपलब्ध अपॉइंटमेंट समय';

  @override
  String get liveSlotsNotConfigured =>
      'लाइव अपॉइंटमेंट स्लॉट कॉन्फ़िगर नहीं हैं।';

  @override
  String get appointmentTimesUnavailable => 'अपॉइंटमेंट समय लोड नहीं हो सका।';

  @override
  String get noRequestableTimes =>
      'इस तारीख के लिए अनुरोध योग्य समय उपलब्ध नहीं हैं।';

  @override
  String get requestTimesOnly =>
      'ये केवल पसंदीदा अनुरोध समय हैं, पुष्टि किए गए अपॉइंटमेंट नहीं। शाखा उपलब्धता की पुष्टि करेगी।';

  @override
  String branchDistance(String distance) {
    return '$distance किमी दूर';
  }

  @override
  String get recordsHeader => 'आपकी स्वास्थ्य जानकारी, एक जगह';

  @override
  String get browseReports => 'रिपोर्ट देखें';

  @override
  String get exploreRecords => 'अपने रिकॉर्ड देखें';

  @override
  String get recordsDescription =>
      'रिपोर्ट और देखभाल का इतिहास एक सुरक्षित जगह पर।';

  @override
  String get recordsHeroTitle => 'आपके स्वास्थ्य रिकॉर्ड';

  @override
  String get recordsHeroBody => 'अपनी देखभाल की यात्रा को स्पष्ट रूप से देखें।';

  @override
  String get reportsReadyCount => 'तैयार';

  @override
  String get reportsPendingCount => 'प्रगति में';

  @override
  String get recentReports => 'हाल की रिपोर्ट';

  @override
  String get searchReports => 'रिपोर्ट खोजें';

  @override
  String get allReports => 'सभी';

  @override
  String get laboratoryReports => 'प्रयोगशाला';

  @override
  String get radiologyReports => 'रेडियोलॉजी';

  @override
  String get processingReports => 'प्रक्रिया में';

  @override
  String get readyReports => 'सत्यापन की प्रतीक्षा';

  @override
  String get releasedReports => 'जारी';

  @override
  String get allBranches => 'सभी शाखाएँ';

  @override
  String get allDates => 'कोई भी तारीख';

  @override
  String get lastYear => 'पिछले 12 महीने';

  @override
  String get noReportsYet => 'जारी की गई रिपोर्ट यहाँ दिखाई देंगी।';

  @override
  String get noReportMatches => 'इन फ़िल्टर से कोई रिपोर्ट नहीं मिली।';

  @override
  String get signInForReportHistory =>
      'रिपोर्ट इतिहास देखने के लिए साइन इन करें';

  @override
  String get reportHistoryPrivate =>
      'अतिथि बुकिंग में पुराना रिकॉर्ड शामिल नहीं होता।';

  @override
  String get reportHistorySignedOut =>
      'अतिथि या साइन आउट मोड में रिपोर्ट इतिहास उपलब्ध नहीं है।';

  @override
  String get reportDetailsTitle => 'रिपोर्ट विवरण';

  @override
  String get reportSampleDisclosure => 'सिंथेटिक नमूना · मेडिकल रिकॉर्ड नहीं';

  @override
  String get sampleData => 'नमूना';

  @override
  String get reportPatient => 'मरीज़';

  @override
  String get reportPatientId => 'मरीज़ आईडी';

  @override
  String get reportBranch => 'डायग्नोस्टिक शाखा';

  @override
  String get reportCollected => 'नमूना लिया गया';

  @override
  String get reportReleased => 'जारी';

  @override
  String get reportCategory => 'श्रेणी';

  @override
  String get reportVerified => 'सत्यापित और जारी';

  @override
  String get reportAwaitingVerification => 'सत्यापन की प्रतीक्षा';

  @override
  String get reportProcessing => 'प्रक्रिया में';

  @override
  String get reportNotFinal =>
      'यह रिपोर्ट सत्यापित नहीं है और इसे अंतिम न मानें।';

  @override
  String get reportPdfPreview => 'सुरक्षित रिपोर्ट पूर्वावलोकन';

  @override
  String get reportPdfPlaceholder =>
      'इस ऐप में पूर्वावलोकन के लिए जारी PDF को सुरक्षित रूप से लोड करें।';

  @override
  String get reportPreparation => 'तैयारी';

  @override
  String get reportFollowUp => 'आगे की जानकारी';

  @override
  String get reportDownload => 'रिपोर्ट डाउनलोड करें';

  @override
  String get reportPreviewAction => 'रिपोर्ट का पूर्वावलोकन करें';

  @override
  String get reportDownloadFailure =>
      'जारी रिपोर्ट सुरक्षित रूप से नहीं खुल सकी। कृपया फिर प्रयास करें।';

  @override
  String get reportDownloadDemo => 'डेमो में रिपोर्ट डाउनलोड उपलब्ध नहीं है।';

  @override
  String get reportShare => 'रिपोर्ट साझा करें';

  @override
  String get reportShareConfirmTitle => 'निजी स्वास्थ्य जानकारी साझा करें?';

  @override
  String get reportShareConfirmBody =>
      'केवल तभी जारी रखें जब आपको प्राप्तकर्ता व्यक्ति या ऐप पर भरोसा हो।';

  @override
  String get close => 'बंद करें';

  @override
  String get reportShareUnavailable =>
      'डेमो में साझा करना उपलब्ध नहीं है। कोई रिपोर्ट साझा नहीं हुई।';

  @override
  String get reportPrivacyNote =>
      'लाइव रिपोर्ट केवल सर्वर द्वारा मरीज़ के लिए अधिकृत और सीमित अवधि के प्रमाणित अनुरोध से उपलब्ध होनी चाहिए।';

  @override
  String get reportTimeline => 'स्वास्थ्य समयरेखा';

  @override
  String get reportInsights => 'स्वास्थ्य जानकारी';

  @override
  String get familyRecords => 'परिवार के रिकॉर्ड';

  @override
  String get viewAllReports => 'सभी देखें';

  @override
  String get laboratoryHistory => 'प्रयोगशाला रिपोर्ट';

  @override
  String get radiologyHistory => 'रेडियोलॉजी रिपोर्ट';

  @override
  String get previousAppointments => 'पिछले अपॉइंटमेंट';

  @override
  String get downloadedReports => 'डाउनलोड की गई रिपोर्ट';

  @override
  String get notifications => 'सूचनाएँ';

  @override
  String get timelineDescription => 'आपकी जाँच यात्रा का क्रमवार इतिहास।';

  @override
  String get timelineAll => 'सभी';

  @override
  String get timelineLab => 'लैब';

  @override
  String get timelineRadiology => 'रेडियोलॉजी';

  @override
  String get timelineEmpty => 'आपकी स्वास्थ्य समयरेखा यहाँ दिखाई देगी।';

  @override
  String get healthInsightsDescription =>
      'केवल सत्यापित संरचित परिणाम। यह निदान नहीं है।';

  @override
  String get healthTrendReference => 'संदर्भ सीमा';

  @override
  String get healthTrendPrevious => 'पिछला परिणाम';

  @override
  String get healthTrendProvenance => 'डेटा स्रोत';

  @override
  String get healthTrendSynthetic => 'सिंथेटिक डेमो मान · मेडिकल परिणाम नहीं।';

  @override
  String get healthTrendEmpty =>
      'अभी कोई संगत सत्यापित संरचित परिणाम उपलब्ध नहीं है।';

  @override
  String get familyRecordsDescription =>
      'हर व्यक्ति के रिकॉर्ड के लिए उनकी अपनी सत्यापित अनुमति और सहमति आवश्यक है।';

  @override
  String get familyAddMember => 'परिवार का सदस्य जोड़ें';

  @override
  String get familyCurrentPatient => 'आपकी प्रोफ़ाइल';

  @override
  String get samplePatientName => 'नमूना मरीज़';

  @override
  String get sampleFamilyMemberA => 'नमूना परिवार सदस्य A';

  @override
  String get sampleFamilyMemberB => 'नमूना परिवार सदस्य B';

  @override
  String get familyRelationship => 'रिश्ता';

  @override
  String get familyMother => 'माता';

  @override
  String get familyChild => 'बच्चा';

  @override
  String get familyAccessPending => 'अनुमति आवश्यक';

  @override
  String get familyAccessRequest => 'एक्सेस का अनुरोध करें';

  @override
  String get familyAccessUnavailable =>
      'इस डेमो में पारिवारिक एक्सेस उपलब्ध नहीं है। कोई एक्सेस नहीं दिया गया।';

  @override
  String get familyPrivateNotice =>
      'रिश्ता या साझा मोबाइल नंबर किसी अन्य व्यक्ति के स्वास्थ्य रिकॉर्ड का एक्सेस नहीं देता।';

  @override
  String get notificationPrivacy =>
      'लॉक स्क्रीन पर रिपोर्ट और जाँच का विवरण छिपा रहता है।';

  @override
  String get notificationProcessing => 'एक नमूना रिपोर्ट की प्रक्रिया जारी है।';

  @override
  String get notificationReady =>
      'एक नमूना रिपोर्ट सत्यापन की प्रतीक्षा में है।';

  @override
  String get notificationReleased =>
      'एक नमूना रिपोर्ट सत्यापित कर जारी की गई है।';

  @override
  String get notificationDownload =>
      'सुरक्षित रिपोर्ट एक्सेस साइन इन के बाद उपलब्ध होगा।';

  @override
  String get notificationUnavailable =>
      'इस बिल्ड में रिपोर्ट सूचनाएँ कनेक्ट नहीं हैं।';

  @override
  String get retry => 'फिर प्रयास करें';

  @override
  String get reportSearchClear => 'खोज साफ़ करें';

  @override
  String get paymentsTitle => 'भुगतान और बिलिंग';

  @override
  String get paymentsDemoNotice =>
      'डेमो वित्तीय पूर्वावलोकन · कोई वास्तविक शुल्क या भुगतान रिकॉर्ड नहीं।';

  @override
  String get paymentsCheckout => 'चेकआउट';

  @override
  String get paymentsSecureCheckout => 'सुरक्षित चेकआउट';

  @override
  String get paymentsBookingSummary => 'बुकिंग सारांश';

  @override
  String get paymentsBookingReference => 'बुकिंग संदर्भ';

  @override
  String get paymentsPatient => 'मरीज़';

  @override
  String get paymentsAppointment => 'अपॉइंटमेंट';

  @override
  String get paymentsPriceBreakdown => 'मूल्य विवरण';

  @override
  String get paymentsServices => 'सेवाएँ';

  @override
  String get paymentsDiscount => 'नमूना ऑफ़र';

  @override
  String get paymentsCollectionFee => 'सैंपल कलेक्शन शुल्क';

  @override
  String get paymentsTaxUnavailable =>
      'इस डेमो कोट में कर का विवरण शामिल नहीं है।';

  @override
  String get paymentsTaxLabel => 'कर';

  @override
  String get paymentsEstimatedTotal => 'अनुमानित कुल';

  @override
  String get paymentsQuoteDisclosure =>
      'केवल डेमो अनुमान · सर्वर द्वारा पुष्टि किया गया कोट नहीं।';

  @override
  String get paymentsQuoteExpired =>
      'यह अनुमान समाप्त हो गया है। बुकिंग की फिर से समीक्षा करें।';

  @override
  String get paymentsRefreshQuote => 'अनुमान फिर से देखें';

  @override
  String get paymentsChangeBooking => 'बुकिंग बदलें';

  @override
  String get paymentsContinue => 'जारी रखें';

  @override
  String get paymentsChooseMethod => 'भुगतान का तरीका चुनें';

  @override
  String get paymentsSimulatedMethod => 'सिम्युलेटेड · कोई गेटवे नहीं खुलेगा';

  @override
  String get paymentsNoCardData =>
      'इस डेमो में कार्ड विवरण कभी नहीं लिया जाता।';

  @override
  String get paymentsStatus => 'भुगतान स्थिति';

  @override
  String get paymentsStatusAwaiting => 'ग्राहक की कार्रवाई की प्रतीक्षा';

  @override
  String get paymentsStatusPending => 'सत्यापन लंबित';

  @override
  String get paymentsStatusRefunded => 'रिफंड किया गया';

  @override
  String get paymentsStatusPaid => 'डेमो में भुगतान हुआ';

  @override
  String get paymentsStatusFailed => 'पूरा नहीं हुआ';

  @override
  String get paymentsStatusCancelled => 'रद्द';

  @override
  String get paymentsStatusExpired => 'समाप्त';

  @override
  String get paymentsStatusReconciliation => 'समीक्षा आवश्यक';

  @override
  String get paymentsSimulatePaid => 'भुगतान का डेमो दिखाएँ';

  @override
  String get paymentsSimulatePending => 'लंबित स्थिति का डेमो दिखाएँ';

  @override
  String get paymentsSimulateFailed => 'विफलता का डेमो दिखाएँ';

  @override
  String get paymentsOutcomeDisclosure =>
      'यह केवल सिम्युलेटेड परिणाम है। कोई भुगतान नहीं हुआ या सत्यापित नहीं हुआ।';

  @override
  String get paymentsLiveFinanceDisclosure =>
      'भुगतान और रिफंड की स्थिति Mobile API से प्राप्त रिकॉर्ड पर आधारित है; यह स्क्रीन कोई लेन-देन शुरू या स्वतंत्र रूप से सत्यापित नहीं करती।';

  @override
  String get paymentsRefreshStatus => 'स्थिति फिर से देखें';

  @override
  String get paymentsRetryPayment => 'एक और डेमो प्रयास करें';

  @override
  String get paymentsReturnToBilling => 'बिलिंग पर लौटें';

  @override
  String get paymentsReturnToBooking => 'बुकिंग पर लौटें';

  @override
  String get paymentsBillingCenter => 'बिलिंग केंद्र';

  @override
  String get paymentsHistory => 'भुगतान इतिहास';

  @override
  String get paymentsInvoices => 'इनवॉइस और रसीदें';

  @override
  String get paymentsRefunds => 'रिफंड ट्रैकिंग';

  @override
  String get paymentsBenefits => 'स्वास्थ्य लाभ';

  @override
  String get paymentsOffers => 'ऑफ़र और कूपन';

  @override
  String get paymentsFamilyBilling => 'परिवार की बिलिंग';

  @override
  String get paymentsNoActivity => 'अभी कोई भुगतान गतिविधि नहीं है।';

  @override
  String get paymentsNoInvoices => 'कोई इनवॉइस उपलब्ध नहीं है।';

  @override
  String get paymentsNoRefunds => 'रिफंड की कोई नई जानकारी उपलब्ध नहीं है।';

  @override
  String get paymentsSearch => 'सेवा या शाखा खोजें';

  @override
  String get paymentsFilterAll => 'सभी';

  @override
  String get paymentsFilterPending => 'लंबित';

  @override
  String get paymentsFilterPaid => 'भुगतान हुआ';

  @override
  String get paymentsFilterFailed => 'विफल';

  @override
  String get paymentsInvoiceDetails => 'रसीद का विवरण';

  @override
  String get paymentsDownloadReceipt => 'रसीद डाउनलोड करें';

  @override
  String get paymentsShareReceipt => 'रसीद साझा करें';

  @override
  String get paymentsShareTitle => 'यह वित्तीय दस्तावेज़ साझा करें?';

  @override
  String get paymentsShareBody =>
      'केवल तभी जारी रखें जब आपको प्राप्तकर्ता व्यक्ति या ऐप पर भरोसा हो।';

  @override
  String get paymentsNoPdf =>
      'डेमो में रसीद फ़ाइल उपलब्ध नहीं है। कुछ डाउनलोड नहीं हुआ।';

  @override
  String get paymentsReceiptPdfUnavailable =>
      'Mobile API से रसीद PDF उपलब्ध नहीं है। कोई फ़ाइल डाउनलोड नहीं हुई।';

  @override
  String get paymentsInvoiceLineItemsUnavailable =>
      'Mobile API में सेवा की मदों का विवरण उपलब्ध नहीं है।';

  @override
  String get paymentsReceiptPatient => 'डेमो मरीज़';

  @override
  String get paymentsReceiptBranch => 'नमूना शाखा';

  @override
  String get paymentsReceiptBranchLabel => 'शाखा';

  @override
  String get paymentsReceiptDate => 'तारीख';

  @override
  String get paymentsReceiptService => 'सेवा';

  @override
  String get paymentsReceiptReference => 'भुगतान संदर्भ';

  @override
  String get paymentsReceiptAmount => 'इनवॉइस राशि';

  @override
  String get paymentsReceiptTotal => 'इनवॉइस कुल';

  @override
  String get paymentsReceiptDiscount => 'छूट';

  @override
  String get paymentsReceiptTax => 'कर';

  @override
  String get paymentsReceiptFinalAmount => 'अंतिम राशि';

  @override
  String get paymentsTaxNotProvided =>
      'इस नमूना रसीद में कर की जानकारी नहीं है।';

  @override
  String get paymentsRefundOriginal => 'मूल लेन-देन';

  @override
  String get paymentsRefundAmount => 'अनुरोधित राशि';

  @override
  String get paymentsRefundApproved => 'स्वीकृत राशि';

  @override
  String get paymentsRefundReason => 'कारण';

  @override
  String get paymentsRefundRequested => 'अनुरोधित';

  @override
  String get paymentsRefundCompletionUnknown =>
      'समाप्ति की तारीख उपलब्ध नहीं है।';

  @override
  String get paymentsRefundStatusUnverified => 'स्थिति सत्यापित नहीं है';

  @override
  String get paymentsDateUnavailable => 'Mobile API में उपलब्ध नहीं है';

  @override
  String get paymentsRefundReasonUnavailable =>
      'कारण Mobile API में उपलब्ध नहीं है';

  @override
  String get paymentsBenefitsDescription =>
      'नमूना छूट और गैर-मौद्रिक स्वास्थ्य लाभ देखें।';

  @override
  String get paymentsLiveBillingDescription =>
      'अपने भुगतान और इनवॉइस इतिहास की समीक्षा करें।';

  @override
  String get paymentsWalletUnavailable =>
      'वॉलेट बैलेंस और टॉप-अप उपलब्ध नहीं हैं।';

  @override
  String get paymentsOfferCode => 'ऑफ़र कोड';

  @override
  String get paymentsApplyOffer => 'ऑफ़र लागू करें';

  @override
  String get paymentsOfferApplied => 'इस अनुमान पर नमूना ऑफ़र लागू हुआ।';

  @override
  String get paymentsRemoveOffer => 'ऑफ़र हटाएँ';

  @override
  String get paymentsOfferInvalid =>
      'यह ऑफ़र मान्य नहीं है या समाप्त हो गया है।';

  @override
  String get paymentsOfferDisclosure =>
      'केवल डेमो ऑफ़र · लाइव मोड में ERP को पात्रता और छूट सत्यापित करनी होगी।';

  @override
  String get paymentsFamilyBoundaryTitle =>
      'परिवार की बिलिंग के लिए अनुमति आवश्यक है';

  @override
  String get paymentsFamilyBoundary =>
      'भुगतानकर्ता को अपने-आप किसी अन्य मरीज़ के रिकॉर्ड या वित्तीय विवरण देखने की अनुमति नहीं मिलती।';

  @override
  String get paymentsFamilyRoles =>
      'मरीज़, बुकिंग मालिक, भुगतानकर्ता और इनवॉइस प्राप्तकर्ता अलग-अलग हो सकते हैं।';

  @override
  String get paymentsInvoiceRecipient => 'इनवॉइस प्राप्तकर्ता';

  @override
  String get paymentsNotificationTitle => 'भुगतान सूचनाएँ';

  @override
  String get paymentsNotificationPrivacy =>
      'सूचनाओं में मरीज़, सेवा और राशि का विवरण डिफ़ॉल्ट रूप से छिपा रहता है।';

  @override
  String get paymentsNoNotifications =>
      'इस डेमो में कोई वित्तीय सूचना नहीं है।';

  @override
  String get paymentsNotificationConfirmed => 'नमूना भुगतान की पुष्टि हुई';

  @override
  String get paymentsNotificationPending => 'नमूना भुगतान की पुष्टि लंबित';

  @override
  String get paymentsNotificationFailed => 'नमूना भुगतान पूरा नहीं हुआ';

  @override
  String get paymentsNotificationInvoice => 'नमूना रसीद उपलब्ध';

  @override
  String get paymentsNotificationRefund => 'नमूना रिफंड अपडेट';

  @override
  String get paymentsSampleUpdate => 'नमूना';

  @override
  String get paymentsRefundUnderReview => 'समीक्षाधीन';

  @override
  String get paymentsRefundApprovedStatus => 'स्वीकृत';

  @override
  String get paymentsRefundInitiated => 'शुरू किया गया';

  @override
  String get paymentsRefundProcessing => 'प्रक्रिया में';

  @override
  String get paymentsRefundCompleted => 'पूरा हुआ';

  @override
  String get paymentsRefundResultBody =>
      'Mobile API ने इस भुगतान का रिफंड होने की पुष्टि की है।';

  @override
  String get paymentsRefundRejected => 'अस्वीकृत';

  @override
  String get paymentsRefundFailed => 'विफल';

  @override
  String get paymentsSampleOfferTitle => 'थोड़ी अधिक देखभाल, कम कीमत में';

  @override
  String get paymentsSampleOfferDescription =>
      'पात्र डेमो बुकिंग पर नमूना 10% ऑफ़र।';

  @override
  String get paymentsDateFilter => 'तारीख सीमा';

  @override
  String get paymentsLast30Days => 'पिछले 30 दिन';

  @override
  String get paymentsMethodUpi => 'UPI';

  @override
  String get paymentsMethodDebitCard => 'डेबिट कार्ड';

  @override
  String get paymentsMethodCreditCard => 'क्रेडिट कार्ड';

  @override
  String get paymentsMethodNetBanking => 'नेट बैंकिंग';

  @override
  String get paymentsSampleReference => 'डेमो पूर्वावलोकन';

  @override
  String get paymentsNotSelected => 'चुना नहीं गया';

  @override
  String get paymentsResultSuccessTitle => 'डेमो परिणाम · भुगतान हुआ';

  @override
  String get paymentsResultPendingTitle => 'पुष्टि लंबित है';

  @override
  String get paymentsResultFailedTitle => 'भुगतान पूरा नहीं हुआ';

  @override
  String get paymentsStatusConfirmed => 'भुगतान की पुष्टि हुई';

  @override
  String get paymentsStatusUnavailable => 'स्थिति उपलब्ध नहीं';

  @override
  String get paymentsStatusUnavailableBody =>
      'भुगतान की स्थिति नहीं मिल सकी। दोबारा प्रयास करने से पहले बिलिंग जाँचें या सहायता से संपर्क करें।';

  @override
  String get paymentsResultSuccessBody =>
      'यह सिम्युलेटेड परिणाम है। कोई वास्तविक भुगतान या बुकिंग नहीं हुई।';

  @override
  String get paymentsResultPendingBody =>
      'अभी भुगतान की पुष्टि नहीं हो सकी। बाद में फिर देखें; दूसरा भुगतान शुरू न करें।';

  @override
  String get paymentsResultFailedBody =>
      'यह नमूना प्रयास पूरा नहीं हुआ। कोई वास्तविक शुल्क नहीं लगा।';

  @override
  String get paymentsPaymentReference => 'भुगतान संदर्भ';

  @override
  String get paymentsViewReceipt => 'नमूना रसीद देखें';

  @override
  String get paymentsSupport => 'सहायता से संपर्क करें';

  @override
  String get collectionHomeTitle => 'घर से सैंपल संग्रह';

  @override
  String get collectionHeroTitle => 'गुणवत्तापूर्ण जाँच, आपके घर तक';

  @override
  String get collectionHeroBody =>
      'घर से पात्र जाँच सेवाओं का अनुरोध करें और स्थिति की स्पष्ट जानकारी देखें।';

  @override
  String get collectionBookNow => 'घर से संग्रह बुक करें';

  @override
  String get collectionExploreTests => 'जाँच सेवाएँ देखें';

  @override
  String get collectionEyebrow => 'घर पर देखभाल';

  @override
  String get collectionHeroDemoNote =>
      'डेमो पूर्वावलोकन · कोई वास्तविक संग्रह बुक नहीं होता।';

  @override
  String get collectionPopularTests => 'लोकप्रिय जाँच';

  @override
  String get collectionSeeAll => 'सभी देखें';

  @override
  String get collectionSampleData => 'नमूना';

  @override
  String get collectionSelectTest => 'जाँच चुनें';

  @override
  String get collectionCatalogUnavailable => 'जाँच सेवाएँ लोड नहीं हो सकीं';

  @override
  String get collectionRetryOrExplore =>
      'कैटलॉग फिर से लोड करें या उपलब्ध सेवाएँ देखें।';

  @override
  String get collectionNoEligibleTests =>
      'घर से संग्रह के लिए कोई जाँच उपलब्ध नहीं';

  @override
  String get collectionEligibilityUnavailable =>
      'घर से संग्रह की पात्रता डायग्नोस्टिक कैटलॉग से मिलनी चाहिए।';

  @override
  String get collectionHowItWorks => 'घर से संग्रह कैसे काम करता है';

  @override
  String get collectionHowItWorksBody =>
      'अनुरोध भेजें; डायग्नोस्टिक शाखा पुष्टि करेगी।';

  @override
  String get collectionStepChoose => 'जाँच चुनें';

  @override
  String get collectionStepChooseBody =>
      'मौजूदा डायग्नोस्टिक कैटलॉग देखें और जाँच चुनें।';

  @override
  String get collectionStepAddress => 'संग्रह का पता जोड़ें';

  @override
  String get collectionStepAddressBody =>
      'सेवा योग्य पता दर्ज करें। उपलब्धता की पुष्टि शाखा करेगी।';

  @override
  String get collectionStepConfirm => 'पसंदीदा समय चुनें';

  @override
  String get collectionStepConfirmBody =>
      'पसंदीदा समय केवल अनुरोध है, पुष्टि किया गया अपॉइंटमेंट नहीं।';

  @override
  String get collectionWhyTitle => 'स्पष्ट और भरोसेमंद देखभाल';

  @override
  String get collectionWhyBody =>
      'शाखा, अनुरोध की स्थिति और सत्यापित अपडेट एक जगह देखें। स्टाफ की लाइव लोकेशन नहीं दिखाई जाती।';

  @override
  String get collectionCoverageTitle => 'संग्रह क्षेत्र जाँचें';

  @override
  String get collectionCoverageBody =>
      'शाखा और पिन कोड का मिलान केवल सत्यापित सेवा डेटा उपलब्ध होने पर दिखाया जाता है।';

  @override
  String get collectionAddresses => 'पते प्रबंधित करें';

  @override
  String get collectionDefaultAddress => 'डिफ़ॉल्ट';

  @override
  String get collectionSetDefault => 'डिफ़ॉल्ट बनाएँ';

  @override
  String get collectionAddressHomeLabel => 'घर';

  @override
  String get collectionAddressWorkLabel => 'कार्यस्थल';

  @override
  String get collectionAddressOtherLabel => 'अन्य';

  @override
  String get collectionUpcomingTitle => 'आपका अगला संग्रह';

  @override
  String get collectionUpcomingBody =>
      'केवल आपके खाते से जुड़े घर-संग्रह अनुरोध दिखते हैं।';

  @override
  String get collectionPrivateBookings => 'आपके संग्रह निजी हैं';

  @override
  String get collectionPrivateBookingsBody =>
      'अपने खाते से जुड़े घर-संग्रह अनुरोध देखने के लिए साइन इन करें।';

  @override
  String get collectionNoUpcoming => 'कोई आगामी संग्रह नहीं';

  @override
  String get collectionNoUpcomingBody =>
      'घर से संग्रह का अनुरोध बनने के बाद यहाँ दिखेगा।';

  @override
  String get collectionPreparationTitle => 'तैयारी संबंधी जानकारी';

  @override
  String get collectionPreparationBody =>
      'चुनी गई जाँच के सत्यापित निर्देशों का ही पालन करें।';

  @override
  String get collectionPreparationQuestion => 'तैयारी के निर्देश कहाँ मिलेंगे?';

  @override
  String get collectionPreparationAnswer =>
      'तैयारी की आवश्यकताएँ हर जाँच के लिए अलग हो सकती हैं। चुनी गई जाँच के प्रकाशित निर्देश देखें या डायग्नोस्टिक शाखा से संपर्क करें। यह ऐप चिकित्सकीय सलाह नहीं देता।';

  @override
  String get collectionFaqQuestion => 'क्या मेरा पसंदीदा संग्रह समय पक्का है?';

  @override
  String get collectionFaqAnswer =>
      'नहीं। डायग्नोस्टिक शाखा की पुष्टि होने तक पसंदीदा समय केवल अनुरोध है। अपुष्ट समय पर निर्भर न रहें।';

  @override
  String get collectionCartConflict =>
      'जाँच नहीं जोड़ी जा सकी। पहले मौजूदा बुकिंग कार्ट देखें।';

  @override
  String get collectionAddressesIntro =>
      'सहेजा गया पता चुनें या इस डेमो सत्र के लिए पता जोड़ें।';

  @override
  String get collectionAddressesUnavailable =>
      'स्वीकृत मरीज़-पता सेवा जुड़ने तक सहेजे गए पते उपलब्ध नहीं हैं।';

  @override
  String get collectionAddressDemoNotice =>
      'डेमो पते काल्पनिक हैं और केवल इस ऐप सत्र की मेमोरी में रहते हैं। इन्हें किसी सेवा को नहीं भेजा जाता।';

  @override
  String get collectionAddAddress => 'पता जोड़ें';

  @override
  String get collectionEditAddress => 'पता संपादित करें';

  @override
  String get collectionDeleteAddress => 'पता हटाएँ';

  @override
  String get collectionDeleteAddressConfirm =>
      'क्या इस डेमो सत्र से यह पता हटाएँ?';

  @override
  String get collectionAddressLabel => 'पते का नाम';

  @override
  String get collectionCity => 'शहर';

  @override
  String get collectionFieldRequired => 'आगे बढ़ने के लिए जानकारी दर्ज करें।';

  @override
  String get collectionChooseSavedAddress => 'सहेजा गया पता चुनें';

  @override
  String get collectionPatientTitle => 'संग्रह के लिए मरीज़';

  @override
  String get collectionPatientDemoNotice =>
      'डेमो मोड में काल्पनिक मरीज़ संदर्भ है। किसी मरीज़ की पहचान सत्यापित नहीं होती।';

  @override
  String get collectionCurrentPatient => 'वर्तमान खाता';

  @override
  String get collectionCurrentPatientBody =>
      'प्रमाणित खाते से मरीज़ का स्वामित्व तय होता है। डेमो में यह नमूना पहचान है।';

  @override
  String get collectionFamilyPatient => 'परिवार का अन्य सदस्य';

  @override
  String get collectionFamilyPatientBody =>
      'सत्यापित सहमति और अनुमति उपलब्ध होने तक परिवार के रिकॉर्ड उपलब्ध नहीं हैं।';

  @override
  String get collectionFamilyConsentBoundary =>
      'रिश्तेदारी या साझा मोबाइल नंबर से अनुमति नहीं मिलती। लाइव पारिवारिक बुकिंग के लिए बैकएंड से सत्यापित सहमति चाहिए।';

  @override
  String get collectionContinueForCurrent => 'इस खाते के लिए जारी रखें';

  @override
  String get collectionHistory => 'संग्रह इतिहास';

  @override
  String get collectionHistoryUnavailable => 'संग्रह इतिहास लोड नहीं हो सका।';

  @override
  String get collectionSearch => 'संग्रह खोजें';

  @override
  String get collectionFilterAll => 'सभी';

  @override
  String get collectionFilterUpcoming => 'आगामी';

  @override
  String get collectionFilterPending => 'लंबित';

  @override
  String get collectionFilterCompleted => 'पूरे हुए';

  @override
  String get collectionFilterCancelled => 'रद्द';

  @override
  String get collectionNoHistory => 'कोई मेल खाता संग्रह नहीं';

  @override
  String get collectionNoHistoryBody => 'दूसरा फ़िल्टर या खोज शब्द आज़माएँ।';

  @override
  String get collectionTrackingTitle => 'संग्रह विवरण';

  @override
  String get collectionAppointmentUnavailable =>
      'यह संग्रह उपलब्ध नहीं है या इस खाते के लिए अधिकृत नहीं है।';

  @override
  String get collectionDateToConfirm => 'तारीख की पुष्टि होनी है';

  @override
  String get collectionStatusPending => 'पुष्टि की प्रतीक्षा में';

  @override
  String get collectionStatusConfirmed => 'बुकिंग की पुष्टि हुई';

  @override
  String get collectionStatusAssigned => 'संग्रह स्टाफ नियुक्त';

  @override
  String get collectionStatusOnTheWay => 'स्टाफ रास्ते में है';

  @override
  String get collectionStatusArrived => 'स्टाफ पहुँच गया';

  @override
  String get collectionStatusCollected => 'सैंपल लिया गया';

  @override
  String get collectionStatusReceived => 'सैंपल लैब पहुँचा';

  @override
  String get collectionStatusProcessing => 'सैंपल की जाँच जारी';

  @override
  String get collectionStatusReportReady => 'रिपोर्ट तैयार';

  @override
  String get collectionStatusFailed => 'संग्रह पूरा नहीं हुआ';

  @override
  String get collectionSampleDisclosure =>
      'काल्पनिक डेमो रिकॉर्ड · वास्तविक संग्रह, अपॉइंटमेंट, स्टाफ नियुक्ति या मेडिकल परिणाम नहीं।';

  @override
  String get collectionPreferredDate => 'पसंदीदा संग्रह समय';

  @override
  String get collectionTimeline => 'स्थिति अपडेट';

  @override
  String get collectionTimelineOnlyCurrent =>
      'जुड़ी बुकिंग से केवल नवीनतम स्थिति उपलब्ध है। पुराना इवेंट इतिहास उपलब्ध नहीं है।';

  @override
  String get collectionStaffTitle => 'संग्रह पेशेवर';

  @override
  String get collectionStaffUnavailable =>
      'स्टाफ नियुक्ति का विवरण उपलब्ध नहीं है। स्टाफ की लोकेशन या निजी संपर्क नहीं दिखाया जाता।';

  @override
  String get collectionCancelTitle => 'संग्रह अनुरोध रद्द करें?';

  @override
  String get collectionCancelBody =>
      'रद्द करने का अनुरोध केवल समर्थित बुकिंग सेवा से भेजा जाता है। इससे रिफंड की गारंटी नहीं मिलती।';

  @override
  String get collectionCancelReason => 'कारण (वैकल्पिक)';

  @override
  String get collectionCancellationSubmitted =>
      'बुकिंग सेवा को रद्द करने का अनुरोध भेजा गया।';

  @override
  String get collectionActionUnavailable =>
      'इस संग्रह के लिए यह कार्रवाई उपलब्ध नहीं है।';

  @override
  String get collectionRescheduleUnavailable =>
      'स्वीकृत मरीज़ पुनर्निर्धारण सेवा जुड़ने तक समय बदलना उपलब्ध नहीं है।';

  @override
  String get collectionPreferredWindow => 'पसंदीदा समय चुनें';

  @override
  String get collectionReschedulePending =>
      'डेमो अनुरोध अपडेट हुआ। पसंदीदा समय की पुष्टि नहीं हुई है।';

  @override
  String get collectionRequestReschedule => 'दूसरा समय अनुरोध करें';

  @override
  String get collectionNoGpsDisclosure =>
      'लाइव GPS ट्रैकिंग या अनुमानित आगमन समय उपलब्ध नहीं है।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get accountDashboardTitle => 'आपका खाता';

  @override
  String get accountLanguage => 'भाषा';

  @override
  String get accountEnglish => 'अंग्रेज़ी';

  @override
  String get accountDashboardHeading => 'आपकी देखभाल, एक जगह';

  @override
  String get accountDashboardBody =>
      'आपकी प्रोफ़ाइल और खाता सुविधाएँ एक निजी स्थान पर।';

  @override
  String get accountDemoIdentity =>
      'काल्पनिक डेमो प्रोफ़ाइल · वास्तविक मरीज़ खाता नहीं';

  @override
  String get accountVerified => 'सत्यापित खाता';

  @override
  String get accountVerificationPending => 'इस डेमो में सत्यापन उपलब्ध नहीं है';

  @override
  String get accountPrimaryBranch => 'मुख्य शाखा';

  @override
  String get accountBranchNotSet => 'जुड़ी प्रोफ़ाइल सेवा से उपलब्ध नहीं';

  @override
  String get accountEditProfile => 'व्यक्तिगत जानकारी';

  @override
  String get accountSettings => 'खाता सेटिंग';

  @override
  String get accountProfileCompletion => 'प्रोफ़ाइल की मूल जानकारी';

  @override
  String get accountProfileCompletionBody =>
      'केवल वैकल्पिक संपर्क जानकारी। प्रोफ़ाइल पूरी करने के लिए स्वास्थ्य जानकारी आवश्यक नहीं है।';

  @override
  String get accountMyHealthRecords => 'स्वास्थ्य रिकॉर्ड';

  @override
  String get accountMyAppointments => 'अपॉइंटमेंट';

  @override
  String get accountMyFamily => 'परिवार का स्वास्थ्य';

  @override
  String get accountHomeCollection => 'घर से सैंपल संग्रह';

  @override
  String get accountPaymentsInvoices => 'भुगतान और बिल';

  @override
  String get accountSavedAddresses => 'सहेजे गए पते';

  @override
  String get accountNotificationSettings => 'सूचना प्राथमिकताएँ';

  @override
  String get accountHelpSupport => 'सहायता और समर्थन';

  @override
  String get accountHealthProfile => 'स्वास्थ्य प्रोफ़ाइल';

  @override
  String get accountEditProfileTitle => 'व्यक्तिगत जानकारी';

  @override
  String get accountEditProfileBody =>
      'इस डेमो सत्र में केवल ये काल्पनिक विवरण बदले जा सकते हैं।';

  @override
  String get accountPatientIdImmutable =>
      'मरीज़ आईडी पहचान का हिस्सा है और यहाँ बदली नहीं जा सकती।';

  @override
  String get accountName => 'पूरा नाम';

  @override
  String get accountNameRequired => 'नाम दर्ज करें।';

  @override
  String get accountEmailOptional => 'ईमेल (वैकल्पिक)';

  @override
  String get accountEmailInvalid => 'सही ईमेल दर्ज करें या खाली छोड़ें।';

  @override
  String get accountEmergencyContactOptional => 'आपातकालीन संपर्क (वैकल्पिक)';

  @override
  String get accountEmergencyContactInvalid =>
      'सही संपर्क नंबर दर्ज करें या खाली छोड़ें।';

  @override
  String get accountDiscardEditsTitle => 'बदलाव छोड़ें?';

  @override
  String get accountDiscardEditsBody =>
      'आपकी सहेजी न गई प्रोफ़ाइल जानकारी हट जाएगी।';

  @override
  String get accountSavedDemo =>
      'केवल इस डेमो सत्र में सहेजा गया। कुछ भी भेजा नहीं गया।';

  @override
  String get accountLiveEditingUnavailable =>
      'स्वीकृत मरीज़ अपडेट और सत्यापन सेवा जुड़ने तक प्रोफ़ाइल संपादन उपलब्ध नहीं है।';

  @override
  String get accountHealthProfileTitle => 'स्वास्थ्य प्रोफ़ाइल';

  @override
  String get accountSelfReportedNotice =>
      'वैकल्पिक, स्वयं बताई गई जानकारी। यह चिकित्सक द्वारा सत्यापित नहीं है और केवल इस डेमो सत्र में रखी जाती है।';

  @override
  String get accountHealthEmpty => 'स्वास्थ्य संबंधी कोई जानकारी दर्ज नहीं है।';

  @override
  String get accountBloodGroupOptional => 'रक्त समूह (वैकल्पिक)';

  @override
  String get accountBloodGroupInvalid =>
      'A+, B-, AB+ या O- जैसा मान्य रक्त समूह दर्ज करें।';

  @override
  String get accountHeightCmOptional => 'लंबाई सेमी में (वैकल्पिक)';

  @override
  String get accountWeightKgOptional => 'वज़न किग्रा में (वैकल्पिक)';

  @override
  String get accountAllergiesOptional => 'एलर्जी (वैकल्पिक)';

  @override
  String get accountConditionsOptional =>
      'मौजूदा स्वास्थ्य स्थितियाँ (वैकल्पिक)';

  @override
  String get accountMedicationsOptional => 'वर्तमान दवाएँ (वैकल्पिक)';

  @override
  String get accountMedicalNotesOptional => 'ज़रूरी टिप्पणियाँ (वैकल्पिक)';

  @override
  String get accountHeightInvalid => '30 से 270 सेमी के बीच लंबाई दर्ज करें।';

  @override
  String get accountWeightInvalid => '2 से 500 किग्रा के बीच वज़न दर्ज करें।';

  @override
  String get accountHealthSavedDemo =>
      'स्वास्थ्य प्रोफ़ाइल केवल इस डेमो सत्र में सहेजी गई।';

  @override
  String get accountFamilyTitle => 'परिवार का स्वास्थ्य';

  @override
  String get accountFamilyBody =>
      'रिश्ते, पहचान और एक्सेस अनुमति अलग-अलग प्रबंधित करें।';

  @override
  String get accountFamilyAccessNotice =>
      'रिश्ता जोड़ने से खाता लिंक नहीं होता और रिपोर्ट, अपॉइंटमेंट या बिल का एक्सेस नहीं मिलता।';

  @override
  String get accountFamilyName => 'दिखाने का नाम';

  @override
  String get accountRelationshipParent => 'माता-पिता';

  @override
  String get accountRelationshipSpouse => 'जीवनसाथी';

  @override
  String get accountRelationshipOther => 'परिवार का अन्य सदस्य';

  @override
  String get accountFamilyAddDisclaimer =>
      'केवल डेमो प्रविष्टि। मरीज़ आईडी, फ़ोन नंबर या मेडिकल जानकारी नहीं माँगी या लिंक की जाती।';

  @override
  String get accountFamilyUnlinked => 'लिंक नहीं है';

  @override
  String get accountFamilyLinkPending => 'लिंक अनुरोध लंबित';

  @override
  String get accountFamilyLinked => 'पहचान लिंक है';

  @override
  String get accountConsentNone => 'कोई अनुमति नहीं';

  @override
  String get accountConsentPending => 'अनुमति लंबित';

  @override
  String get accountConsentGranted => 'अनुमति दी गई';

  @override
  String get accountConsentRevoked => 'अनुमति वापस ली गई';

  @override
  String get accountRequestAuthorization => 'अनुमति का अनुरोध करें';

  @override
  String get accountAuthorizationPending => 'सत्यापित सहमति की प्रतीक्षा में';

  @override
  String get accountWithdrawAuthorization => 'अनुरोध वापस लें';

  @override
  String get accountRevokeAuthorization => 'एक्सेस वापस लें';

  @override
  String get accountNoFamilyRecords =>
      'परिवार के रिकॉर्ड उपलब्ध नहीं हैं। सत्यापित पहचान, सहमति और बैकएंड अनुमति आवश्यक है।';

  @override
  String get accountRequestSubmitted =>
      'डेमो अनुरोध लंबित दिखाया गया। कोई एक्सेस नहीं दिया गया।';

  @override
  String get accountRequestWithdrawn =>
      'डेमो अनुरोध वापस लिया गया। परिवार का कोई एक्सेस सक्रिय नहीं है।';

  @override
  String get accountFamilySavedDemo =>
      'परिवार का संबंध केवल इस डेमो सत्र में जोड़ा गया।';

  @override
  String get accountRelationshipSpouseLabel => 'जीवनसाथी';

  @override
  String get accountRelationshipChildLabel => 'बच्चा';

  @override
  String get accountSecurityTitle => 'खाता सुरक्षा';

  @override
  String get accountSecurityIntro =>
      'ज़रूरी सत्यापित सेवाएँ जुड़ने तक संवेदनशील खाता कार्रवाइयाँ उपलब्ध नहीं हैं।';

  @override
  String get accountPasswordChangeUnavailable =>
      'पासवर्ड बदलने के लिए स्वीकृत पुनः-प्रमाणीकरण सेवा आवश्यक है।';

  @override
  String get accountMobileChangeUnavailable =>
      'मोबाइल नंबर बदलने के लिए सर्वर-साइड सत्यापन आवश्यक है।';

  @override
  String get accountEmailVerificationUnavailable =>
      'ईमेल सत्यापन जुड़ा नहीं है।';

  @override
  String get accountSessionsUnavailable =>
      'सक्रिय सत्र प्रबंधन उपलब्ध नहीं है।';

  @override
  String get accountGlobalSignoutUnavailable =>
      'सभी उपकरणों से साइन आउट समर्थित नहीं है। यहाँ साइन आउट करने से इस उपकरण का स्थानीय सत्र हटेगा।';

  @override
  String get accountDeleteUnavailable =>
      'खाता हटाने के अनुरोध के लिए सत्यापित सेवा और डेटा-प्रतिधारण समीक्षा आवश्यक है।';

  @override
  String get accountRecovery => 'खाता पुनर्प्राप्ति';

  @override
  String get accountSignOut => 'इस उपकरण से साइन आउट करें';

  @override
  String get accountSignOutError =>
      'स्थानीय साइन आउट पूरा हुआ, लेकिन सर्वर रद्दीकरण की पुष्टि नहीं हो सकी।';

  @override
  String get accountLocalSignOutFailed =>
      'यह उपकरण सहेजे गए लॉगिन विवरण हटाने की पुष्टि नहीं कर सका। यह न मानें कि सत्र समाप्त हो गया है।';

  @override
  String get accountNotificationPreferences => 'सूचना प्राथमिकताएँ';

  @override
  String get accountNotificationsIntro =>
      'ये स्विच केवल इस काल्पनिक डेमो सत्र में बदलते हैं। सिस्टम सूचना अनुमति और सर्वर डिलीवरी जुड़ी नहीं है।';

  @override
  String get accountEssentialNotifications => 'सेवा अपडेट';

  @override
  String get accountBookingUpdates => 'बुकिंग पुष्टि';

  @override
  String get accountAppointmentReminders => 'अपॉइंटमेंट रिमाइंडर';

  @override
  String get accountCollectionUpdates => 'घर से संग्रह अपडेट';

  @override
  String get accountReportAvailability => 'रिपोर्ट उपलब्धता';

  @override
  String get accountPaymentUpdates => 'भुगतान पुष्टि';

  @override
  String get accountRefundUpdates => 'रिफंड अपडेट';

  @override
  String get accountPromotionalNotifications => 'वैकल्पिक संदेश';

  @override
  String get accountHealthOffers => 'स्वास्थ्य ऑफ़र';

  @override
  String get accountMarketingMessages => 'प्रचार संदेश';

  @override
  String get accountDemoPreferencesSaved =>
      'प्राथमिकता केवल इस डेमो सत्र में सहेजी गई।';

  @override
  String get accountPrivacyTitle => 'गोपनीयता और सहमति';

  @override
  String get accountPrivacyOverview =>
      'गोपनीयता नियंत्रण सत्यापित बैकएंड सुरक्षा या कानूनी समीक्षा का विकल्प नहीं हैं।';

  @override
  String get accountPrivacyControls => 'उपलब्ध नियंत्रण';

  @override
  String get accountDataAccess => 'खाता डेटा एक्सेस';

  @override
  String get accountFamilyConsent => 'परिवार साझाकरण और सहमति';

  @override
  String get accountLocationPrivacy =>
      'इस प्रोफ़ाइल अनुभव में लोकेशन का उपयोग नहीं होता।';

  @override
  String get accountLockScreenPrivacy =>
      'सूचना पूर्वावलोकन में संवेदनशील स्वास्थ्य जानकारी नहीं दिखाई जाती।';

  @override
  String get accountDeleteRequestUnavailable =>
      'सत्यापित खाता हटाने की सेवा जुड़ी नहीं है।';

  @override
  String get accountCorrectionUnavailable =>
      'मरीज़ डेटा सुधार सेवा जुड़ी नहीं है।';

  @override
  String get accountLegalDocumentsUnavailable =>
      'इस बिल्ड में स्वीकृत गोपनीयता और उपयोग की शर्तें उपलब्ध नहीं हैं।';

  @override
  String get accountLegalDisclaimer =>
      'तकनीकी UI नियंत्रण कानूनी अनुपालन सुनिश्चित नहीं करते। कानूनी/गोपनीयता समीक्षा और बैकएंड सहमति रिकॉर्ड आवश्यक हैं।';

  @override
  String get accountPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get accountTerms => 'सेवा की शर्तें';

  @override
  String get accountSupportTitle => 'सहायता और समर्थन';

  @override
  String get accountSupportIntro =>
      'सामान्य सहायता विषय देखें। संपर्क विवरण और टिकट जमा करना जुड़ा नहीं है।';

  @override
  String get accountNoVerifiedContact =>
      'इस बिल्ड में सत्यापित शाखा फ़ोन, ईमेल या कामकाज का समय उपलब्ध नहीं है।';

  @override
  String get accountSupportBookings => 'बुकिंग और अपॉइंटमेंट';

  @override
  String get accountSupportReports => 'रिपोर्ट और रिकॉर्ड';

  @override
  String get accountSupportBilling => 'भुगतान और रिफंड';

  @override
  String get accountSupportCollection => 'घर से सैंपल संग्रह';

  @override
  String get accountSupportTicketUnavailable =>
      'स्वीकृत सहायता सेवा जुड़ने तक सहायता टिकट उपलब्ध नहीं हैं।';

  @override
  String get accountSignInRequired =>
      'निजी खाता जानकारी देखने के लिए साइन इन करें।';

  @override
  String get accountGuestRestricted =>
      'अतिथि पूर्वावलोकन में निजी प्रोफ़ाइल, स्वास्थ्य या परिवार की जानकारी उपलब्ध नहीं है।';

  @override
  String get accountOpenSignIn => 'साइन इन पर जाएँ';

  @override
  String get accountUnavailable =>
      'स्वीकृत मरीज़ सेवा जुड़ने तक यह सुविधा उपलब्ध नहीं है।';

  @override
  String get notificationHubTitle => 'सूचनाएँ';

  @override
  String get notificationHeroEyebrow => 'आपकी देखभाल, एक जगह';

  @override
  String get notificationHeroTitle => 'ज़रूरी अपडेट';

  @override
  String notificationUnreadSummary(int count) {
    return 'अपठित अपडेट: $count';
  }

  @override
  String get notificationPrivacyBanner => 'गोपनीयता का ध्यान';

  @override
  String get notificationPushDisabledBody =>
      'पुश प्रीव्यू और वास्तविक डिलीवरी बंद हैं। इस डेमो में केवल काल्पनिक इन-ऐप उदाहरण हैं।';

  @override
  String get notificationCategoryAppointments => 'अपॉइंटमेंट';

  @override
  String get notificationCategoryReports => 'रिपोर्ट';

  @override
  String get notificationCategoryPayments => 'भुगतान';

  @override
  String get notificationCategoryCollection => 'घर से संग्रह';

  @override
  String get notificationCategoryAccount => 'खाता और सुरक्षा';

  @override
  String get notificationCategoryOffers => 'ऑफ़र और अपडेट';

  @override
  String get notificationFilterAll => 'सभी';

  @override
  String get notificationRecentTitle => 'हाल के अपडेट';

  @override
  String get notificationMarkAllRead => 'सभी पढ़े हुए करें';

  @override
  String get notificationMarkRead => 'पढ़ा हुआ करें';

  @override
  String get notificationMarkUnread => 'अपठित करें';

  @override
  String get notificationDemoLabel =>
      'काल्पनिक डेमो उदाहरण · कोई संदेश नहीं भेजा गया';

  @override
  String get notificationEmptyTitle => 'आपके सभी अपडेट देख लिए गए';

  @override
  String get notificationEmptyBody => 'इस डेमो खाते के नए अपडेट यहाँ दिखेंगे।';

  @override
  String get notificationLoadFailed => 'सूचनाएँ लोड नहीं हो सकीं।';

  @override
  String get notificationLoadOlder => 'पुराने अपडेट लोड करें';

  @override
  String get notificationLoadMoreFailed =>
      'पुराने अपडेट लोड नहीं हो सके। फिर प्रयास करें।';

  @override
  String get notificationUpdateFailed => 'इस सूचना को अपडेट नहीं किया जा सका।';

  @override
  String get notificationDetailsTitle => 'अपडेट का विवरण';

  @override
  String get notificationDestinationUnavailable => 'यह अपडेट उपलब्ध नहीं है';

  @override
  String get notificationNoLongerAvailable =>
      'यह समाप्त हो गया हो सकता है या इस खाते का नहीं हो सकता।';

  @override
  String get notificationDetailPrivacy =>
      'इस अपडेट में रिपोर्ट का परिणाम, निदान, मरीज़ पहचान या भुगतान विवरण नहीं है।';

  @override
  String get notificationActionAppointments => 'अपॉइंटमेंट देखें';

  @override
  String get notificationActionRecords => 'स्वास्थ्य रिकॉर्ड खोलें';

  @override
  String get notificationActionBilling => 'बिलिंग खोलें';

  @override
  String get notificationActionCollection => 'संग्रह देखें';

  @override
  String get notificationActionSecurity => 'सुरक्षा सेटिंग खोलें';

  @override
  String get notificationActionFamily => 'परिवार की अनुमति देखें';

  @override
  String get notificationActionExplore => 'सेवाएँ देखें';

  @override
  String get notificationSampleBookingTitle => 'डेमो अपॉइंटमेंट की पुष्टि';

  @override
  String get notificationSampleBookingBody =>
      'इस डेमो में काल्पनिक बुकिंग उदाहरण दिखाया गया है।';

  @override
  String get notificationSampleBookingDetails =>
      'यह केवल इंटरफ़ेस दिखाने के लिए काल्पनिक बुकिंग अपडेट है। यह वास्तविक अपॉइंटमेंट या पुष्टि नहीं है।';

  @override
  String get notificationSampleReportTitle => 'डेमो रिपोर्ट स्थिति अपडेट';

  @override
  String get notificationSampleReportBody =>
      'डेमो डेटा में काल्पनिक रिपोर्ट को जारी दिखाया गया है।';

  @override
  String get notificationSampleReportDetails =>
      'यह वास्तविक मरीज़ रिपोर्ट नहीं है। इसमें कोई परिणाम, मेडिकल जानकारी, PDF या डाउनलोड नहीं है।';

  @override
  String get notificationSamplePaymentTitle => 'डेमो भुगतान लंबित है';

  @override
  String get notificationSamplePaymentBody =>
      'यह काल्पनिक भुगतान उदाहरण है, वास्तविक लेन-देन नहीं।';

  @override
  String get notificationSamplePaymentDetails =>
      'कोई भुगतान शुरू, चार्ज या सत्यापित नहीं हुआ। डेमो में लेन-देन संदर्भ नहीं है।';

  @override
  String get notificationSampleCollectionTitle => 'डेमो संग्रह स्थिति अपडेट';

  @override
  String get notificationSampleCollectionBody =>
      'यह काल्पनिक संग्रह स्थिति केवल इस डेमो में दिखती है।';

  @override
  String get notificationSampleCollectionDetails =>
      'कोई संग्रहकर्ता नियुक्त नहीं हुआ है और लाइव लोकेशन या आगमन का अनुमान उपलब्ध नहीं है।';

  @override
  String get notificationSamplePrivacyTitle => 'गोपनीयता की जानकारी';

  @override
  String get notificationSamplePrivacyBody =>
      'जानें कि इस डेमो में खाता अपडेट मेडिकल जानकारी से अलग कैसे हैं।';

  @override
  String get notificationSamplePrivacyDetails =>
      'यह सामान्य जानकारी है, किसी वास्तविक खाता घटना या सुरक्षा समस्या का अलर्ट नहीं।';

  @override
  String get notificationSampleHealthTitle => 'रोकथाम की देखभाल के छोटे कदम';

  @override
  String get notificationSampleHealthBody =>
      'सामान्य और व्यक्तिगत न की गई स्वास्थ्य जागरूकता जानकारी देखें।';

  @override
  String get notificationSampleHealthDetails =>
      'शैक्षिक सामग्री मेडिकल सलाह नहीं है और स्वास्थ्य रिकॉर्ड से व्यक्तिगत नहीं की गई है।';

  @override
  String get notificationGenericTitle => 'खाता अपडेट';

  @override
  String get notificationGenericBody =>
      'इस डेमो में एक काल्पनिक अपडेट उपलब्ध है।';

  @override
  String get notificationGenericDetails =>
      'इस उदाहरण में कोई सत्यापित लाइव घटना या मरीज़ जानकारी नहीं है।';

  @override
  String get notificationPushDisabledTitle => 'पुश सूचनाएँ कॉन्फ़िगर नहीं हैं';

  @override
  String get notificationSecurityAlertsTitle => 'महत्वपूर्ण सुरक्षा अलर्ट';

  @override
  String get notificationSecurityAlertsBody =>
      'सुरक्षा सूचनाएँ सत्यापित बैकएंड घटनाओं के लिए हैं और यहाँ बंद नहीं की जा सकतीं।';

  @override
  String get notificationOtherChannelsDisabled => 'SMS और ईमेल उपलब्ध नहीं';

  @override
  String get notificationChannelsDisabledBody =>
      'कोई संदेश प्रदाता या मरीज़ डिलीवरी प्राथमिकता API कॉन्फ़िगर नहीं है।';

  @override
  String get notificationPushLogoutFailed =>
      'यह उपकरण पुश टोकन हटाने की पुष्टि नहीं कर सका। उपकरण साझा करने से पहले सहायता लें।';

  @override
  String get notificationEngagementTitle => 'स्वास्थ्य जानकारी और अपडेट';

  @override
  String get notificationEngagementIntro =>
      'सामान्य शिक्षा और सेवा जानकारी देखें। यहाँ कुछ भी आपके स्वास्थ्य रिकॉर्ड पर आधारित नहीं है।';

  @override
  String get notificationEngagementHero => 'आपकी देखभाल यात्रा के लिए जानकारी';

  @override
  String get notificationAnnouncementsTitle => 'घोषणाएँ';

  @override
  String get notificationSampleAnnouncementTitle =>
      'केयर हब में आपका स्वागत है';

  @override
  String get notificationSampleAnnouncementBody =>
      'इस काल्पनिक डेमो में उपलब्ध डायग्नोस्टिक सेवाएँ देखें। कोई शाखा सूचना या सेवा बदलाव घोषित नहीं किया जा रहा।';

  @override
  String get notificationDismiss => 'घोषणा हटाएँ';

  @override
  String get notificationAwarenessTitle => 'रोज़मर्रा की स्वास्थ्य जागरूकता';

  @override
  String get notificationAwarenessBody =>
      'विश्वसनीय स्वास्थ्य स्रोतों का उपयोग करें और व्यक्तिगत सवाल योग्य स्वास्थ्य पेशेवर से पूछें।';

  @override
  String get notificationScreeningTitle => 'निवारक स्क्रीनिंग की मूल बातें';

  @override
  String get notificationScreeningBody =>
      'स्क्रीनिंग की ज़रूरत हर व्यक्ति के लिए अलग होती है। अपने लिए उचित विकल्प योग्य चिकित्सक से पूछें।';

  @override
  String get notificationEducationDisclaimer => 'केवल शैक्षिक जानकारी';

  @override
  String get notificationEducationDisclaimerBody =>
      'यह सामान्य, स्थिर डेमो सामग्री है—निदान, चिकित्सीय सलाह या उपचार का विकल्प नहीं।';

  @override
  String get notificationExploreServices => 'डायग्नोस्टिक सेवाएँ देखें';

  @override
  String get accountOptionalReminders => 'वैकल्पिक रिमाइंडर';

  @override
  String get accountHomeCollectionReminders => 'घर से संग्रह के रिमाइंडर';
}
