class ResultModel {
  const ResultModel({
    required this.courseCode,
    required this.midterm,
    required this.practical,
  });

  final String courseCode;
  final int midterm;
  final int practical;

  static const int maxScore = 20;
}
