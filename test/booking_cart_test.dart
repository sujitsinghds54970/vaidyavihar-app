import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaidyavihar_app/features/bookings/domain/booking_cart.dart';
import 'package:vaidyavihar_app/features/diagnostics/data/mock_diagnostics.dart';

void main() {
  test('cart prevents duplicate services and calculates itemized totals', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final services = container.read(diagnosticTestsProvider);
    final cart = container.read(bookingCartProvider.notifier);

    expect(cart.addService(services[0]), isTrue);
    expect(cart.addService(services[0]), isFalse);
    expect(cart.addService(services[1]), isTrue);
    expect(container.read(bookingCartProvider).subtotalRupees, 1200);

    cart.selectCollectionMode(CollectionMode.home);
    final homeCart = container.read(bookingCartProvider);
    expect(
      homeCart.collectionFeeRupees,
      DemoBookingPricing.homeCollectionFeeRupees,
    );
    expect(
      homeCart.totalRupees,
      1200 + DemoBookingPricing.homeCollectionFeeRupees,
    );

    cart.removeService(services[0].id);
    expect(container.read(bookingCartProvider).items, [services[1]]);
    expect(container.read(bookingCartProvider).subtotalRupees, 750);
  });

  test(
    'branch, appointment and collection selections survive cart updates',
    () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final cart = container.read(bookingCartProvider.notifier);
      final date = DateTime(2026, 12, 10);

      cart.selectBranch('north');
      cart.selectDate(date);
      cart.selectTime('11:00 AM');
      cart.updateAddress('Demo Street');
      cart.updatePincode('110001');
      cart.selectCollectionMode(CollectionMode.home);

      final state = container.read(bookingCartProvider);
      expect(state.branchId, 'north');
      expect(state.appointmentDate, date);
      expect(state.timeLabel, '11:00 AM');
      expect(state.address, 'Demo Street');
      expect(state.pincode, '110001');
      expect(state.collectionMode, CollectionMode.home);
    },
  );
}
