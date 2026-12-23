import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/network/json_contract.dart';
import '../../../core/network/api_client_provider.dart';
import '../../authentication/data/authentication_providers.dart';
import '../../authentication/data/patient_portal_session.dart';
import '../domain/report.dart';
import 'demo_report_repository.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  if (AppEnvironment.demoMode) return DemoReportRepository();
  if (!AppEnvironment.reportsApiEnabled) {
    throw StateError(
      'Live reports are disabled until REPORTS_API_CONTRACT=approved_v1 is '
      'configured for verified patient-scoped report and secure-content endpoints.',
    );
  }
  return ApiReportRepository(
    ref.watch(apiClientProvider).dio,
    ref.watch(patientPortalSessionProvider),
  );
});

final reportsProvider = FutureProvider<List<ReportRecord>>(
  (ref) => ref.watch(reportRepositoryProvider).getReports(),
);

final reportDetailsProvider = FutureProvider.family<ReportRecord?, String>(
  (ref, reportId) => ref.watch(reportRepositoryProvider).getReport(reportId),
);

final reportTimelineProvider = FutureProvider<List<HealthTimelineEvent>>(
  (ref) => ref.watch(reportRepositoryProvider).getTimeline(),
);

final healthTrendsProvider = FutureProvider<List<HealthTrend>>(
  (ref) => ref.watch(reportRepositoryProvider).getTrends(),
);

class ApiReportRepository implements ReportRepository {
  ApiReportRepository(this._dio, this._session);

  final Dio _dio;
  final PatientPortalSession _session;

  @override
  Future<List<ReportRecord>> getReports() async {
    try {
      final reports = <ReportRecord>[];
      for (var page = 1; page <= 200; page++) {
        final response = await _authorized(
          (token) => _dio.get<Object?>(
            '/api/patient/reports',
            queryParameters: {'page': page, 'page_size': 50},
            options: Options(
              headers: {'Authorization': 'Bearer $token'},
              followRedirects: false,
            ),
          ),
        );
        final data = response.data;
        final envelope = data is Map
            ? requireJsonObject(data, 'reports')
            : null;
        final items = envelope?['items'] ?? envelope?['reports'] ?? data;
        if (items is! List) {
          throw const JsonContractException('reports.items must be an array.');
        }
        reports.addAll(
          items.map(
            (item) =>
                parseReportRecord(requireJsonObject(item, 'reports.items[]')),
          ),
        );
        final total = envelope?['total'];
        if (total == null) return reports;
        if (total is! int ||
            total < 0 ||
            (items.isEmpty && reports.length < total)) {
          throw const JsonContractException('reports pagination is invalid.');
        }
        if (reports.length >= total) return reports;
      }
      throw const JsonContractException('reports pagination limit exceeded.');
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  @override
  Future<ReportRecord?> getReport(String reportId) async =>
      (await getReports()).where((report) => report.id == reportId).firstOrNull;

  @override
  Future<List<HealthTimelineEvent>> getTimeline() => Future.error(
    StateError(
      'Live report timeline is unavailable until its patient-scoped endpoint is approved.',
    ),
  );

  @override
  Future<List<HealthTrend>> getTrends() => Future.error(
    StateError(
      'Live report trends are unavailable until their patient-scoped endpoint is approved.',
    ),
  );

  @override
  Future<Uint8List> getAuthorizedPdf(String reportId) async {
    final id = _requireReportId(reportId);
    final report = await getReport(reportId);
    if (report == null || !report.isReleased || !report.isVerified) {
      throw StateError('The report is not released for access.');
    }
    try {
      final response = await _authorized(
        (token) => _dio.get<List<int>>(
          '/api/patient/reports/$id/download',
          options: Options(
            headers: {'Authorization': 'Bearer $token'},
            responseType: ResponseType.bytes,
            followRedirects: false,
          ),
        ),
      );
      final bytes = response.data;
      if (bytes == null || bytes.isEmpty) {
        throw const FormatException('The authorized report content is empty.');
      }
      final content = Uint8List.fromList(bytes);
      if (content.length < 5 ||
          String.fromCharCodes(content.take(5)) != '%PDF-') {
        throw const FormatException(
          'The authorized report response is not a PDF document.',
        );
      }
      return content;
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  Future<Response<T>> _authorized<T>(
    Future<Response<T>> Function(String token) send,
  ) async {
    final token = await _session.accessToken();
    try {
      return await send(token);
    } on DioException catch (error) {
      if (error.response?.statusCode != 401) rethrow;
      await _session.clear();
      rethrow;
    }
  }

  String _requireReportId(String reportId) {
    final id = int.tryParse(reportId);
    if (id == null || id <= 0) {
      throw const FormatException('The report identifier is invalid.');
    }
    return id.toString();
  }
}

ReportRecord parseReportRecord(Map<String, Object?> json) {
  final releaseState = json['release_state'];
  final rawStatus = requireJsonString(json, 'status');
  final status = switch (releaseState) {
    'released' => ReportStatus.verifiedReleased,
    'pending' when rawStatus.toLowerCase() == 'completed' => ReportStatus.ready,
    'pending' => ReportStatus.processing,
    null => switch (rawStatus.toLowerCase()) {
      'processing' || 'pending' => ReportStatus.processing,
      'ready' || 'completed' => ReportStatus.ready,
      'verified_released' || 'released' => ReportStatus.verifiedReleased,
      _ => throw const JsonContractException(
        'reports.status is not supported.',
      ),
    },
    _ => throw const JsonContractException(
      'reports.release_state is not supported.',
    ),
  };
  final category = switch (json['category']) {
    'laboratory' => ReportCategory.laboratory,
    'radiology' => ReportCategory.radiology,
    null => ReportCategory.unknown,
    _ => ReportCategory.unknown,
  };
  final rawPatientId = json['patientId'] ?? json['patient_id'];
  if (rawPatientId != null && rawPatientId is! String) {
    throw const JsonContractException('reports.patientId must be a string.');
  }
  final verified = json['isVerified'] is bool
      ? json['isVerified']! as bool
      : json['is_verified'] is bool
      ? json['is_verified']! as bool
      : releaseState == 'released';
  final downloadAvailable = json['download_available'];
  if (releaseState == 'released' &&
      (downloadAvailable is! bool || !downloadAvailable)) {
    throw const JsonContractException(
      'Released reports must have a downloadable file.',
    );
  }
  final releasedAt = _parseDate(
    json['releasedAt'] ??
        json['released_at'] ??
        (releaseState == 'released' ? json['created_at'] : null),
    'releasedAt',
  );
  if (status == ReportStatus.verifiedReleased &&
      (!verified || releasedAt == null)) {
    throw const JsonContractException(
      'Released reports must be verified and have a release date.',
    );
  }
  return ReportRecord(
    id: _requireIdentifier(json, 'id', 'report_id'),
    testName: _requireString(json, 'testName', 'test_name'),
    category: category,
    status: status,
    patientDisplayName: _optionalString(
      json,
      'patientDisplayName',
      'patient_display_name',
    ),
    patientId: rawPatientId as String?,
    branchName: _optionalString(json, 'branchName', 'branch_name'),
    collectedAt: _requireDate(
      json['collectedAt'] ?? json['collected_at'] ?? json['created_at'],
      'collectedAt',
    ),
    releasedAt: releasedAt,
    isVerified: verified,
    isSynthetic: false,
    preparationNote: _optionalString(
      json,
      'preparationNote',
      'preparation_note',
    ),
    followUpNote: _optionalString(json, 'followUpNote', 'follow_up_note'),
  );
}

HealthTimelineEvent parseTimelineEvent(Map<String, Object?> json) {
  return HealthTimelineEvent(
    title: requireJsonString(json, 'title'),
    subtitle: requireJsonString(json, 'subtitle'),
    date: _requireDate(json['date'], 'date'),
    category: switch (requireJsonString(json, 'category')) {
      'laboratory' => ReportCategory.laboratory,
      'radiology' => ReportCategory.radiology,
      _ => throw const JsonContractException(
        'timeline.category is not supported.',
      ),
    },
    isSynthetic: false,
  );
}

HealthTrend parseHealthTrend(Map<String, Object?> json) {
  final rawPoints = json['points'];
  if (rawPoints is! List) {
    throw const JsonContractException('trends.points must be an array.');
  }
  final points = rawPoints
      .map((point) {
        final value = requireJsonObject(point, 'trends.points[]');
        final rawValue = value['value'];
        if (rawValue is! num || !rawValue.toDouble().isFinite) {
          throw const JsonContractException(
            'trends.points[].value must be a finite number.',
          );
        }
        return HealthTrendPoint(
          date: _requireDate(value['date'], 'point.date'),
          value: rawValue.toDouble(),
        );
      })
      .toList(growable: false);
  return HealthTrend(
    testName: requireJsonString(json, 'testName'),
    measurement: requireJsonString(json, 'measurement'),
    unit: requireJsonString(json, 'unit'),
    referenceMinimum: _requireNumber(json, 'referenceMinimum'),
    referenceMaximum: _requireNumber(json, 'referenceMaximum'),
    points: points,
    isVerified: requireJsonBool(json, 'isVerified'),
    isSynthetic: false,
    provenance: requireJsonString(json, 'provenance'),
  );
}

DateTime? _parseDate(Object? value, String field) {
  if (value == null) return null;
  if (value is! String) {
    throw JsonContractException('$field must be an ISO-8601 string or null.');
  }
  final parsed = DateTime.tryParse(value);
  if (parsed == null) {
    throw JsonContractException('$field must be a valid ISO-8601 date.');
  }
  return parsed;
}

DateTime _requireDate(Object? value, String field) {
  final date = _parseDate(value, field);
  if (date == null) {
    throw JsonContractException('$field is required.');
  }
  return date;
}

String _requireString(
  Map<String, Object?> json,
  String camelKey, [
  String? snakeKey,
]) {
  final value = json[camelKey] ?? (snakeKey == null ? null : json[snakeKey]);
  if (value is! String || value.isEmpty) {
    throw JsonContractException('$camelKey must be a non-empty string.');
  }
  return value;
}

String _requireIdentifier(
  Map<String, Object?> json,
  String camelKey,
  String snakeKey,
) {
  final value = json[camelKey] ?? json[snakeKey];
  if (value is int && value > 0) return value.toString();
  if (value is String && value.isNotEmpty) return value;
  throw JsonContractException('$camelKey must be a positive identifier.');
}

String? _optionalString(
  Map<String, Object?> json,
  String camelKey, [
  String? snakeKey,
]) {
  final value = json[camelKey] ?? (snakeKey == null ? null : json[snakeKey]);
  if (value != null && value is! String) {
    throw JsonContractException('$camelKey must be a string or null.');
  }
  return value as String?;
}

double _requireNumber(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is! num || !value.toDouble().isFinite) {
    throw JsonContractException('$field must be a finite number.');
  }
  return value.toDouble();
}
