import 'package:flutter/foundation.dart';

import '../core/api_exception.dart';
import '../core/download_service.dart';
import '../core/push_service.dart';
import '../models/announcement_model.dart';
import '../models/api_models.dart';
import '../models/course_model.dart';
import '../models/lecture_model.dart';
import '../models/result_model.dart';
import 'api_repository.dart';

enum LoadStatus { idle, loading, ready, error }

/// Holds the signed-in student, all API data and the loading state of every
/// section so screens can render loading / error / empty / data consistently.
class StudentState extends ChangeNotifier {
  StudentState({
    ApiRepository? repository,
    DownloadService downloadService = const DownloadService(),
    PushService? pushService,
  }) : _repository = repository,
       _downloadService = downloadService,
       _pushService = pushService ?? PushService.instance;

  final ApiRepository? _repository;
  final DownloadService _downloadService;
  final PushService _pushService;

  // ---------------------------------------------------------------------------
  // Auth
  // ---------------------------------------------------------------------------
  StudentProfile? _student;
  bool _restoring = true;
  bool _busy = false;

  StudentProfile? get student => _student;

  bool get isAuthenticated => _student != null;

  bool get isRestoring => _restoring;

  bool get isBusy => _busy;

  // ---------------------------------------------------------------------------
  // Section data
  // ---------------------------------------------------------------------------
  DashboardData? _dashboard;
  LoadStatus _dashboardStatus = LoadStatus.idle;
  String? _dashboardError;

  CoursesData? _coursesData;
  LoadStatus _coursesStatus = LoadStatus.idle;
  String? _coursesError;

  ScheduleData? _scheduleData;
  LoadStatus _scheduleStatus = LoadStatus.idle;
  String? _scheduleError;

  GradesData? _gradesData;
  LoadStatus _gradesStatus = LoadStatus.idle;
  String? _gradesError;

  List<AnnouncementModel> _announcements = const <AnnouncementModel>[];
  int _announcementsTotal = 0;
  LoadStatus _announcementsStatus = LoadStatus.idle;
  String? _announcementsError;

  final Map<int, List<LectureModel>> _materials = <int, List<LectureModel>>{};
  final Map<int, LoadStatus> _materialStatus = <int, LoadStatus>{};
  final Map<int, String?> _materialErrors = <int, String?>{};

  DashboardData? get dashboard => _dashboard;

  LoadStatus get dashboardStatus => _dashboardStatus;

  String? get dashboardError => _dashboardError;

  CoursesData? get coursesData => _coursesData;

  List<CourseModel> get courses =>
      _coursesData?.courses ?? const <CourseModel>[];

  LoadStatus get coursesStatus => _coursesStatus;

  String? get coursesError => _coursesError;

  List<ScheduleDay> get scheduleDays =>
      _scheduleData?.days ?? const <ScheduleDay>[];

  String get semester =>
      _coursesData?.semester ??
      _scheduleData?.semester ??
      _dashboard?.semester ??
      '';

  LoadStatus get scheduleStatus => _scheduleStatus;

  String? get scheduleError => _scheduleError;

  GradesData? get gradesData => _gradesData;

  List<SemesterGradeGroup> get gradeSemesters =>
      _gradesData?.semesters ?? const <SemesterGradeGroup>[];

  LoadStatus get gradesStatus => _gradesStatus;

  String? get gradesError => _gradesError;

  List<AnnouncementModel> get announcements => _announcements;

  int get announcementsTotal => _announcementsTotal;

  LoadStatus get announcementsStatus => _announcementsStatus;

  String? get announcementsError => _announcementsError;

  int get unreadAnnouncements {
    if (_announcementsStatus == LoadStatus.ready) {
      return _announcements.where((item) => item.isNew).length;
    }
    return _dashboard?.stats.unreadAnnouncements ?? 0;
  }

  List<ResultModel> get results {
    final raw = _coursesData?.rawEnrollments ?? const <Map<String, dynamic>>[];
    return raw.map(ResultModel.fromEnrollment).toList(growable: false);
  }

  List<LectureModel> materialsFor(int courseId) =>
      _materials[courseId] ?? const <LectureModel>[];

  LoadStatus materialStatus(int courseId) =>
      _materialStatus[courseId] ?? LoadStatus.idle;

  String? materialError(int courseId) => _materialErrors[courseId];

  // ---------------------------------------------------------------------------
  // Session lifecycle
  // ---------------------------------------------------------------------------
  Future<void> restoreSession() async {
    _restoring = true;
    notifyListeners();

    try {
      final repository = _repository;
      if (repository == null || !await repository.hasToken()) {
        return;
      }

      _student = await repository.me();
      await _loadAll();
      await _syncPushToken();
    } on ApiException catch (error) {
      if (error.isUnauthorized) {
        await _repository?.clearToken();
        _student = null;
      }
    } catch (_) {
      // Keep the splash on the login screen when anything unexpected happens.
    } finally {
      _restoring = false;
      notifyListeners();
    }
  }

  Future<ApiException?> login({
    required String identifier,
    required String password,
  }) async {
    final repository = _repository;
    if (repository == null) {
      return const ApiException('تعذّر الاتصال بالخادم.');
    }

    _busy = true;
    notifyListeners();

    try {
      final session = await repository.login(
        identifier: identifier,
        password: password,
      );
      _student = session.student;
      await _loadAll();
      await _syncPushToken();
      return null;
    } on ApiException catch (error) {
      return error;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<ApiException?> activate({
    required String studentNumber,
    required String contact,
    required String password,
    required String passwordConfirmation,
  }) async {
    final repository = _repository;
    if (repository == null) {
      return const ApiException('تعذّر الاتصال بالخادم.');
    }

    _busy = true;
    notifyListeners();

    try {
      final session = await repository.activate(
        studentNumber: studentNumber,
        contact: contact,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      _student = session.student;
      await _loadAll();
      await _syncPushToken();
      return null;
    } on ApiException catch (error) {
      return error;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final repository = _repository;

    if (repository != null) {
      await _pushService.unregisterDevice(repository.unregisterDevice);
    }

    try {
      await repository?.logout();
    } catch (_) {
      // Local state is cleared even when the network call fails.
    }
    _clearSession();
    notifyListeners();
  }

  /// Called by the API client when a request is rejected with 401.
  void handleUnauthorized() {
    _student = null;
    _clearData();
    notifyListeners();
  }

  void _clearSession() {
    _student = null;
    _clearData();
  }

  void _clearData() {
    _dashboard = null;
    _dashboardStatus = LoadStatus.idle;
    _dashboardError = null;

    _coursesData = null;
    _coursesStatus = LoadStatus.idle;
    _coursesError = null;

    _scheduleData = null;
    _scheduleStatus = LoadStatus.idle;
    _scheduleError = null;

    _gradesData = null;
    _gradesStatus = LoadStatus.idle;
    _gradesError = null;

    _announcements = const <AnnouncementModel>[];
    _announcementsTotal = 0;
    _announcementsStatus = LoadStatus.idle;
    _announcementsError = null;

    _materials.clear();
    _materialStatus.clear();
    _materialErrors.clear();
  }

  Future<void> _loadAll() async {
    await Future.wait(<Future<void>>[
      loadDashboard(),
      loadCourses(),
      loadSchedule(),
      loadGrades(),
      loadAnnouncements(),
    ]);
  }

  /// Sends the Firebase token to the server after a successful login.
  Future<void> _syncPushToken() async {
    final repository = _repository;
    if (repository == null) return;

    await _pushService.registerDevice(repository.registerDevice);
  }

  // ---------------------------------------------------------------------------
  // Loaders
  // ---------------------------------------------------------------------------
  void ensureDashboard() {
    if (_dashboardStatus == LoadStatus.idle) {
      loadDashboard();
    }
  }

  void ensureCourses() {
    if (_coursesStatus == LoadStatus.idle) {
      loadCourses();
    }
  }

  void ensureSchedule() {
    if (_scheduleStatus == LoadStatus.idle) {
      loadSchedule();
    }
  }

  void ensureGrades() {
    if (_gradesStatus == LoadStatus.idle) {
      loadGrades();
    }
  }

  void ensureAnnouncements() {
    if (_announcementsStatus == LoadStatus.idle) {
      loadAnnouncements();
    }
  }

  Future<void> loadDashboard({bool silent = false}) async {
    final repository = _repository;
    if (repository == null) {
      _dashboardStatus = LoadStatus.ready;
      return;
    }
    if (_dashboardStatus == LoadStatus.loading) {
      return;
    }

    if (!silent) {
      _dashboardStatus = LoadStatus.loading;
      _dashboardError = null;
      notifyListeners();
    }

    try {
      final data = await repository.dashboard();
      _dashboard = data;
      if (data.student.id != 0) {
        _student = data.student;
      }
      _dashboardStatus = LoadStatus.ready;
      _dashboardError = null;
    } on ApiException catch (error) {
      if (error.isUnauthorized) {
        handleUnauthorized();
      } else if (!silent) {
        _dashboardError = error.firstError;
        _dashboardStatus = LoadStatus.error;
      }
    } finally {
      notifyListeners();
    }
  }

  /// Refreshes the badge sources quietly so newly published announcements show
  /// the red dot without a visible reload. Used while the app is in foreground
  /// (and again on resume) until Firebase push replaces it.
  Future<void> refreshLive() async {
    if (_repository == null || _student == null) {
      return;
    }

    await Future.wait(<Future<void>>[
      loadDashboard(silent: true),
      loadAnnouncements(silent: true),
    ]);
  }

  Future<void> loadCourses() async {
    final repository = _repository;
    if (repository == null) {
      _coursesStatus = LoadStatus.ready;
      return;
    }
    if (_coursesStatus == LoadStatus.loading) {
      return;
    }

    _coursesStatus = LoadStatus.loading;
    _coursesError = null;
    notifyListeners();

    try {
      _coursesData = await repository.courses();
      _coursesStatus = LoadStatus.ready;
    } on ApiException catch (error) {
      _coursesError = error.firstError;
      _coursesStatus = LoadStatus.error;
      if (error.isUnauthorized) {
        handleUnauthorized();
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadSchedule() async {
    final repository = _repository;
    if (repository == null) {
      _scheduleStatus = LoadStatus.ready;
      return;
    }
    if (_scheduleStatus == LoadStatus.loading) {
      return;
    }

    _scheduleStatus = LoadStatus.loading;
    _scheduleError = null;
    notifyListeners();

    try {
      _scheduleData = await repository.schedule();
      _scheduleStatus = LoadStatus.ready;
    } on ApiException catch (error) {
      _scheduleError = error.firstError;
      _scheduleStatus = LoadStatus.error;
      if (error.isUnauthorized) {
        handleUnauthorized();
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadGrades() async {
    final repository = _repository;
    if (repository == null) {
      _gradesStatus = LoadStatus.ready;
      return;
    }
    if (_gradesStatus == LoadStatus.loading) {
      return;
    }

    _gradesStatus = LoadStatus.loading;
    _gradesError = null;
    notifyListeners();

    try {
      _gradesData = await repository.grades();
      _gradesStatus = LoadStatus.ready;
    } on ApiException catch (error) {
      _gradesError = error.firstError;
      _gradesStatus = LoadStatus.error;
      if (error.isUnauthorized) {
        handleUnauthorized();
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadAnnouncements({bool silent = false}) async {
    final repository = _repository;
    if (repository == null) {
      _announcementsStatus = LoadStatus.ready;
      return;
    }
    if (_announcementsStatus == LoadStatus.loading) {
      return;
    }

    if (!silent) {
      _announcementsStatus = LoadStatus.loading;
      _announcementsError = null;
      notifyListeners();
    }

    try {
      final page = await repository.announcements();
      _announcements = page.items;
      _announcementsTotal = page.total;
      _announcementsStatus = LoadStatus.ready;
      _announcementsError = null;
    } on ApiException catch (error) {
      if (error.isUnauthorized) {
        handleUnauthorized();
      } else if (!silent) {
        _announcementsError = error.firstError;
        _announcementsStatus = LoadStatus.error;
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadMaterials(int courseId, {String courseCode = ''}) async {
    final repository = _repository;
    if (repository == null) {
      _materialStatus[courseId] = LoadStatus.ready;
      return;
    }
    if (_materialStatus[courseId] == LoadStatus.loading) {
      return;
    }

    _materialStatus[courseId] = LoadStatus.loading;
    _materialErrors[courseId] = null;
    notifyListeners();

    try {
      final items = await repository.materials(
        courseId: courseId,
        courseCode: courseCode,
      );
      _materials[courseId] = items;
      _materialStatus[courseId] = LoadStatus.ready;
    } on ApiException catch (error) {
      _materialErrors[courseId] = error.firstError;
      _materialStatus[courseId] = LoadStatus.error;
      if (error.isUnauthorized) {
        handleUnauthorized();
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> markAnnouncementRead(AnnouncementModel announcement) async {
    if (!announcement.isNew) {
      return;
    }

    final index = _announcements.indexWhere(
      (item) => item.id == announcement.id,
    );
    if (index >= 0) {
      final updated = List<AnnouncementModel>.of(_announcements);
      updated[index] = announcement.copyWith(isNew: false);
      _announcements = updated;
      notifyListeners();
    }

    try {
      await _repository?.markAnnouncementRead(announcement.id);
    } catch (_) {
      // The optimistic read marker is harmless if the request fails.
    }
  }

  /// Downloads a lecture PDF, stores it and opens the share sheet.
  Future<String> downloadMaterial(LectureModel lecture) async {
    final repository = _repository;
    if (repository == null) {
      throw const ApiException('تعذّر تنزيل الملف.');
    }

    final Uint8List bytes = await repository.downloadMaterial(lecture.id);
    final path = await _downloadService.save(bytes, lecture.fileName);
    await _downloadService.share(bytes, lecture.fileName);
    return path;
  }

  /// Used by tests and the golden previews to render populated screens.
  void seedDemo({
    required StudentProfile student,
    required DashboardData dashboard,
    required CoursesData courses,
    required ScheduleData schedule,
    required GradesData grades,
    required List<AnnouncementModel> announcements,
    Map<int, List<LectureModel>> materials = const <int, List<LectureModel>>{},
  }) {
    _student = student;
    _dashboard = dashboard;
    _dashboardStatus = LoadStatus.ready;
    _coursesData = courses;
    _coursesStatus = LoadStatus.ready;
    _scheduleData = schedule;
    _scheduleStatus = LoadStatus.ready;
    _gradesData = grades;
    _gradesStatus = LoadStatus.ready;
    _announcements = announcements;
    _announcementsTotal = announcements.length;
    _announcementsStatus = LoadStatus.ready;
    _materials
      ..clear()
      ..addAll(materials);
    for (final courseId in materials.keys) {
      _materialStatus[courseId] = LoadStatus.ready;
    }
    _restoring = false;
    notifyListeners();
  }
}
