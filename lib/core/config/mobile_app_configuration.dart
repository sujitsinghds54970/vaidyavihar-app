import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_client_provider.dart';
import '../network/api_failure.dart';
import '../network/json_contract.dart';
import 'app_environment.dart';

class MobileAppConfiguration {
  const MobileAppConfiguration({
    required this.enabled,
    required this.bookingsEnabled,
    required this.paymentsEnabled,
    required this.reportsEnabled,
    required this.maintenanceEnabled,
    required this.maintenanceMessage,
    required this.otpRequired,
    required this.otpProvider,
    required this.paymentProvider,
    required this.inAppNotificationsEnabled,
    required this.content,
  });

  final bool enabled;
  final bool bookingsEnabled;
  final bool paymentsEnabled;
  final bool reportsEnabled;
  final bool maintenanceEnabled;
  final String maintenanceMessage;
  final bool otpRequired;
  final String otpProvider;
  final String paymentProvider;
  final bool inAppNotificationsEnabled;
  final Map<String, Object?> content;

  factory MobileAppConfiguration.fromJson(Map<String, Object?> json) {
    final featureFlags = requireJsonObject(
      json['feature_flags'],
      'feature_flags',
    );
    final maintenance = requireJsonObject(
      json['maintenance_mode'],
      'maintenance_mode',
    );
    final notifications = requireJsonObject(
      json['notifications'],
      'notifications',
    );
    final contentValue = json['content'];
    if (contentValue is! Map) {
      throw const JsonContractException('content must be an object.');
    }
    return MobileAppConfiguration(
      enabled: requireJsonBool(json, 'enabled'),
      bookingsEnabled: requireJsonBool(featureFlags, 'bookings'),
      paymentsEnabled: requireJsonBool(featureFlags, 'payments'),
      reportsEnabled: requireJsonBool(featureFlags, 'reports'),
      maintenanceEnabled: requireJsonBool(maintenance, 'enabled'),
      maintenanceMessage: maintenance['message'] is String
          ? (maintenance['message']! as String).trim()
          : '',
      otpRequired: requireJsonBool(json, 'otp_required'),
      otpProvider: requireJsonString(json, 'otp_provider'),
      paymentProvider: requireJsonString(json, 'payment_provider'),
      inAppNotificationsEnabled: requireJsonBool(notifications, 'in_app'),
      content: Map<String, Object?>.from(contentValue),
    );
  }

  bool get appOperational => enabled && !maintenanceEnabled;

  List<Map<String, Object?>> get announcements => _contentList('announcements');

  List<Map<String, Object?>> get banners => _contentList('banners');

  List<Map<String, Object?>> get promotions => _contentList('promotions');

  List<Map<String, Object?>> _contentList(String key) {
    final value = content[key];
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => Map<String, Object?>.from(item))
        .toList(growable: false);
  }
}

final mobileAppConfigurationProvider = FutureProvider<MobileAppConfiguration>((
  ref,
) async {
  if (!AppEnvironment.liveApiEnabled) {
    throw StateError('Mobile app configuration is live-API only.');
  }
  final dio = ref.watch(apiClientProvider).dio;
  try {
    final response = await dio.get<Object?>('/api/v1/mobile/configuration');
    return MobileAppConfiguration.fromJson(
      requireJsonObject(response.data, 'mobile configuration'),
    );
  } on DioException catch (error) {
    final status = error.response?.statusCode;
    if (status == 404 || status == 410) {
      return const MobileAppConfiguration(
        enabled: true,
        bookingsEnabled: true,
        paymentsEnabled: true,
        reportsEnabled: true,
        maintenanceEnabled: false,
        maintenanceMessage: '',
        otpRequired: false,
        otpProvider: 'disabled',
        paymentProvider: 'disabled',
        inAppNotificationsEnabled: true,
        content: {},
      );
    }
    throw mapDioFailure(error);
  }
});
