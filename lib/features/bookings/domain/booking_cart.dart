import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../diagnostics/domain/diagnostic_test.dart';

enum CollectionMode { atCentre, home }

class BookingCartState {
  const BookingCartState({
    this.items = const [],
    this.branchId,
    this.sourceBranchId,
    this.appointmentDate,
    this.timeLabel = '9:30 AM',
    this.collectionMode = CollectionMode.atCentre,
    this.address = '',
    this.pincode = '',
    this.idempotencyKey,
    this.attributionToken,
  });

  final List<DiagnosticTest> items;
  final String? branchId;
  final String? sourceBranchId;
  final DateTime? appointmentDate;
  final String timeLabel;
  final CollectionMode collectionMode;
  final String address;
  final String pincode;
  final String? idempotencyKey;
  final String? attributionToken;

  num get subtotalRupees =>
      items.fold(0, (total, item) => total + item.priceRupees);

  int get collectionFeeRupees => collectionMode == CollectionMode.home
      ? DemoBookingPricing.homeCollectionFeeRupees
      : 0;

  num get totalRupees => subtotalRupees + collectionFeeRupees;

  BookingCartState copyWith({
    List<DiagnosticTest>? items,
    String? branchId,
    String? sourceBranchId,
    bool clearBranchId = false,
    bool clearSourceBranchId = false,
    DateTime? appointmentDate,
    String? timeLabel,
    CollectionMode? collectionMode,
    String? address,
    String? pincode,
    String? idempotencyKey,
    bool clearIdempotencyKey = false,
    String? attributionToken,
    bool clearAttributionToken = false,
  }) {
    return BookingCartState(
      items: items ?? this.items,
      branchId: clearBranchId ? null : branchId ?? this.branchId,
      sourceBranchId: clearSourceBranchId
          ? null
          : sourceBranchId ?? this.sourceBranchId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      timeLabel: timeLabel ?? this.timeLabel,
      collectionMode: collectionMode ?? this.collectionMode,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
      idempotencyKey: clearIdempotencyKey
          ? null
          : idempotencyKey ?? this.idempotencyKey,
      attributionToken: clearAttributionToken
          ? null
          : attributionToken ?? this.attributionToken,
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
    final catalogBranchId = state.sourceBranchId ?? service.branchId;
    if (state.branchId != null &&
        service.branchId != null &&
        catalogBranchId != service.branchId) {
      return false;
    }
    state = state.copyWith(
      items: [...state.items, service],
      branchId: state.branchId ?? service.branchId,
      sourceBranchId: catalogBranchId,
      clearIdempotencyKey: true,
    );
    return true;
  }

  void removeService(String serviceId) {
    final remainingItems = state.items
        .where((item) => item.id != serviceId)
        .toList();
    state = state.copyWith(
      items: remainingItems,
      clearBranchId: remainingItems.isEmpty,
      clearSourceBranchId: remainingItems.isEmpty,
      clearIdempotencyKey: true,
    );
  }

  void selectBranch(String branchId) {
    state = state.copyWith(branchId: branchId, clearIdempotencyKey: true);
  }

  void selectDate(DateTime date) {
    state = state.copyWith(appointmentDate: date, clearIdempotencyKey: true);
  }

  void selectTime(String timeLabel) {
    state = state.copyWith(timeLabel: timeLabel, clearIdempotencyKey: true);
  }

  void selectCollectionMode(CollectionMode mode) {
    state = state.copyWith(collectionMode: mode, clearIdempotencyKey: true);
  }

  void updateAddress(String address) {
    state = state.copyWith(address: address, clearIdempotencyKey: true);
  }

  void updatePincode(String pincode) {
    state = state.copyWith(pincode: pincode, clearIdempotencyKey: true);
  }

  void setIdempotencyKey(String key) {
    state = state.copyWith(idempotencyKey: key);
  }

  void setAttributionToken(String token) {
    state = state.copyWith(attributionToken: token);
  }

  void clear() {
    state = const BookingCartState();
  }
}
