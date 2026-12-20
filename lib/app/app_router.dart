import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/config/app_environment.dart';
import '../core/config/mobile_app_configuration.dart';
import '../features/activity/presentation/activity_page.dart';
import '../features/authentication/presentation/account_activation_page.dart';
import '../features/authentication/presentation/guest_otp_page.dart';
import '../features/authentication/presentation/patient_login_page.dart';
import '../features/bookings/presentation/booking_page.dart';
import '../features/bookings/presentation/booking_recovery_page.dart';
import '../features/diagnostics/presentation/explore_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/home_collection/presentation/home_collection_page.dart';
import '../features/home_collection/presentation/address_book_page.dart';
import '../features/home_collection/presentation/collection_history_page.dart';
import '../features/home_collection/presentation/collection_tracking_page.dart';
import '../features/home_collection/presentation/patient_selection_page.dart';
import '../features/onboarding/presentation/welcome_page.dart';
import '../features/payments/presentation/benefits_page.dart';
import '../features/payments/presentation/billing_center_page.dart';
import '../features/payments/presentation/checkout_page.dart';
import '../features/payments/presentation/family_billing_page.dart';
import '../features/payments/presentation/invoice_detail_page.dart';
import '../features/payments/presentation/mock_payment_order_page.dart';
import '../features/payments/presentation/offers_page.dart';
import '../features/payments/presentation/payment_method_page.dart';
import '../features/payments/presentation/payment_notifications_page.dart';
import '../features/payments/presentation/payment_processing_page.dart';
import '../features/payments/presentation/refund_tracking_page.dart';
import '../features/notifications/presentation/engagement_page.dart';
import '../features/notifications/presentation/notification_center_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/profile/presentation/profile_edit_page.dart';
import '../features/profile/presentation/family_management_page.dart';
import '../features/profile/presentation/health_profile_page.dart';
import '../features/profile/presentation/account_security_page.dart';
import '../features/profile/presentation/notification_preferences_page.dart';
import '../features/profile/presentation/privacy_center_page.dart';
import '../features/reports/presentation/records_page.dart';
import '../features/reports/presentation/family_records_page.dart';
import '../features/reports/presentation/health_insights_page.dart';
import '../features/reports/presentation/health_timeline_page.dart';
import '../features/reports/presentation/report_notifications_page.dart';
import '../features/support/presentation/support_page.dart';
import '../features/foundation/presentation/foundation_page.dart';
import '../features/advertising/domain/advertising_models.dart';
import '../features/advertising/presentation/campaign_detail_page.dart';
import '../features/advertising/presentation/story_viewer_page.dart';
import 'app_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (context, state) => const WelcomePage()),
    GoRoute(
      path: '/campaign/:campaignId',
      builder: (context, state) {
        final campaign = state.extra;
        if (campaign is! AdvertisingCampaign) {
          return const Scaffold(
            body: Center(child: Text('This campaign is unavailable.')),
          );
        }
        return CampaignDetailPage(campaign: campaign);
      },
    ),
    GoRoute(
      path: '/campaign-stories/:storyId',
      builder: (context, state) {
        final story = state.extra;
        if (story is! AdvertisingStory) {
          return const Scaffold(
            body: Center(child: Text('This promotional story is unavailable.')),
          );
        }
        return StoryViewerPage(story: story);
      },
    ),
    GoRoute(
      path: '/patient-login',
      builder: (context, state) => const PatientLoginPage(),
    ),
    GoRoute(
      path: '/guest-otp',
      builder: (context, state) => const GuestOtpPage(),
    ),
    GoRoute(path: '/guest', builder: (context, state) => const GuestOtpPage()),
    GoRoute(
      path: '/account-activation',
      builder: (context, state) => const AccountActivationPage(),
    ),
    GoRoute(
      path: '/booking-recovery',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.bookings,
        child: BookingRecoveryPage(),
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/explore',
              builder: (context, state) => ExplorePage(
                initialCategory: state.uri.queryParameters['category'],
                initialSearch: state.uri.queryParameters['search'],
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/activity',
              builder: (context, state) => const _FeatureGate(
                feature: MobileFeature.bookings,
                child: ActivityPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/records',
              builder: (context, state) => const _FeatureGate(
                feature: MobileFeature.reports,
                child: RecordsPage(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/branches',
      builder: (context, state) => const BranchSelectionPage(),
    ),
    GoRoute(
      path: '/test/:testId',
      builder: (context, state) =>
          TestDetailsPage(testId: state.pathParameters['testId'] ?? ''),
    ),
    GoRoute(
      path: '/booking-cart',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.bookings,
        child: BookingCartPage(),
      ),
    ),
    GoRoute(
      path: '/booking/:testId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.bookings,
        child: BookingPage(testId: state.pathParameters['testId'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/booking-review',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.bookings,
        child: BookingReviewPage(),
      ),
    ),
    GoRoute(
      path: '/booking-confirmation/:bookingId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.bookings,
        child: BookingConfirmationPage(
          bookingId: state.pathParameters['bookingId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/appointment/:bookingId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.bookings,
        child: AppointmentDetailsPage(
          bookingId: state.pathParameters['bookingId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/home-collection',
      builder: (context, state) => const HomeCollectionPage(),
    ),
    GoRoute(
      path: '/home-collection/addresses',
      builder: (context, state) => AddressBookPage(
        selectable: state.uri.queryParameters['select'] == 'true',
      ),
    ),
    GoRoute(
      path: '/home-collection/patient',
      builder: (context, state) => const CollectionPatientSelectionPage(),
    ),
    GoRoute(
      path: '/home-collection/history',
      builder: (context, state) => const CollectionHistoryPage(),
    ),
    GoRoute(
      path: '/home-collection/:appointmentId',
      builder: (context, state) => CollectionTrackingPage(
        appointmentId: state.pathParameters['appointmentId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/records/timeline',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.reports,
        child: HealthTimelinePage(),
      ),
    ),
    GoRoute(
      path: '/records/insights',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.reports,
        child: HealthInsightsPage(),
      ),
    ),
    GoRoute(
      path: '/records/family',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.reports,
        child: FamilyRecordsPage(),
      ),
    ),
    GoRoute(
      path: '/profile/edit',
      builder: (context, state) => const ProfileEditPage(),
    ),
    GoRoute(
      path: '/profile/family',
      builder: (context, state) => const FamilyManagementPage(),
    ),
    GoRoute(
      path: '/profile/health',
      builder: (context, state) => const HealthProfilePage(),
    ),
    GoRoute(
      path: '/profile/security',
      builder: (context, state) => const AccountSecurityPage(),
    ),
    GoRoute(
      path: '/profile/notifications',
      builder: (context, state) => const NotificationPreferencesPage(),
    ),
    GoRoute(
      path: '/profile/privacy',
      builder: (context, state) => const PrivacyCenterPage(),
    ),
    GoRoute(
      path: '/report/:reportId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.reports,
        child: ReportDetailsPage(
          reportId: state.pathParameters['reportId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.notifications,
        child: NotificationCenterPage(),
      ),
    ),
    GoRoute(
      path: '/notifications/:notificationId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.notifications,
        child: NotificationDetailPage(
          notificationId: state.pathParameters['notificationId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/engagement',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.notifications,
        child: EngagementPage(),
      ),
    ),
    GoRoute(
      path: '/records/notifications',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.reports,
        child: ReportNotificationsPage(),
      ),
    ),
    GoRoute(
      path: '/payments/checkout',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: CheckoutPage(),
      ),
    ),
    GoRoute(
      path: '/payments/methods',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: PaymentMethodPage(),
      ),
    ),
    GoRoute(
      path: '/payments/processing/:paymentId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.payments,
        child: PaymentProcessingPage(
          paymentId: state.pathParameters['paymentId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/payments/mock/:bookingId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.payments,
        child: MockPaymentOrderPage(
          bookingId: state.pathParameters['bookingId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/payments/result/:paymentId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.payments,
        child: PaymentResultPage(
          paymentId: state.pathParameters['paymentId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/billing',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: BillingCenterPage(),
      ),
    ),
    GoRoute(
      path: '/billing/invoice/:invoiceId',
      builder: (context, state) => _FeatureGate(
        feature: MobileFeature.payments,
        child: InvoiceDetailPage(
          invoiceId: state.pathParameters['invoiceId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/payments/refunds',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: RefundTrackingPage(),
      ),
    ),
    GoRoute(
      path: '/payments/benefits',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: BenefitsPage(),
      ),
    ),
    GoRoute(
      path: '/payments/offers',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: OffersPage(),
      ),
    ),
    GoRoute(
      path: '/payments/family',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: FamilyBillingPage(),
      ),
    ),
    GoRoute(
      path: '/payments/notifications',
      builder: (context, state) => const _FeatureGate(
        feature: MobileFeature.payments,
        child: PaymentNotificationsPage(),
      ),
    ),
    GoRoute(path: '/support', builder: (context, state) => const SupportPage()),
    GoRoute(path: '/', builder: (context, state) => const FoundationPage()),
  ],
);

enum MobileFeature { bookings, payments, reports, notifications }

class _FeatureGate extends ConsumerWidget {
  const _FeatureGate({required this.feature, required this.child});

  final MobileFeature feature;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (AppEnvironment.demoMode) return child;
    if (!AppEnvironment.liveApiEnabled) {
      return const _FeatureUnavailableScreen();
    }
    final configuration = ref.watch(mobileAppConfigurationProvider);
    return configuration.when(
      data: (value) {
        final enabled = switch (feature) {
          MobileFeature.bookings => value.bookingsEnabled,
          MobileFeature.payments => value.paymentsEnabled,
          MobileFeature.reports => value.reportsEnabled,
          MobileFeature.notifications => value.inAppNotificationsEnabled,
        };
        return enabled ? child : const _FeatureUnavailableScreen();
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, _) => const _FeatureUnavailableScreen(),
    );
  }
}

class _FeatureUnavailableScreen extends StatelessWidget {
  const _FeatureUnavailableScreen();

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'This feature is currently unavailable.',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
