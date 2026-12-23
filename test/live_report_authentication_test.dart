import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaidyavihar_app/core/errors/app_failure.dart';
import 'package:vaidyavihar_app/features/authentication/data/api_authentication_repository.dart';
import 'package:vaidyavihar_app/features/authentication/data/authentication_session.dart';
import 'package:vaidyavihar_app/features/authentication/data/patient_portal_session.dart';
import 'package:vaidyavihar_app/features/reports/data/report_repository.dart';

import 'phase_e_foundation_test.dart'
    show MemoryTokenStore, ScriptedAdapter, jsonResponse;

void main() {
  const releasedReport = {
    'id': 8,
    'test_name': 'Synthetic report',
    'status': 'completed',
    'release_state': 'released',
    'download_available': true,
    'created_at': '2026-12-14T11:00:00Z',
  };

  test(
    'patient login keeps mobile and portal tokens separate for reports',
    () async {
      final requests = <RequestOptions>[];
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          requests.add(request);
          switch (request.path) {
            case '/api/v1/mobile/auth/patient/login':
              return jsonResponse(200, {'access_token': 'mobile-token'});
            case '/api/patient/login':
              expect(request.data, {
                'mode': 'password',
                'patient_id': 'patient-1',
                'password': 'test-password',
              });
              return jsonResponse(200, {'access_token': 'portal-token'});
            case '/api/patient/reports':
              expect(request.headers['Authorization'], 'Bearer portal-token');
              return jsonResponse(200, {
                'reports': [releasedReport],
              });
            case '/api/patient/reports/8/download':
              expect(request.headers['Authorization'], 'Bearer portal-token');
              expect(request.followRedirects, isFalse);
              return ResponseBody.fromBytes(
                Uint8List.fromList('%PDF-test'.codeUnits),
                200,
              );
            default:
              fail('Unexpected endpoint: ${request.path}');
          }
        });
      final mobileStore = MemoryTokenStore();
      final portalStore = _PortalStore();
      final portal = PatientPortalSession(dio, portalStore, mobileStore);
      final session = AuthenticationSession(
        repository: ApiAuthenticationRepository(dio),
        tokenStore: mobileStore,
        patientPortalSession: portal,
      );
      await session.signInWithPatientId(
        patientId: 'patient-1',
        password: 'test-password',
      );

      final reports = ApiReportRepository(dio, portal);
      expect(await mobileStore.readAccessToken(), 'mobile-token');
      expect((await reports.getReports()).single.id, '8');
      expect(await reports.getAuthorizedPdf('8'), '%PDF-test'.codeUnits);
      expect(requests.map((request) => request.path), [
        '/api/v1/mobile/auth/patient/login',
        '/api/patient/login',
        '/api/patient/reports',
        '/api/patient/reports',
        '/api/patient/reports/8/download',
      ]);
      await mobileStore.writeAccessToken('different-mobile-session');
      await expectLater(reports.getReports(), throwsA(isA<AppFailure>()));
      expect(requests, hasLength(5));
    },
  );

  test(
    'missing or wrong-owner portal token never falls back to mobile',
    () async {
      var calls = 0;
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          calls++;
          return jsonResponse(200, {'reports': []});
        });
      final mobile = MemoryTokenStore(accessToken: 'mobile-token')
        ..ownerScope = 'another-owner';
      final store = _PortalStore();
      await store.write('first-owner', 'portal-token');
      final repository = ApiReportRepository(
        dio,
        PatientPortalSession(dio, store, mobile),
      );
      await expectLater(
        repository.getReports(),
        throwsA(
          isA<AppFailure>().having(
            (failure) => failure.code,
            'code',
            'authentication_required',
          ),
        ),
      );
      expect(calls, 0);
    },
  );

  test(
    'portal failure leaves mobile login usable without report access',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          if (request.path == '/api/v1/mobile/auth/patient/login') {
            return jsonResponse(200, {'access_token': 'mobile-token'});
          }
          expect(request.path, '/api/patient/login');
          return jsonResponse(503, {'detail': 'Unavailable'});
        });
      final mobile = MemoryTokenStore();
      final portal = PatientPortalSession(dio, _PortalStore(), mobile);
      final session = AuthenticationSession(
        repository: ApiAuthenticationRepository(dio),
        tokenStore: mobile,
        patientPortalSession: portal,
      );
      await session.signInWithPatientId(
        patientId: 'patient-1',
        password: 'test-password',
      );
      expect(await mobile.readAccessToken(), 'mobile-token');
      await expectLater(portal.accessToken(), throwsA(isA<AppFailure>()));
    },
  );

  test('sign-out removes the portal session', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = ScriptedAdapter((request) async {
        if (request.path == '/api/v1/mobile/auth/patient/login') {
          return jsonResponse(200, {'access_token': 'mobile-token'});
        }
        if (request.path == '/api/patient/login') {
          return jsonResponse(200, {'access_token': 'portal-token'});
        }
        expect(request.path, '/api/v1/mobile/auth/logout');
        return ResponseBody.fromString('', 204);
      });
    final mobile = MemoryTokenStore();
    final store = _PortalStore();
    final portal = PatientPortalSession(dio, store, mobile);
    final session = AuthenticationSession(
      repository: ApiAuthenticationRepository(dio),
      tokenStore: mobile,
      patientPortalSession: portal,
    );
    await session.signInWithPatientId(
      patientId: 'patient-1',
      password: 'test-password',
    );
    expect(await portal.accessToken(), 'portal-token');
    await session.signOut();
    expect(store._token, isNull);
    await expectLater(portal.accessToken(), throwsA(isA<AppFailure>()));
  });

  test(
    'portal list follows pagination without promoting completed reports',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          if (request.path == '/api/patient/login') {
            return jsonResponse(200, {'access_token': 'portal-token'});
          }
          final page = request.queryParameters['page'] as int;
          return jsonResponse(200, {
            'total': 2,
            'reports': [
              {
                'id': page,
                'test_name': 'Synthetic report',
                'status': 'Completed',
                'created_at': '2026-12-14T11:00:00Z',
              },
            ],
          });
        });
      final mobile = MemoryTokenStore(accessToken: 'mobile-token')
        ..ownerScope = 'owner';
      final portal = PatientPortalSession(dio, _PortalStore(), mobile);
      await portal.signIn(
        patientId: 'patient-1',
        password: 'test-password',
        ownerScope: 'owner',
      );
      final reports = await ApiReportRepository(dio, portal).getReports();
      expect(reports.map((report) => report.id), ['1', '2']);
      expect(reports.every((report) => !report.isReleased), isTrue);
    },
  );

  test(
    'download 404 and non-PDF responses never fall back to mock or URLs',
    () async {
      var status = 404;
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          if (request.path == '/api/patient/login') {
            return jsonResponse(200, {'access_token': 'portal-token'});
          }
          if (request.path == '/api/patient/reports') {
            return jsonResponse(200, {
              'reports': [releasedReport],
            });
          }
          return jsonResponse(status, {
            'download_url': 'https://other.invalid/file',
          });
        });
      final mobile = MemoryTokenStore(accessToken: 'mobile-token')
        ..ownerScope = 'owner';
      final store = _PortalStore();
      final portal = PatientPortalSession(dio, store, mobile);
      await portal.signIn(
        patientId: 'patient-1',
        password: 'test-password',
        ownerScope: 'owner',
      );
      final repository = ApiReportRepository(dio, portal);

      await expectLater(
        repository.getAuthorizedPdf('8'),
        throwsA(isA<AppFailure>()),
      );
      status = 200;
      await expectLater(
        repository.getAuthorizedPdf('8'),
        throwsFormatException,
      );
    },
  );

  test(
    'portal 401 clears only the portal token and does not retry with mobile',
    () async {
      var calls = 0;
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = ScriptedAdapter((request) async {
          if (request.path == '/api/patient/login') {
            return jsonResponse(200, {'access_token': 'portal-token'});
          }
          calls++;
          expect(request.headers['Authorization'], 'Bearer portal-token');
          return jsonResponse(401, {'detail': 'Not authenticated'});
        });
      final mobile = MemoryTokenStore(accessToken: 'mobile-token')
        ..ownerScope = 'owner';
      final store = _PortalStore();
      final portal = PatientPortalSession(dio, store, mobile);
      await portal.signIn(
        patientId: 'patient-1',
        password: 'test-password',
        ownerScope: 'owner',
      );
      final repository = ApiReportRepository(dio, portal);
      await expectLater(repository.getReports(), throwsA(isA<AppFailure>()));
      expect(calls, 1);
      await expectLater(portal.accessToken(), throwsA(isA<AppFailure>()));
      expect(await mobile.readAccessToken(), 'mobile-token');
    },
  );
}

class _PortalStore implements PatientPortalTokenStore {
  String? _owner;
  String? _token;

  @override
  Future<String?> read(String ownerScope) async =>
      _owner == ownerScope ? _token : null;

  @override
  Future<void> write(String ownerScope, String token) async {
    _owner = ownerScope;
    _token = token;
  }

  @override
  Future<void> clear() async {
    _owner = null;
    _token = null;
  }
}
