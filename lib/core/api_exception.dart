/// A normalised error coming from the API or the network layer.
class ApiException implements Exception {
  const ApiException(
    this.message, {
    this.statusCode,
    this.errorCode,
    this.fieldErrors = const <String, List<String>>{},
  });

  final String message;
  final int? statusCode;
  final String? errorCode;
  final Map<String, List<String>> fieldErrors;

  bool get isUnauthorized => statusCode == 401;

  bool get isConflict => statusCode == 409;

  bool get isValidation => statusCode == 422;

  /// First validation message, falling back to the main message.
  String get firstError {
    for (final messages in fieldErrors.values) {
      if (messages.isNotEmpty) {
        return messages.first;
      }
    }
    return message;
  }

  @override
  String toString() => 'ApiException($statusCode, $errorCode): $message';
}
