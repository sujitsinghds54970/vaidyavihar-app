import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../diagnostics/domain/diagnostic_test.dart';

enum CollectionMode { atCentre, home }

class BookingCartState {
  const BookingCartState({
    this.items = const [],
    this.branchId,
    this.appointmentDate,
    this.timeLabel = '9:30 AM',
    this.collectionMode = CollectionMode.atCentre,
    this.address = '',
    this.pincode = '',
  });

  final List<DiagnosticTest> items;
  final String? branchId;
  final DateTime? appointmentDate;
  final String timeLabel;
  final CollectionMode collectionMode;
  final String address;
  final String pincode;

  int get subtotalRupees =>
      items.fold(0, (total, item) => total + item.priceRupees);

  int get collectionFeeRupees => collectionMode == CollectionMode.home
      ? DemoBookingPricing.homeCollectionFeeRupees
      : 0;

  int get totalRupees => subtotalRupees + collectionFeeRupees;

  BookingCartState copyWith({
    List<DiagnosticTest>? items,
    String? branchId,
    DateTime? appointmentDate,
    String? timeLabel,
    CollectionMode? collectionMode,
    String? address,
    String? pincode,
  }) {
    return BookingCartState(
      items: items ?? this.items,
      branchId: branchId ?? this.branchId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      timeLabel: timeLabel ?? this.timeLabel,
      collectionMode: collectionMode ?? this.collectionMode,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
    );
  }
}

abstract final class DemoBookingPricing {
  static const homeCollectionFeeRupees = 100;
}

final bookingCartProvider =
    NotifierProvider<BookingCartController, BookingCartState>(
      BookingCartController.new,
    );

class BookingCartController extends Notifier<BookingCartState> {
  @override
  BookingCartState build() => const BookingCartState();

  bool addService(DiagnosticTest service) {
    if (state.items.any((item) => item.id == service.id)) return false;
    state = state.copyWith(items: [...state.items, service]);
    return true;
  }

  void removeService(String serviceId) {
    state = state.copyWith(
      items: state.items.where((item) => item.id != serviceId).toList(),
    );
  }

  void selectBranch(String branchId) {
    state = state.copyWith(branchId: branchId);
  }

  void selectDate(DateTime date) {
    state = state.copyWith(appointmentDate: date);
  }

  void selectTime(String timeLabel) {
    state = state.copyWith(timeLabel: timeLabel);
  }

  void selectCollectionMode(CollectionMode mode) {
    state = state.copyWith(collectionMode: mode);
  }

  void updateAddress(String address) {
    state = state.copyWith(address: address);
  }

  void updatePincode(String pincode) {
    state = state.copyWith(pincode: pincode);
  }

  void clear() {
    state = const BookingCartState();
  }
}
