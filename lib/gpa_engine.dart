enum Grade {
  aPlus, a, aMinus, bPlus, b, cPlus, c, d, f
}

extension GradeDetails on Grade {
  String get label {
    switch (this) {
      case Grade.aPlus: return 'A+';
      case Grade.a: return 'A';
      case Grade.aMinus: return 'A-';
      case Grade.bPlus: return 'B+';
      case Grade.b: return 'B';
      case Grade.cPlus: return 'C+';
      case Grade.c: return 'C';
      case Grade.d: return 'D';
      case Grade.f: return 'F';
    }
  }

  double get points {
    switch (this) {
      case Grade.aPlus: return 4.00;
      case Grade.a: return 3.85;
      case Grade.aMinus: return 3.70;
      case Grade.bPlus: return 3.30;
      case Grade.b: return 3.00;
      case Grade.cPlus: return 2.70;
      case Grade.c: return 2.30;
      case Grade.d: return 2.00;
      case Grade.f: return 0.00;
    }
  }

  static Grade fromPercentage(double percentage) {
    if (percentage < 0 || percentage > 100) {
      throw ArgumentError('Percentage must be between 0 and 100.');
    }

    if (percentage >= 95) return Grade.aPlus;
    if (percentage >= 90) return Grade.a;
    if (percentage >= 85) return Grade.aMinus;
    if (percentage >= 80) return Grade.bPlus;
    if (percentage >= 75) return Grade.b;
    if (percentage >= 70) return Grade.cPlus;
    if (percentage >= 65) return Grade.c;
    if (percentage >= 60) return Grade.d;
    return Grade.f;
  }
}

enum CourseType {
  newCourse,
  improvement,
  failedRetake,
}

class CourseInput {
  final String name;
  final int creditHours;
  final Grade grade;
  final CourseType type;
  final double? previousGradePoint;

  const CourseInput({
    required this.name,
    required this.creditHours,
    required this.grade,
    this.type = CourseType.newCourse,
    this.previousGradePoint,
  });
}

class AcademicSummary {
  final double semesterGpa;
  final double cumulativeGpa;
  final int semesterHours;
  final int cumulativeGpaHours;
  final int semesterEarnedHours;
  final double cumulativeQualityPoints;

  const AcademicSummary({
    required this.semesterGpa,
    required this.cumulativeGpa,
    required this.semesterHours,
    required this.cumulativeGpaHours,
    required this.semesterEarnedHours,
    required this.cumulativeQualityPoints,
  });
}

class GpaEngine {
  static const double retakeMaximumPoints = 3.30;
  static const double passingPoints = 2.00;

  static double _effectivePoints(CourseInput course) {
    if (course.type == CourseType.failedRetake) {
      return course.grade.points > retakeMaximumPoints
          ? retakeMaximumPoints
          : course.grade.points;
    }
    return course.grade.points;
  }

  static AcademicSummary calculate({
    required double oldCumulativeGpa,
    required int oldGpaHours,
    required List<CourseInput> courses,
  }) {
    if (oldCumulativeGpa < 0 || oldCumulativeGpa > 4) {
      throw ArgumentError('Old GPA must be between 0 and 4.');
    }

    if (oldGpaHours < 0) {
      throw ArgumentError('GPA hours cannot be negative.');
    }

    double oldQualityPoints = oldCumulativeGpa * oldGpaHours;
    double newQualityPoints = oldQualityPoints;

    int newGpaHours = oldGpaHours;
    int semesterHours = 0;
    int semesterEarnedHours = 0;
    double semesterQualityPoints = 0;

    for (final course in courses) {
      if (course.creditHours <= 0) {
        throw ArgumentError('Course hours must be greater than zero.');
      }

      final gradePoints = _effectivePoints(course);
      final weightedPoints = gradePoints * course.creditHours;

      semesterHours += course.creditHours;
      semesterQualityPoints += weightedPoints;

      if (gradePoints >= passingPoints) {
        semesterEarnedHours += course.creditHours;
      }

      switch (course.type) {
        case CourseType.newCourse:
          newQualityPoints += weightedPoints;
          newGpaHours += course.creditHours;
          break;

        case CourseType.improvement:
          final previous = course.previousGradePoint;

          if (previous == null || previous < 0 || previous > 4) {
            throw ArgumentError(
              'A valid previous grade point is required for improvement.',
            );
          }

          final improvement = gradePoints > previous
              ? gradePoints - previous
              : 0.0;

          newQualityPoints += improvement * course.creditHours;
          break;

        case CourseType.failedRetake:
          // The previous F already exists in the old GPA.
          // Replace its zero points without adding its hours again.
          newQualityPoints += weightedPoints;
          break;
      }
    }

    final semesterGpa = semesterHours == 0
        ? 0.0
        : semesterQualityPoints / semesterHours;

    final cumulativeHours = newGpaHours;
    final cumulativeGpa = cumulativeHours == 0
        ? 0.0
        : newQualityPoints / cumulativeHours;

    return AcademicSummary(
      semesterGpa: semesterGpa,
      cumulativeGpa: cumulativeGpa,
      semesterHours: semesterHours,
      cumulativeGpaHours: cumulativeHours,
      semesterEarnedHours: semesterEarnedHours,
      cumulativeQualityPoints: newQualityPoints,
    );
  }
}
