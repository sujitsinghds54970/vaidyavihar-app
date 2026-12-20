import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/network/json_contract.dart';
import '../../../core/security/secure_token_store.dart';
import '../../authentication/data/authentication_providers.dart';
import '../../authentication/data/authentication_session.dart';
import '../../diagnostics/domain/diagnostic_test.dart';
import '../domain/booking_cart.dart';
import '../domain/mock_booking.dart';
import 'mock_booking_repository.dart';

abstract interface class BookingRepository {
  Future<List<MockBooking>> getBookings();

  Future<MockBooking> getBooking(String bookingId);

  Future<void> cancelBooking(String bookingId);

  Future<MockBooking> rescheduleBooking({
    required String bookingId,
    required DateTime preferredDate,
    required String preferredTime,
  });

  Future<BookingSlotOptions> getSlots({
    required String branchId,
    required List<String> testIds,
    required DateTime date,
    required String collectionMode,
  });

  Future<MockBooking> createBooking({
    required List<DiagnosticTest> services,
    required String branchId,
    required DateTime preferredDate,
    required String? preferredTime,
    required CollectionMode collectionMode,
    required String address,
    required String pincode,
    required String idempotencyKey,
    String? attributionToken,
  });
}

class BookingSlot {
  const BookingSlot({
    required this.startsAt,
    required this.endsAt,
    required this.confirmationStatus,
    this.remainingCapacity,
    this.isAvailable = true,
  });

  final String startsAt;
  final String endsAt;
  final String confirmationStatus;
  final int? remainingCapacity;
  final bool isAvailable;

  String get label {
    try {
      return DateFormat('h:mm a')
          .format(DateFormat('HH:mm').parseStrict(startsAt));
    } on FormatException {
      return DateFormat('h:mm a')
          .format(DateFormat('h:mm a').parseStrict(startsAt));
    }
  }

  factory BookingSlot.fromJson(Map<String, Object?> json) {
    if (json.containsKey('time')) {
      final time = requireJsonString(json, 'time');
      final remaining = requireJsonInt(json, 'available');
      final isAvailable = requireJsonBool(json, 'is_available');
      if (remaining < 0 || isAvailable != (remaining > 0)) {
        throw const JsonContractException(
          'Availability count and is_available must agree.',
        );
      }
      return BookingSlot(
        startsAt: time,
        endsAt: time,
        confirmationStatus: 'pending_confirmation',
        remainingCapacity: remaining,
        isAvailable: isAvailable,
      );
    }
    final remaining = json['remainingCapacity'];
    if (remaining != null && remaining is! int) {
      throw const JsonContractException(
        'remainingCapacity must be an integer or null.',
      );
    }
    return BookingSlot(
      startsAt: requireJsonString(json, 'startsAt'),
      endsAt: requireJsonString(json, 'endsAt'),
      confirmationStatus: requireJsonString(json, 'confirmationStatus'),
      remainingCapacity: remaining is int ? remaining : null,
      isAvailable: remaining is int ? remaining > 0 : true,
    );
  }
}

class BookingSlotOptions {
  const BookingSlotOptions({
    required this.configured,
    required this.requestOnly,
    required this.slots,
    this.capacityIsEnforcedAtBooking = false,
  });

  final bool configured;
  final bool requestOnly;
  final List<BookingSlot> slots;
  final bool capacityIsEnforcedAtBooking;

  factory BookingSlotOptions.fromJson(Map<String, Object?> json) {
    final rawSlots = json['slots'];
    if (rawSlots is! List) {
      throw const JsonContractException('slots must be an array.');
    }
    return BookingSlotOptions(
      configured: requireJsonBool(json, 'configured'),
      requestOnly: json['requestOnly'] is bool
          ? json['requestOnly']! as bool
          : true,
      capacityIsEnforcedAtBooking:
          json['capacity_is_enforced_at_booking'] is bool
          ? json['capacity_is_enforced_at_booking']! as bool
          : false,
      slots: rawSlots
          .map(
            (slot) => BookingSlot.fromJson(requireJsonObject(slot, 'slots[]')),
          )
          .where((slot) => slot.isAvailable)
          .toList(growable: false),
    );
  }
}

class ApiBookingRepository implements BookingRepository {
  ApiBookingRepository(this._dio, this._tokenStore, this._session);

  final Dio _dio;
  final SecureTokenStore _tokenStore;
  final AuthenticationSession _session;

  @override
  Future<List<MockBooking>> getBookings() async {
    try {
      final response = await _authorizedRequest(
        (token) => _dio.get<Object?>(
          '/api/v1/mobile/bookings',
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
      final envelope = response.data is Map
          ? requireJsonObject(response.data, 'bookings')
          : null;
      final rawItems = envelope?['items'] ?? response.data;
      if (rawItems is! List) {
        throw const JsonContractException('bookings must be an array.');
      }
      return rawItems
          .map((item) => _parseBooking(requireJsonObject(item, 'booking')))
          .toList(growable: false);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<MockBooking> getBooking(String bookingId) async {
    final parsedId = int.tryParse(bookingId);
    if (parsedId == null) {
      throw const JsonContractException(
        'Live booking lookup requires a numeric ERP booking identifier.',
      );
    }
    try {
      final response = await _authorizedRequest(
        (token) => _dio.get<Object?>(
          '/api/v1/mobile/bookings/$parsedId',
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
      final envelope = response.data is Map
          ? requireJsonObject(response.data, 'booking')
          : null;
      return _parseBooking(
        requireJsonObject(envelope?['booking'] ?? response.data, 'booking'),
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    final parsedId = int.tryParse(bookingId);
    if (parsedId == null) {
      throw const JsonContractException(
        'Live booking cancellation requires a numeric ERP booking identifier.',
      );
    }
    try {
      final response = await _authorizedRequest(
        (token) => _dio.post<Object?>(
          '/api/v1/mobile/bookings/$parsedId/cancel',
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
      final envelope = response.data is Map
          ? requireJsonObject(response.data, 'booking cancellation')
          : null;
      final rawBooking = envelope?['booking'] ?? response.data;
      final booking = requireJsonObject(rawBooking, 'booking cancellation');
      if (requireJsonString(booking, 'status') != 'cancelled') {
        throw const JsonContractException(
          'Booking cancellation was not confirmed by the ERP.',
        );
      }
    } on DioException catch (error) {
      if (error.response?.statusCode == 409) {
        final currentBookings = await getBookings();
        if (currentBookings.any(
          (booking) => booking.id == bookingId && booking.status == 'cancelled',
        )) {
          return;
        }
      }
      throw mapDioFailure(error);
    }
  }

  @override
  Future<MockBooking> rescheduleBooking({
    required String bookingId,
    required DateTime preferredDate,
    required String preferredTime,
  }) async {
    final parsedId = int.tryParse(bookingId);
    if (parsedId == null) {
      throw const JsonContractException(
        'Live booking rescheduling requires a numeric ERP booking identifier.',
      );
    }
    try {
      final response = await _authorizedRequest(
        (token) => _dio.post<Object?>(
          '/api/v1/mobile/bookings/$parsedId/reschedule',
          data: {
            'preferred_date': DateFormat('yyyy-MM-dd').format(preferredDate),
            'preferred_time': preferredTime,
          },
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
      final envelope = response.data is Map
          ? requireJsonObject(response.data, 'booking reschedule')
          : null;
      return _parseBooking(
        requireJsonObject(
          envelope?['booking'] ?? response.data,
          'booking reschedule',
        ),
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<BookingSlotOptions> getSlots({
    required String branchId,
    required List<String> testIds,
    required DateTime date,
    required String collectionMode,
  }) async {
    final parsedBranchId = int.tryParse(branchId);
    if (parsedBranchId == null) {
      throw const JsonContractException(
        'Availability requires a numeric branch identifier.',
      );
    }
    try {
      final response = await _dio.get<Object?>(
        '/api/v1/mobile/branches/$parsedBranchId/availability',
        queryParameters: {'slot_date': DateFormat('yyyy-MM-dd').format(date)},
      );
      final json = requireJsonObject(response.data, 'branch availability');
      return BookingSlotOptions.fromJson({
        ...json,
        'configured': true,
        'requestOnly': true,
      });
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<MockBooking> createBooking({
    required List<DiagnosticTest> services,
    required String branchId,
    required DateTime preferredDate,
    required String? preferredTime,
    required CollectionMode collectionMode,
    required String address,
    required String pincode,
    required String idempotencyKey,
    String? attributionToken,
  }) async {
    final parsedBranchId = int.tryParse(branchId);
    final testIds = services
        .map((service) => int.tryParse(service.id))
        .toList();
    if (parsedBranchId == null || testIds.any((id) => id == null)) {
      throw const JsonContractException(
        'Live booking requires numeric ERP branch and test identifiers.',
      );
    }
    try {
      final response = await _authorizedRequest(
        (token) => _dio.post<Object?>(
          '/api/v1/mobile/bookings',
          data: {
            'branch_id': parsedBranchId,
            'test_ids': testIds.whereType<int>().toList(growable: false),
            'preferred_date': DateFormat('yyyy-MM-dd').format(preferredDate),
            if (preferredTime != null && preferredTime.isNotEmpty)
              'preferred_time': preferredTime,
            if (collectionMode == CollectionMode.home)
              'patient_notes': 'Home collection requested: $address, $pincode',
            if (attributionToken != null && attributionToken.isNotEmpty)
              'attribution_token': attributionToken,
          },
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
              'Idempotency-Key': idempotencyKey,
            },
          ),
        ),
      );
      final envelope = response.data is Map
          ? requireJsonObject(response.data, 'booking response')
          : null;
      final rawBooking = envelope?['booking'] ?? response.data;
      final booking = requireJsonObject(rawBooking, 'booking response');
      final testIdsInResponse = booking['test_ids'];
      final mappedTests = testIdsInResponse is List
          ? testIdsInResponse.whereType<int>().toSet()
          : testIds.whereType<int>().toSet();
      final items = services
          .where((service) => mappedTests.contains(int.tryParse(service.id)))
          .toList(growable: false);
      return _parseBooking(
        booking,
        fallbackServices: items.isEmpty ? services : items,
      );
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  Future<Response<Object?>> _authorizedRequest(
    Future<Response<Object?>> Function(String accessToken) send,
  ) async {
    final storedToken = await _tokenStore.readAccessToken();
    final accessToken = storedToken == null || storedToken.isEmpty
        ? (await _session.refresh()).accessToken
        : storedToken;
    try {
      return await send(accessToken);
    } on DioException catch (error) {
      if (error.response?.statusCode != 401) rethrow;
      final refreshedTokens = await _session.refresh();
      return send(refreshedTokens.accessToken);
    }
  }

  MockBooking _parseBooking(
    Map<String, Object?> json, {
    List<DiagnosticTest>? fallbackServices,
  }) {
    final rawTests = json['tests'];
    final rawTestIds = json['test_ids'];
    final tests = <MockBookingItem>[];
    if (rawTests is List && rawTests.isNotEmpty) {
      tests.addAll(
        rawTests
            .map((test) => requireJsonObject(test, 'booking.tests[]'))
            .map(
              (test) => MockBookingItem(
                testId: _requiredIdentifier(test['id'], 'booking.tests[].id'),
                testName: requireJsonString(test, 'test_name'),
                priceRupees: requireJsonAmount(test, 'fee'),
              ),
            ),
      );
    } else if (rawTestIds is List) {
      final byId = {
        for (final service in fallbackServices ?? const <DiagnosticTest>[])
          service.id: service,
      };
      for (final rawId in rawTestIds) {
        final id = rawId is int ? rawId.toString() : rawId?.toString();
        if (id == null) continue;
        final service = byId[id];
        tests.add(
          MockBookingItem(
            testId: id,
            testName: service?.name ?? 'Diagnostic test',
            priceRupees: service?.priceRupees ?? 0,
          ),
        );
      }
    } else if (fallbackServices != null && fallbackServices.isNotEmpty) {
      tests.addAll(
        fallbackServices.map(
          (service) => MockBookingItem(
            testId: service.id,
            testName: service.name,
            priceRupees: service.priceRupees,
          ),
        ),
      );
    }
    if (tests.isEmpty) {
      throw const JsonContractException('booking.tests must not be empty.');
    }

    final bookingDate = _optionalDate(json['preferred_date']);
    final date = bookingDate ?? _optionalDate(json['booking_date']);
    final notes = json['patient_notes'] is String
        ? json['patient_notes']! as String
        : '';
    final homeCollectionLine = notes
        .split('\n')
        .where((line) => line.startsWith('Home collection requested: '))
        .firstOrNull;
    final addressDetails = homeCollectionLine?.substring(
      'Home collection requested: '.length,
    );
    final addressSeparator = addressDetails?.lastIndexOf(', ') ?? -1;

    return MockBooking(
      id: _requiredIdentifier(json['id'], 'booking.id'),
      testId: tests.first.testId,
      testName: tests.first.testName,
      branchId: _requiredIdentifier(json['branch_id'], 'booking.branch_id'),
      branchName: _stringOrEmpty(json, 'branch_name'),
      dateLabel: date == null
          ? 'To be confirmed'
          : DateFormat('EEE, d MMM').format(date),
      timeLabel: _stringOrEmpty(json, 'preferred_time').isEmpty
          ? 'To be confirmed'
          : _stringOrEmpty(json, 'preferred_time'),
      modeLabel: homeCollectionLine == null ? 'At centre' : 'Home collection',
      priceRupees: tests.first.priceRupees,
      authoritativeTotalRupees: requireJsonAmount(json, 'total_amount'),
      paymentComplete: false,
      status: requireJsonString(json, 'status'),
      confirmationStatus: _stringOrNull(json, 'confirmation_status'),
      processingStatus:
          _stringOrNull(json, 'processing_status') ?? 'not_started',
      items: tests,
      address: addressSeparator < 0
          ? addressDetails
          : addressDetails!.substring(0, addressSeparator),
      pincode: addressSeparator < 0
          ? null
          : addressDetails!.substring(addressSeparator + 2),
      appointmentDate: date,
      isSample: false,
    );
  }

  DateTime? _optionalDate(Object? value) {
    if (value == null) return null;
    if (value is! String) {
      throw const JsonContractException('Booking date must be a string.');
    }
    final parsed = DateTime.tryParse(value);
    if (parsed == null) {
      throw const JsonContractException('Booking date must be ISO-8601.');
    }
    return parsed;
  }

  String _requiredIdentifier(Object? value, String field) {
    if (value is String && value.trim().isNotEmpty) return value;
    if (value is int && value >= 0) return value.toString();
    throw JsonContractException('$field must be a non-empty identifier.');
  }

  String _stringOrEmpty(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value == null) return '';
    if (value is! String) {
      throw JsonContractException('$key must be a string.');
    }
    return value;
  }

  String? _stringOrNull(Map<String, Object?> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is! String || value.trim().isEmpty) {
      throw JsonContractException('$key must be a non-empty string or null.');
    }
    return value;
  }
}

String? formatBookingTimeForApi(String? value) {
  if (value == null || value.isEmpty) return null;
  try {
    final parsed = DateFormat('h:mm a').parseStrict(value);
    return DateFormat('HH:mm').format(parsed);
  } on FormatException {
    return null;
  }
}

String bookingRequestFingerprint({
  required List<DiagnosticTest> services,
  required String branchId,
  required DateTime preferredDate,
  required String? preferredTime,
  required CollectionMode collectionMode,
  required String address,
  required String pincode,
}) {
  final payload = jsonEncode({
    'branchId': branchId,
    'testIds': services.map((service) => service.id).toList(),
    'preferredDate': DateFormat('yyyy-MM-dd').format(preferredDate),
    'preferredTime': formatBookingTimeForApi(preferredTime),
    'collectionMode': collectionMode == CollectionMode.home ? 'home' : 'centre',
    'address': collectionMode == CollectionMode.home ? address.trim() : '',
    'pincode': collectionMode == CollectionMode.home ? pincode.trim() : '',
  });
  return sha256.convert(utf8.encode(payload)).toString();
}

String createBookingIdempotencyKey() {
  final bytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = bytes
      .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
      .join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
      '${hex.substring(20)}';
}

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  if (!AppEnvironment.liveApiEnabled) {
    throw StateError('The live booking repository is not enabled.');
  }
  return ApiBookingRepository(
    ref.watch(apiClientProvider).dio,
    ref.watch(secureTokenStoreProvider),
    ref.watch(authenticationSessionProvider),
  );
});

final bookingSlotsProvider = FutureProvider.family<BookingSlotOptions, String>((
  ref,
  query,
) async {
  final parts = query.split('|');
  if (parts.length != 4) {
    throw const JsonContractException('Invalid booking slot query.');
  }
  final date = DateTime.tryParse(parts[2]);
  if (date == null) {
    throw const JsonContractException('Invalid booking slot date.');
  }
  return ref
      .watch(bookingRepositoryProvider)
      .getSlots(
        branchId: parts[0],
        testIds: parts[1].split(','),
        date: date,
        collectionMode: parts[3],
      );
});

final liveBookingsProvider = FutureProvider<List<MockBooking>>((ref) async {
  if (AppEnvironment.demoMode) {
    return ref.watch(mockBookingsProvider);
  }
  if (!AppEnvironment.liveApiEnabled) {
    throw StateError('Live booking access is not enabled.');
  }
  return ref.watch(bookingRepositoryProvider).getBookings();
});

final liveBookingProvider = FutureProvider.family<MockBooking?, String>((
  ref,
  bookingId,
) async {
  if (AppEnvironment.demoMode) {
    return ref
        .watch(mockBookingsProvider)
        .where((booking) => booking.id == bookingId)
        .firstOrNull;
  }
  if (!AppEnvironment.liveApiEnabled) {
    throw StateError('Live booking access is not enabled.');
  }
  return ref.watch(bookingRepositoryProvider).getBooking(bookingId);
});
