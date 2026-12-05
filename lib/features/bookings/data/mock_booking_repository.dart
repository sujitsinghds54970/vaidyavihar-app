import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../diagnostics/domain/diagnostic_test.dart';
import '../domain/mock_booking.dart';

final mockBookingsProvider =
    NotifierProvider<MockBookingsController, List<MockBooking>>(
      MockBookingsController.new,
    );

class MockBookingsController extends Notifier<List<MockBooking>> {
  @override
  List<MockBooking> build() {
    return const [
      MockBooking(
        id: 'demo-booking-1',
        testId: 'thyroid',
        testName: 'Thyroid Profile',
        branchId: 'central',
        branchName: 'Central Diagnostic Centre',
        dateLabel: 'Thu, 10 Dec',
        timeLabel: '9:30 AM',
        modeLabel: 'At centre',
        priceRupees: 750,
        paymentComplete: true,
        isSample: true,
      ),
    ];
  }

  String addBooking({
    required String testId,
    required String testName,
    required String branchId,
    required String branchName,
    required String dateLabel,
    required String timeLabel,
    required String modeLabel,
    required int priceRupees,
    required bool isGuestBooking,
    required List<DiagnosticTest> services,
    required int collectionFeeRupees,
    required DateTime appointmentDate,
    String? address,
    String? pincode,
  }) {
    final bookingId = 'demo-booking-${state.length + 1}';
    state = [
      MockBooking(
        id: bookingId,
        testId: testId,
        testName: testName,
        branchId: branchId,
        branchName: branchName,
        dateLabel: dateLabel,
        timeLabel: timeLabel,
        modeLabel: modeLabel,
        priceRupees: priceRupees,
        paymentComplete: false,
        items: [
          for (final service in services)
            MockBookingItem(
              testId: service.id,
              testName: service.name,
              priceRupees: service.priceRupees,
            ),
        ],
        collectionFeeRupees: collectionFeeRupees,
        address: address,
        pincode: pincode,
        appointmentDate: appointmentDate,
        isGuestBooking: isGuestBooking,
      ),
      ...state,
    ];
    return bookingId;
  }

  void markPaymentComplete(String bookingId) {
    state = [
      for (final booking in state)
        if (booking.id == bookingId)
          booking.copyWith(paymentComplete: true)
        else
          booking,
    ];
  }
}
