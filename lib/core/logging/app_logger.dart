import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppLogEvent { appStarted, apiRequestFailed, mockBookingCreated }

final appLoggerProvider = Provider<AppLogger>((ref) => const DebugAppLogger());

abstract interface class AppLogger {
  void info(AppLogEvent event);
  void warning(AppLogEvent event);
  void error(AppLogEvent event, Object error);
}

class DebugAppLogger implements AppLogger {
  const DebugAppLogger();

  @override
  void info(AppLogEvent event) {
    if (kDebugMode) debugPrint('INFO ${event.name}');
  }

  @override
  void warning(AppLogEvent event) {
    if (kDebugMode) debugPrint('WARNING ${event.name}');
  }

  @override
  void error(AppLogEvent event, Object error) {
    if (kDebugMode) debugPrint('ERROR ${event.name} (${error.runtimeType})');
  }
}
