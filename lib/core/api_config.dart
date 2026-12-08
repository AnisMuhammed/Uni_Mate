/// Base URL of the Laravel API.
///
/// The Android device is connected over USB with
/// `adb reverse tcp:8000 tcp:8000`, so `127.0.0.1` works from the phone.
/// Override it at build time with:
/// `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000/api/v1`.
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000/api/v1',
  );
}
