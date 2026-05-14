import 'package:test/test.dart';

import '../bin/oop.dart';

void main() {
  group('Student.totalMarks', () {
    test('sums all subject marks', () {
      final s = Student(name: 'X', rollNo: 1, marks: [10, 20, 30]);
      expect(s.totalMarks, 60);
    });

    test('is 0 for an empty marks list', () {
      final s = Student(name: 'X', rollNo: 1, marks: []);
      expect(s.totalMarks, 0);
    });
  });

  group('Student.averageMarks', () {
    test('returns sum / count', () {
      final s = Student(name: 'X', rollNo: 1, marks: [80, 90]);
      expect(s.averageMarks(), 85.0);
    });

    test('returns 0.0 (not NaN) for an empty marks list', () {
      final s = Student(name: 'X', rollNo: 1, marks: []);
      expect(s.averageMarks(), 0.0);
    });
  });

  group('Student.grade', () {
    Student withAverage(int mark) =>
        Student(name: 'X', rollNo: 1, marks: [mark]);

    test('A+ at and above 90', () {
      expect(withAverage(90).grade(), 'A+');
      expect(withAverage(100).grade(), 'A+');
    });

    test('A in [75, 90)', () {
      expect(withAverage(75).grade(), 'A');
      expect(withAverage(89).grade(), 'A');
    });

    test('B in [60, 75)', () {
      expect(withAverage(60).grade(), 'B');
      expect(withAverage(74).grade(), 'B');
    });

    test('C in [40, 60)', () {
      expect(withAverage(40).grade(), 'C');
      expect(withAverage(59).grade(), 'C');
    });

    test('F below 40', () {
      expect(withAverage(39).grade(), 'F');
      expect(withAverage(0).grade(), 'F');
    });
  });

  group('Student defensive copy', () {
    test('mutating the source list after construction does not affect the Student', () {
      final source = [80, 90];
      final s = Student(name: 'X', rollNo: 1, marks: source);
      source.add(50);
      expect(s.marks.length, 2);
      expect(s.totalMarks, 170);
    });

    test('Student.marks is unmodifiable', () {
      final s = Student(name: 'X', rollNo: 1, marks: [80, 90]);
      expect(() => s.marks.add(100), throwsUnsupportedError);
    });
  });

  group('Student.toString', () {
    test('includes name, roll number, total, average, and grade', () {
      final s = Student(name: 'Aniket', rollNo: 101, marks: [80, 90]);
      final out = s.toString();
      expect(out, contains('Aniket'));
      expect(out, contains('101'));
      expect(out, contains('170'));
      expect(out, contains('85.00'));
      expect(out, contains('A'));
    });
  });
}
