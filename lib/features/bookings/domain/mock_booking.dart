class MockBookingItem {
  const MockBookingItem({
    required this.testId,
    required this.testName,
    required this.priceRupees,
  });

  final String testId;
  final String testName;
  final int priceRupees;
}

class MockBooking {
  const MockBooking({
    required this.id,
    required this.testId,
    required this.testName,
    required this.branchId,
    required this.branchName,
    required this.dateLabel,
    required this.timeLabel,
    required this.modeLabel,
    required this.priceRupees,
    required this.paymentComplete,
    this.items = const [],
    this.collectionFeeRupees = 0,
    this.address,
    this.pincode,
    this.appointmentDate,
    this.isSample = false,
    this.isGuestBooking = false,
  });

  final String id;
  final String testId;
  final String testName;
  final String branchId;
  final String branchName;
  final String dateLabel;
  final String timeLabel;
  final String modeLabel;
  final int priceRupees;
  final bool paymentComplete;
  final List<MockBookingItem> items;
  final int collectionFeeRupees;
  final String? address;
  final String? pincode;
  final DateTime? appointmentDate;
  final bool isSample;
  final bool isGuestBooking;

  int get totalRupees =>
      (items.isEmpty
          ? priceRupees
          : items.fold(0, (total, item) => total + item.priceRupees)) +
      collectionFeeRupees;

  MockBooking copyWith({bool? paymentComplete}) {
    return MockBooking(
      id: id,
      testId: testId,
      testName: testName,
      branchId: branchId,
      branchName: branchName,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      modeLabel: modeLabel,
      priceRupees: priceRupees,
      paymentComplete: paymentComplete ?? this.paymentComplete,
      items: items,
      collectionFeeRupees: collectionFeeRupees,
      address: address,
      pincode: pincode,
      appointmentDate: appointmentDate,
      isSample: isSample,
      isGuestBooking: isGuestBooking,
    );
  }
}
