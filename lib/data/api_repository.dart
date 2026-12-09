import 'dart:typed_data';

import '../core/api_client.dart';
import '../models/api_models.dart';
import '../models/lecture_model.dart';

/// All HTTP calls used by the app, grouped in one place.
class ApiRepository {
  ApiRepository(this._client);

  static const String _deviceName = 'unimate-mobile';

  final ApiClient _client;

  ApiClient get client => _client;

  Future<bool> hasToken() async {
    final token = await _client.tokenStore.read();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearToken() => _client.tokenStore.clear();

  Future<AuthSession> login({
    required String identifier,
    required String password,
  }) async {
    final json = await _client.postJson(
      '/auth/login',
      body: <String, dynamic>{
        'identifier': identifier,
        'password': password,
        'device_name': _deviceName,
      },
    );

    final session = AuthSession.fromJson(json);
    await _client.tokenStore.write(session.token);
    return session;
  }

  Future<AuthSession> activate({
    required String studentNumber,
    required String contact,
    required String password,
    required String passwordConfirmation,
  }) async {
    final json = await _client.postJson(
      '/auth/activate',
      body: <String, dynamic>{
        'student_number': studentNumber,
        'contact': contact,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'device_name': _deviceName,
      },
    );

    final session = AuthSession.fromJson(json);
    await _client.tokenStore.write(session.token);
    return session;
  }

  Future<StudentProfile> me() async {
    final json = await _client.getJson('/auth/me');
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    return StudentProfile.fromJson(data);
  }

  Future<void> logout() async {
    try {
      await _client.postJson('/auth/logout');
    } finally {
      await _client.tokenStore.clear();
    }
  }

  Future<DashboardData> dashboard() async {
    return DashboardData.fromJson(await _client.getJson('/me/dashboard'));
  }

  Future<CoursesData> courses({String? semester}) async {
    return CoursesData.fromJson(
      await _client.getJson(
        '/me/courses',
        query: semester == null || semester.isEmpty
            ? null
            : <String, dynamic>{'semester': semester},
      ),
    );
  }

  Future<ScheduleData> schedule({String? semester}) async {
    return ScheduleData.fromJson(
      await _client.getJson(
        '/me/schedule',
        query: semester == null || semester.isEmpty
            ? null
            : <String, dynamic>{'semester': semester},
      ),
    );
  }

  Future<GradesData> grades() async {
    return GradesData.fromJson(await _client.getJson('/me/grades'));
  }

  Future<AnnouncementsPage> announcements({int page = 1}) async {
    return AnnouncementsPage.fromJson(
      await _client.getJson(
        '/announcements',
        query: <String, dynamic>{'page': page},
      ),
    );
  }

  Future<void> markAnnouncementRead(int id) async {
    await _client.postJson('/announcements/$id/read');
  }

  /// Registers the Firebase device token so the server can push announcements.
  Future<void> registerDevice(String token) async {
    await _client.postJson(
      '/devices',
      body: <String, dynamic>{
        'token': token,
        'platform': 'android',
      },
    );
  }

  /// Stops push messages for this device (called on logout).
  Future<void> unregisterDevice(String token) async {
    await _client.deleteJson(
      '/devices',
      body: <String, dynamic>{'token': token},
    );
  }

  Future<List<LectureModel>> materials({
    required int courseId,
    required String courseCode,
  }) async {
    final json = await _client.getJson('/me/courses/$courseId/materials');
    final items = json['data'];

    if (items is! List) {
      return const <LectureModel>[];
    }

    final materials = <LectureModel>[];
    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      if (item is Map) {
        materials.add(
          LectureModel.fromJson(
            item.cast<String, dynamic>(),
            number: index + 1,
            courseCode: courseCode,
          ),
        );
      }
    }
    return materials;
  }

  Future<Uint8List> downloadMaterial(int id) {
    return _client.getBytes('/materials/$id/download');
  }
}
