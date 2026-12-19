import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class JurionaSession {
  const JurionaSession({
    required this.baseUrl,
    required this.accessToken,
    required this.refreshToken,
  });

  final String baseUrl;
  final String accessToken;
  final String refreshToken;
}

class JurionaApiClient {
  JurionaApiClient(JurionaSession session)
    : session = session,
      dio = Dio(
        BaseOptions(
          baseUrl: apiBaseUrl(session.baseUrl),
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 60),
          headers: {'Accept': 'application/json'},
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Authorization'] = 'Bearer ${session.accessToken}';
          options.headers['X-Request-ID'] = DateTime.now()
              .microsecondsSinceEpoch
              .toString();
          handler.next(options);
        },
      ),
    );
  }

  final JurionaSession session;
  final Dio dio;

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) => dio.get(path, queryParameters: queryParameters);
}

class JurionaAuthStore {
  const JurionaAuthStore(this.storage);

  final FlutterSecureStorage storage;

  static const _baseUrl = 'juriona.baseUrl';
  static const _accessToken = 'juriona.accessToken';
  static const _refreshToken = 'juriona.refreshToken';

  Future<JurionaSession?> read() async {
    final baseUrl = await storage.read(key: _baseUrl);
    final accessToken = await storage.read(key: _accessToken);
    final refreshToken = await storage.read(key: _refreshToken);
    if (baseUrl == null || accessToken == null || refreshToken == null) {
      return null;
    }
    return JurionaSession(
      baseUrl: baseUrl,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<void> write(JurionaSession session) async {
    await storage.write(key: _baseUrl, value: session.baseUrl);
    await storage.write(key: _accessToken, value: session.accessToken);
    await storage.write(key: _refreshToken, value: session.refreshToken);
  }

  Future<void> clear() async {
    await storage.delete(key: _baseUrl);
    await storage.delete(key: _accessToken);
    await storage.delete(key: _refreshToken);
  }
}

String serverBaseUrl(String value) {
  var normalized = value.trim().replaceAll(RegExp(r'/+$'), '');
  if (normalized.endsWith('/api/v1')) {
    normalized = normalized.substring(0, normalized.length - '/api/v1'.length);
  }
  return normalized;
}

String apiBaseUrl(String value) => '${serverBaseUrl(value)}/api/v1';

Future<JurionaSession> login({
  required String baseUrl,
  required String email,
  required String password,
}) async {
  final normalized = serverBaseUrl(baseUrl);
  final client = Dio(
    BaseOptions(
      baseUrl: apiBaseUrl(normalized),
      connectTimeout: const Duration(seconds: 15),
    ),
  );
  final response = await client.post(
    '/auth/login',
    data: {'email': email.trim(), 'password': password},
  );
  final data = Map<String, dynamic>.from(response.data as Map);
  return JurionaSession(
    baseUrl: normalized,
    accessToken: data['accessToken'] as String,
    refreshToken: data['refreshToken'] as String,
  );
}
