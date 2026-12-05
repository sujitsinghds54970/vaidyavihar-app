import 'package:go_router/go_router.dart';

import '../features/activity/presentation/activity_page.dart';
import '../features/authentication/presentation/guest_otp_page.dart';
import '../features/authentication/presentation/patient_login_page.dart';
import '../features/bookings/presentation/booking_page.dart';
import '../features/diagnostics/presentation/explore_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/home_collection/presentation/home_collection_page.dart';
import '../features/onboarding/presentation/welcome_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/reports/presentation/records_page.dart';
import '../features/support/presentation/support_page.dart';
import '../features/foundation/presentation/foundation_page.dart';
import 'app_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (context, state) => const WelcomePage()),
    GoRoute(
      path: '/patient-login',
      builder: (context, state) => const PatientLoginPage(),
    ),
    GoRoute(
      path: '/guest-otp',
      builder: (context, state) => const GuestOtpPage(),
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
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/activity',
              builder: (context, state) => const ActivityPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/records',
              builder: (context, state) => const RecordsPage(),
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
      builder: (context, state) => const BookingCartPage(),
    ),
    GoRoute(
      path: '/booking/:testId',
      builder: (context, state) =>
          BookingPage(testId: state.pathParameters['testId'] ?? ''),
    ),
    GoRoute(
      path: '/booking-review',
      builder: (context, state) => const BookingReviewPage(),
    ),
    GoRoute(
      path: '/booking-confirmation/:bookingId',
      builder: (context, state) => BookingConfirmationPage(
        bookingId: state.pathParameters['bookingId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/appointment/:bookingId',
      builder: (context, state) => AppointmentDetailsPage(
        bookingId: state.pathParameters['bookingId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/home-collection',
      builder: (context, state) => const HomeCollectionPage(),
    ),
    GoRoute(
      path: '/report/:reportId',
      builder: (context, state) =>
          ReportDetailsPage(reportId: state.pathParameters['reportId'] ?? ''),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsPage(),
    ),
    GoRoute(path: '/support', builder: (context, state) => const SupportPage()),
    GoRoute(path: '/', builder: (context, state) => const FoundationPage()),
  ],
);
