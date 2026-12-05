import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/network/json_contract.dart';
import '../domain/diagnostic_test.dart';
import 'mock_diagnostics.dart';

abstract interface class DiagnosticCatalogRepository {
  Future<List<DiagnosticTest>> getCatalog({CancelToken? cancelToken});
}

abstract interface class BranchRepository {
  Future<List<DiagnosticBranch>> getBranches({CancelToken? cancelToken});
}

class ApiDiagnosticCatalogRepository implements DiagnosticCatalogRepository {
  ApiDiagnosticCatalogRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<DiagnosticTest>> getCatalog({CancelToken? cancelToken}) async {
    try {
      final response = await _dio.get<Object?>(
        '/api/v1/mobile/catalog',
        cancelToken: cancelToken,
      );
      final items = _readItems(response.data, 'catalog');
      return items.map(DiagnosticTest.fromJson).toList(growable: false);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }
}

class ApiBranchRepository implements BranchRepository {
  ApiBranchRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<DiagnosticBranch>> getBranches({CancelToken? cancelToken}) async {
    try {
      final response = await _dio.get<Object?>(
        '/api/v1/mobile/branches',
        cancelToken: cancelToken,
      );
      final items = _readItems(response.data, 'branches');
      return items.map(DiagnosticBranch.fromJson).toList(growable: false);
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }
}

List<Map<String, Object?>> _readItems(Object? data, String field) {
  final envelope = requireJsonObject(data, field);
  final items = envelope['items'];
  if (items is! List) {
    throw JsonContractException('$field.items must be an array.');
  }
  return items
      .map((item) => requireJsonObject(item, '$field.items[]'))
      .toList(growable: false);
}

class DemoDiagnosticCatalogRepository implements DiagnosticCatalogRepository {
  const DemoDiagnosticCatalogRepository();

  @override
  Future<List<DiagnosticTest>> getCatalog({CancelToken? cancelToken}) async =>
      demoDiagnosticTests;
}

class DemoBranchRepository implements BranchRepository {
  const DemoBranchRepository();

  @override
  Future<List<DiagnosticBranch>> getBranches({
    CancelToken? cancelToken,
  }) async => demoDiagnosticBranches;
}

class UnavailableDiagnosticRepositories
    implements DiagnosticCatalogRepository, BranchRepository {
  const UnavailableDiagnosticRepositories();

  @override
  Future<List<DiagnosticTest>> getCatalog({CancelToken? cancelToken}) async =>
      throw StateError(
        'Live catalog access is disabled until an approved API contract is configured.',
      );

  @override
  Future<List<DiagnosticBranch>> getBranches({
    CancelToken? cancelToken,
  }) async => throw StateError(
    'Live branch access is disabled until an approved API contract is configured.',
  );
}

final diagnosticCatalogRepositoryProvider =
    Provider<DiagnosticCatalogRepository>((ref) {
      if (AppEnvironment.demoMode) {
        return const DemoDiagnosticCatalogRepository();
      }
      if (AppEnvironment.liveApiEnabled) {
        return ApiDiagnosticCatalogRepository(ref.watch(apiClientProvider).dio);
      }
      return const UnavailableDiagnosticRepositories();
    });

final branchRepositoryProvider = Provider<BranchRepository>((ref) {
  if (AppEnvironment.demoMode) return const DemoBranchRepository();
  if (AppEnvironment.liveApiEnabled) {
    return ApiBranchRepository(ref.watch(apiClientProvider).dio);
  }
  return const UnavailableDiagnosticRepositories();
});
