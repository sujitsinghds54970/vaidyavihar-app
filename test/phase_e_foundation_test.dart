import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaidyavihar_app/core/config/app_environment.dart';
import 'package:vaidyavihar_app/core/errors/app_failure.dart';
import 'package:vaidyavihar_app/core/network/api_client.dart';
import 'package:vaidyavihar_app/core/network/api_failure.dart';
import 'package:vaidyavihar_app/core/network/json_contract.dart';
import 'package:vaidyavihar_app/core/security/secure_token_store.dart';
import 'package:vaidyavihar_app/features/authentication/data/api_authentication_repository.dart';
import 'package:vaidyavihar_app/features/authentication/data/authentication_session.dart';
import 'package:vaidyavihar_app/features/authentication/domain/session_tokens.dart';
import 'package:vaidyavihar_app/features/diagnostics/data/diagnostic_repositories.dart';
import 'package:vaidyavihar_app/features/diagnostics/domain/diagnostic_test.dart';
import 'package:vaidyavihar_app/features/profile/data/patient_repository.dart';
import 'package:vaidyavihar_app/features/profile/domain/patient_profile.dart';

void main() {
  group('environment isolation', () {
    test('demo mode cannot activate the live API', () {
      const config = AppEnvironmentConfig(
        environment: AppEnvironment.production,
        demoMode: true,
        apiBaseUrl: 'https://api.example.test',
        mobileApiContract: 'approved_v1',
      );

      expect(config.liveApiEnabled, isFalse);
      expect(config.requireApiBaseUri, throwsStateError);
    });

    test('live API requires an approved contract and HTTPS in production', () {
      const httpConfig = AppEnvironmentConfig(
        environment: AppEnvironment.production,
        demoMode: false,
        apiBaseUrl: 'http://api.example.test',
        mobileApiContract: 'approved_v1',
      );
      const approvedConfig = AppEnvironmentConfig(
        environment: AppEnvironment.production,
        demoMode: false,
        apiBaseUrl: 'https://api.example.test',
        mobileApiContract: 'approved_v1',
      );

      expect(httpConfig.liveApiEnabled, isFalse);
      expect(approvedConfig.liveApiEnabled, isTrue);
      expect(
        const AppEnvironmentConfig(
          environment: AppEnvironment.production,
          demoMode: false,
          apiBaseUrl: 'https://api.example.test',
          mobileApiContract: 'disabled',
        ).liveApiEnabled,
        isFalse,
      );
    });

    test('HTTP is accepted only for development loopback hosts', () {
      const localConfig = AppEnvironmentConfig(
        environment: AppEnvironment.development,
        demoMode: false,
        apiBaseUrl: 'http://localhost:8080',
        mobileApiContract: 'approved_v1',
      );
      const remoteConfig = AppEnvironmentConfig(
        environment: AppEnvironment.development,
        demoMode: false,
        apiBaseUrl: 'http://api.example.test',
        mobileApiContract: 'approved_v1',
      );

      expect(localConfig.liveApiEnabled, isTrue);
      expect(remoteConfig.liveApiEnabled, isFalse);
    });

    test(
      'demo catalog is explicit and unavailable live data never falls back',
      () async {
        final demoCatalog = await const DemoDiagnosticCatalogRepository()
            .getCatalog();
        expect(demoCatalog, isNotEmpty);

        const unavailable = UnavailableDiagnosticRepositories();
        await expectLater(unavailable.getCatalog(), throwsStateError);
        await expectLater(unavailable.getBranches(), throwsStateError);
      },
    );
  });

  group('API client', () {
    test('retries transient GET failures but never retries POST', () async {
      var getAttempts = 0;
      final getClient = ApiClient(
        baseUrl: 'https://api.example.test',
        retryDelay: Duration.zero,
      );
      getClient.dio.httpClientAdapter = ScriptedAdapter((_) async {
        getAttempts++;
        return jsonResponse(getAttempts == 1 ? 503 : 200, {'ok': true});
      });

      final response = await getClient.dio.get<Object?>('/health');
      expect(response.statusCode, 200);
      expect(getAttempts, 2);

      var postAttempts = 0;
      final postClient = ApiClient(
        baseUrl: 'https://api.example.test',
        retryDelay: Duration.zero,
      );
      postClient.dio.httpClientAdapter = ScriptedAdapter((_) async {
        postAttempts++;
        return jsonResponse(503, {'error': 'unavailable'});
      });

      await expectLater(
        postClient.dio.post<Object?>('/bookings'),
        throwsA(isA<DioException>()),
      );
      expect(postAttempts, 1);
    });

    test('rejects credentials in URLs and non-HTTPS remote URLs', () {
      expect(
        () => ApiClient(baseUrl: 'http://api.example.test'),
        throwsArgumentError,
      );
      expect(
        () => ApiClient(baseUrl: 'https://user:pass@api.example.test'),
        throwsArgumentError,
      );
      expect(
        () => ApiClient(
          baseUrl: 'http://localhost:8080',
          allowInsecureLocalhost: true,
        ),
        returnsNormally,
      );
    });
  });

  group('typed response contracts', () {
    test(
      'parses catalog, branch, and patient data and rejects invalid types',
      () {
        final diagnostic = DiagnosticTest.fromJson({
          'id': 'cbc',
          'name': 'Complete Blood Count',
          'category': 'Blood test',
          'description': 'Sample description',
          'preparation': 'Sample preparation',
          'priceRupees': 450,
          'turnaround': 'Sample estimate',
          'isPackage': false,
        });
        final branch = DiagnosticBranch.fromJson({
          'id': 'central',
          'name': 'Central Centre',
          'addressLabel': 'Sample location',
          'servicesLabel': 'Sample services',
          'supportsHomeCollection': false,
        });
        final profile = PatientProfile.fromJson({
          'patientId': 'patient-1',
          'displayName': 'Sample patient',
          'mobileNumber': '+910000000000',
        });

        expect(diagnostic.priceRupees, 450);
        expect(branch.supportsHomeCollection, isFalse);
        expect(profile.patientId, 'patient-1');
        expect(
          () => PatientProfile.fromJson({'patientId': 7}),
          throwsA(isA<JsonContractException>()),
        );
      },
    );

    test(
      'API repositories parse mock Dio responses into domain models',
      () async {
        final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
          ..httpClientAdapter = ScriptedAdapter((request) async {
            if (request.path.endsWith('/branches')) {
              return jsonResponse(200, {
                'items': [
                  {
                    'id': 'central',
                    'name': 'Central Centre',
                    'addressLabel': 'Sample location',
                    'servicesLabel': 'Sample services',
                    'supportsHomeCollection': false,
                  },
                ],
              });
            }
            return jsonResponse(200, {
              'items': [
                {
                  'id': 'cbc',
                  'name': 'Complete Blood Count',
                  'category': 'Blood test',
                  'description': 'Sample description',
                  'preparation': 'Sample preparation',
                  'priceRupees': 450,
                  'turnaround': 'Sample estimate',
                },
              ],
            });
          });

        final catalog = await ApiDiagnosticCatalogRepository(dio).getCatalog();
        final branches = await ApiBranchRepository(dio).getBranches();

        expect(catalog.single.id, 'cbc');
        expect(branches.single.id, 'central');
      },
    );

    test(
      'maps timeout, OTP expiry, and server rate limits without payloads',
      () {
        final timeout = mapDioFailure(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            type: DioExceptionType.connectionTimeout,
          ),
        );
        final expired = mapDioFailure(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            response: Response<dynamic>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 410,
            ),
          ),
        );
        final limited = mapDioFailure(
          DioException(
            requestOptions: RequestOptions(path: '/'),
            response: Response<dynamic>(
              requestOptions: RequestOptions(path: '/'),
              statusCode: 429,
            ),
          ),
        );

        expect(timeout.code, 'network_timeout');
        expect(expired.code, 'challenge_expired');
        expect(limited.code, 'rate_limited');
      },
    );
  });

  group('authentication session', () {
    test(
      'coordinates parallel refreshes and persists rotated tokens',
      () async {
        final store = MemoryTokenStore(refreshToken: 'refresh-old');
        final repository = StubAuthenticationRepository();
        final gate = Completer<void>();
        repository.refreshGate = gate;
        final session = AuthenticationSession(
          repository: repository,
          tokenStore: store,
        );

        final first = session.refresh();
        final second = session.refresh();
        await Future<void>.delayed(Duration.zero);
        expect(repository.refreshCalls, 1);
        gate.complete();
        final results = await Future.wait([first, second]);

        expect(results.first.accessToken, 'access-new');
        expect(await store.readAccessToken(), 'access-new');
        expect(await store.readRefreshToken(), 'refresh-new');
      },
    );

    test('clears local tokens even when server-side logout fails', () async {
      final store = MemoryTokenStore(
        accessToken: 'access-old',
        refreshToken: 'refresh-old',
      );
      final repository = StubAuthenticationRepository()
        ..revokeError = StateError('network failure');
      final session = AuthenticationSession(
        repository: repository,
        tokenStore: store,
      );

      await expectLater(session.signOut(), throwsStateError);
      expect(await store.readAccessToken(), isNull);
      expect(await store.readRefreshToken(), isNull);
    });
  });

  group('OTP and patient repository adapters', () {
    test(
      'parses OTP challenges and reports rate limits as typed failures',
      () async {
        final successDio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
          ..httpClientAdapter = ScriptedAdapter(
            (_) async => jsonResponse(200, {
              'challengeId': 'challenge-1',
              'expiresAt': DateTime.now()
                  .add(const Duration(minutes: 5))
                  .toIso8601String(),
            }),
          );
        final challenge = await ApiAuthenticationRepository(successDio)
            .requestGuestOtp('+910000000000');
        expect(challenge.challengeId, 'challenge-1');

        final limitedDio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
          ..httpClientAdapter = ScriptedAdapter(
            (_) async => jsonResponse(429, {'error': 'do not expose this'}),
          );
        await expectLater(
          ApiAuthenticationRepository(limitedDio)
              .requestGuestOtp('+910000000000'),
          throwsA(
            isA<AppFailure>().having(
              (failure) => failure.code,
              'code',
              'rate_limited',
            ),
          ),
        );
      },
    );

    test(
      'refreshes one expired profile token and retries the safe GET',
      () async {
        final store = MemoryTokenStore(
          accessToken: 'access-old',
          refreshToken: 'refresh-old',
        );
        final authenticationRepository = StubAuthenticationRepository();
        final session = AuthenticationSession(
          repository: authenticationRepository,
          tokenStore: store,
        );
        var profileRequests = 0;
        final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
          ..httpClientAdapter = ScriptedAdapter((request) async {
            profileRequests++;
            if (request.headers['Authorization'] == 'Bearer access-old') {
              return jsonResponse(401, {'error': 'unauthorized'});
            }
            return jsonResponse(200, {
              'patientId': 'patient-1',
              'displayName': 'Sample patient',
              'mobileNumber': '+910000000000',
            });
          });
        final repository = ApiPatientRepository(dio, store, session);

        final profile = await repository.getProfile();

        expect(profile.patientId, 'patient-1');
        expect(profileRequests, 2);
        expect(authenticationRepository.refreshCalls, 1);
        expect(await store.readAccessToken(), 'access-new');
      },
    );
  });
}

class ScriptedAdapter implements HttpClientAdapter {
  ScriptedAdapter(this.handle);

  final Future<ResponseBody> Function(RequestOptions request) handle;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return handle(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody jsonResponse(int statusCode, Object? body) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: const {
      'content-type': ['application/json'],
    },
  );
}

class MemoryTokenStore implements SecureTokenStore {
  MemoryTokenStore({this.accessToken, this.refreshToken});

  String? accessToken;
  String? refreshToken;

  @override
  Future<String?> readAccessToken() async => accessToken;

  @override
  Future<String?> readRefreshToken() async => refreshToken;

  @override
  Future<void> writeAccessToken(String token) async {
    accessToken = token;
  }

  @override
  Future<void> writeRefreshToken(String token) async {
    refreshToken = token;
  }

  @override
  Future<void> clear() async {
    accessToken = null;
    refreshToken = null;
  }
}

class StubAuthenticationRepository implements AuthenticationRepository {
  int refreshCalls = 0;
  Completer<void>? refreshGate;
  Object? revokeError;

  @override
  Future<SessionTokens> signInWithPatientId({
    required String patientId,
    required String password,
  }) async => const SessionTokens(
    accessToken: 'access-new',
    refreshToken: 'refresh-new',
  );

  @override
  Future<OtpChallenge> requestGuestOtp(String phoneNumber) async =>
      OtpChallenge(
        challengeId: 'challenge-1',
        expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      );

  @override
  Future<SessionTokens> verifyGuestOtp({
    required String challengeId,
    required String code,
  }) async => const SessionTokens(
    accessToken: 'access-new',
    refreshToken: 'refresh-new',
  );

  @override
  Future<SessionTokens> refreshSession(String refreshToken) async {
    refreshCalls++;
    await refreshGate?.future;
    return const SessionTokens(
      accessToken: 'access-new',
      refreshToken: 'refresh-new',
    );
  }

  @override
  Future<void> revokeSession(String accessToken) async {
    final error = revokeError;
    if (error != null) throw error;
  }
}
