enum SessionType { lecture, lab }

class SessionModel {
  const SessionModel({
    required this.courseCode,
    required this.weekday,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.type,
  });

  final String courseCode;

  /// `DateTime.saturday` … `DateTime.thursday`.
  final int weekday;
  final String startTime;
  final String endTime;
  final String room;
  final SessionType type;
}
