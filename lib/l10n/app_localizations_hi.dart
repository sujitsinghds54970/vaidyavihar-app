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
  String get total => 'कुल · नमूना';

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
}
