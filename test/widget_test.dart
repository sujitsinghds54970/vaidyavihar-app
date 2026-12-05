import 'package:flutter/semantics.dart' show SemanticsAction;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaidyavihar_app/app/app_router.dart';
import 'package:vaidyavihar_app/app/app.dart';
import 'package:vaidyavihar_app/core/localization/locale_provider.dart';
import 'package:vaidyavihar_app/features/bookings/presentation/booking_page.dart';
import 'package:vaidyavihar_app/features/home/presentation/home_page.dart';

void main() {
  testWidgets('guest can complete a synthetic diagnostic booking', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final semantics = tester.ensureSemantics();
    Finder activePageScrollable() => find
        .descendant(
          of: find.byType(ListView).last,
          matching: find.byType(Scrollable),
        )
        .first;
    Finder scrollableFor(Type pageType) => find.descendant(
      of: find.byType(pageType),
      matching: find.byType(Scrollable),
    );
    await tester.pumpWidget(const ProviderScope(child: VaidyaViharApp()));
    await tester.pumpAndSettle();

    expect(find.text('Healthcare, made easier.'), findsOneWidget);

    final container = ProviderScope.containerOf(
      tester.element(find.byType(VaidyaViharApp)),
    );
    container.read(localeProvider.notifier).setLanguage('hi');
    await tester.pumpAndSettle();
    expect(find.text('स्वास्थ्य सेवाएँ, अब और आसान।'), findsOneWidget);
    appRouter.go('/patient-login');
    await tester.pumpAndSettle();
    expect(find.text('मरीज़ साइन इन'), findsOneWidget);
    appRouter.go('/guest-otp');
    await tester.pumpAndSettle();
    expect(find.text('अतिथि के रूप में देखें'), findsOneWidget);
    appRouter.go('/welcome');
    await tester.pumpAndSettle();
    container.read(localeProvider.notifier).setLanguage('en');
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Continue as a guest'),
      240,
      scrollable: activePageScrollable(),
    );
    await tester.tap(find.text('Continue as a guest'));
    await tester.pumpAndSettle();
    expect(find.text('Explore as a guest'), findsOneWidget);
    expect(find.textContaining('No OTP is sent or verified.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Continue to guest demo'),
      240,
      scrollable: activePageScrollable(),
    );
    await tester.tap(find.text('Continue to guest demo'));
    await tester.pumpAndSettle();

    container.read(localeProvider.notifier).setLanguage('hi');
    await tester.pumpAndSettle();
    expect(find.text('खोजें'), findsOneWidget);
    container.read(localeProvider.notifier).setLanguage('en');
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'no matching service');
    await tester.scrollUntilVisible(
      find.text('No sample services match this search.'),
      240,
      scrollable: activePageScrollable(),
    );
    expect(find.text('No sample services match this search.'), findsOneWidget);
    await tester.scrollUntilVisible(
      searchField,
      -240,
      scrollable: activePageScrollable(),
    );
    await tester.enterText(searchField, '');

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('No sample bookings yet'), findsOneWidget);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Complete Blood Count'),
      240,
      scrollable: activePageScrollable(),
    );
    await tester.tap(find.text('Complete Blood Count'));
    await tester.pumpAndSettle();
    expect(find.text('Service details'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Choose date and time'),
      240,
      scrollable: activePageScrollable(),
    );
    await tester.tap(find.text('Choose date and time'));
    await tester.pumpAndSettle();

    final bookingBranchDropdown = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(bookingBranchDropdown);
    await tester.pumpAndSettle();
    await tester.tap(bookingBranchDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('North Collection Centre').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Home collection'),
      240,
      scrollable: activePageScrollable(),
    );
    await tester.tap(find.text('Home collection'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('booking-address')), findsOneWidget);
    expect(find.byKey(const ValueKey('booking-pincode')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('booking-address')),
      240,
      scrollable: scrollableFor(BookingPage).first,
    );
    await tester.enterText(
      find.byKey(const ValueKey('booking-address')),
      'Demo Street',
    );
    await tester.enterText(
      find.byKey(const ValueKey('booking-pincode')),
      '110001',
    );
    await tester.ensureVisible(find.text('11:00 AM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('11:00 AM'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Continue to review'),
      240,
      scrollable: scrollableFor(BookingPage).first,
    );
    await tester.tap(find.text('Continue to review'));
    await tester.pumpAndSettle();

    expect(find.text('Review your demo booking'), findsOneWidget);
    expect(find.text('Demo Street, 110001'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Prepare demo booking'),
      240,
      scrollable: scrollableFor(BookingReviewPage).first,
    );
    await tester.tap(find.text('Prepare demo booking'));
    await tester.pumpAndSettle();
    expect(find.text('Demo booking prepared'), findsNWidgets(2));
    expect(
      find.text('This is not a real appointment. No booking was created.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();

    expect(find.text('Complete Blood Count'), findsOneWidget);
    expect(find.textContaining('Demo only'), findsOneWidget);
    final notificationButton = find.byTooltip('Notifications');
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(notificationButton, findsOneWidget);
    final notificationSemantics = tester
        .getSemantics(notificationButton)
        .getSemanticsData();
    expect(notificationSemantics.label, 'Notifications');
    expect(notificationSemantics.hasAction(SemanticsAction.tap), isTrue);

    await tester.tap(find.text('Reports').last);
    await tester.pumpAndSettle();

    expect(find.text('Sign in to view report history'), findsOneWidget);
    expect(find.text('Complete Blood Count'), findsNothing);

    appRouter.go('/report/sample-report-1');
    await tester.pumpAndSettle();
    expect(
      find.text('Report history is not available in guest or signed-out mode.'),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets(
    'home categories distinguish demo services from unavailable care',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(const ProviderScope(child: VaidyaViharApp()));
      appRouter.go('/home');
      await tester.pumpAndSettle();
      final homeScroll = find
          .descendant(
            of: find.byType(HomePage),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(
        find.text('Featured 1 of 2'),
        200,
        scrollable: homeScroll,
      );
      expect(find.text('Featured 1 of 2'), findsOneWidget);
      await tester.ensureVisible(find.byTooltip('Next featured banner'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Next featured banner'));
      await tester.pumpAndSettle();
      expect(find.text('Featured 2 of 2'), findsOneWidget);

      final mri = find.byKey(const ValueKey('service-MRI'));
      for (var i = 0; i < 10 && mri.hitTestable().evaluate().isEmpty; i++) {
        await tester.drag(homeScroll, const Offset(0, -250));
        await tester.pumpAndSettle();
      }
      await tester.ensureVisible(mri);
      await tester.pumpAndSettle();
      await tester.tap(mri);
      await tester.pump();
      expect(find.text('MRI is not available in this demo.'), findsOneWidget);
      final packages = find.byKey(const ValueKey('service-Health packages'));
      await tester.ensureVisible(packages);
      await tester.pumpAndSettle();
      await tester.tap(packages);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Everyday Wellness Panel'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Everyday Wellness Panel'), findsOneWidget);
      expect(find.text('Complete Blood Count'), findsNothing);
      final catalogueScroll = find
          .ancestor(
            of: find.text('Everyday Wellness Panel'),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.drag(catalogueScroll, const Offset(0, -250));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Everyday Wellness Panel'));
      await tester.pumpAndSettle();
      expect(find.text('Service details'), findsOneWidget);
      expect(find.text('Choose date and time'), findsOneWidget);
      await tester.tap(find.text('Choose date and time'));
      await tester.pumpAndSettle();
      expect(find.text('Choose a sample branch'), findsOneWidget);

      appRouter.go('/explore?category=Packages');
      await tester.pumpAndSettle();
      final testsChip = find.widgetWithText(ChoiceChip, 'Tests');
      await tester.ensureVisible(testsChip);
      await tester.pumpAndSettle();
      await tester.tap(testsChip);
      await tester.pumpAndSettle();
      appRouter.go('/home');
      await tester.pumpAndSettle();
      final packageTile = find.byKey(const ValueKey('service-Health packages'));
      for (
        var i = 0;
        i < 10 && packageTile.hitTestable().evaluate().isEmpty;
        i++
      ) {
        await tester.drag(homeScroll, const Offset(0, -250));
        await tester.pumpAndSettle();
      }
      await tester.ensureVisible(packageTile);
      await tester.pumpAndSettle();
      await tester.tap(packageTile);
      await tester.pumpAndSettle();
      final packagesChip = find.widgetWithText(ChoiceChip, 'Packages');
      await tester.ensureVisible(packagesChip);
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(packagesChip).selected, isTrue);
    },
  );
}
