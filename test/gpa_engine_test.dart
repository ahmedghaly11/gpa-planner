import 'package:flutter_test/flutter_test.dart';
import 'package:gpa_planner/gpa_engine.dart';

void main() {
  group('Grade conversion', () {
    test('Percentage converts to correct grade points', () {
      expect(GradeDetails.fromPercentage(97).points, 4.00);
      expect(GradeDetails.fromPercentage(92).points, 3.85);
      expect(GradeDetails.fromPercentage(87).points, 3.70);
      expect(GradeDetails.fromPercentage(82).points, 3.30);
      expect(GradeDetails.fromPercentage(60).points, 2.00);
      expect(GradeDetails.fromPercentage(59).points, 0.00);
    });

    test('Invalid percentage is rejected', () {
      expect(
        () => GradeDetails.fromPercentage(105),
        throwsArgumentError,
      );
    });
  });

  group('GPA calculations', () {
    test('New course increases GPA hours', () {
      final result = GpaEngine.calculate(
        oldCumulativeGpa: 3.0,
        oldGpaHours: 30,
        courses: [
          CourseInput(
            name: 'Mathematics',
            creditHours: 3,
            grade: Grade.a,
          ),
        ],
      );

      expect(result.cumulativeGpaHours, 33);
      expect(result.cumulativeGpa, closeTo(101.55 / 33, 0.0001));
    });

    test('Improvement replaces old points without repeating hours', () {
      final result = GpaEngine.calculate(
        oldCumulativeGpa: 3.0,
        oldGpaHours: 30,
        courses: [
          CourseInput(
            name: 'Physics',
            creditHours: 3,
            grade: Grade.bPlus,
            type: CourseType.improvement,
            previousGradePoint: 2.30,
          ),
        ],
      );

      expect(result.cumulativeGpaHours, 30);
      expect(result.cumulativeGpa, closeTo(3.10, 0.0001));
    });

    test('Lower improvement does not reduce cumulative GPA', () {
      final result = GpaEngine.calculate(
        oldCumulativeGpa: 3.0,
        oldGpaHours: 30,
        courses: [
          CourseInput(
            name: 'Physics',
            creditHours: 3,
            grade: Grade.c,
            type: CourseType.improvement,
            previousGradePoint: 3.30,
          ),
        ],
      );

      expect(result.cumulativeGpa, closeTo(3.0, 0.0001));
      expect(result.cumulativeGpaHours, 30);
    });

    test('Failed retake is capped at B+ without repeating hours', () {
      final result = GpaEngine.calculate(
        oldCumulativeGpa: 3.0,
        oldGpaHours: 30,
        courses: [
          CourseInput(
            name: 'Circuit Theory',
            creditHours: 3,
            grade: Grade.aPlus,
            type: CourseType.failedRetake,
          ),
        ],
      );

      expect(result.cumulativeGpaHours, 30);
      expect(result.cumulativeGpa, closeTo(3.33, 0.0001));
    });
  });
}
