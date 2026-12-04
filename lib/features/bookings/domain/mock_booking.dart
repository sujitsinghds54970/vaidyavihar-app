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
  final bool isSample;
  final bool isGuestBooking;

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
      isSample: isSample,
      isGuestBooking: isGuestBooking,
    );
  }
}
