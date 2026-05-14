// ============================================================
// Dart Basics (Part 2) - Assignment
// Topic: Basic Object-Oriented Programming (Class & Object)
// Run with: dart run bin/oop.dart
// ============================================================

/// One row of the grading rubric: students with [averageMarks] greater
/// than or equal to [threshold] earn [label].
///
/// Pulling the rubric out of `if/else` and into a data table makes
/// adding or editing grade boundaries a one-line change and removes
/// the risk of a stray cascading-condition bug.
class _GradeBand {
  final num threshold;
  final String label;
  const _GradeBand(this.threshold, this.label);
}

/// Grading rubric, ordered from highest threshold to lowest. The first
/// band whose [_GradeBand.threshold] is met wins. Anything below the
/// last band falls through to [_failingGrade].
const List<_GradeBand> _gradeBands = [
  _GradeBand(90, 'A+'),
  _GradeBand(75, 'A'),
  _GradeBand(60, 'B'),
  _GradeBand(40, 'C'),
];

const String _failingGrade = 'F';

/// A `Student` — a blueprint that bundles data (name, roll number,
/// subject marks) and derived behaviour (total, average, grade) into a
/// single immutable value.
class Student {
  /// Student's display name.
  final String name;

  /// Roll number assigned by the institution.
  final int rollNo;

  /// Defensively-copied, unmodifiable list of subject marks.
  ///
  /// Storing an unmodifiable copy means later mutations of the
  /// caller's original list cannot leak into this [Student] — a
  /// defensive-copy idiom that prevents "spooky action at a distance".
  final List<int> marks;

  /// Builds a [Student] from named, required arguments. The supplied
  /// [marks] list is wrapped with [List.unmodifiable] before being
  /// stored.
  Student({required this.name, required this.rollNo, required List<int> marks})
    : marks = List.unmodifiable(marks);

  /// Sum of every subject mark. Returns `0` for an empty list — the
  /// fold seed handles the edge case without a special branch.
  int get totalMarks => marks.fold<int>(0, (sum, m) => sum + m);

  /// Average across all subjects, or `0.0` for an empty list.
  ///
  /// Returning `0.0` (rather than `NaN` from a `0 / 0` division) keeps
  /// the API ergonomic: callers can format the result without a
  /// special case.
  double averageMarks() => marks.isEmpty ? 0.0 : totalMarks / marks.length;

  /// Letter grade derived from [averageMarks] using [_gradeBands].
  /// Anything below the lowest band is reported as [_failingGrade].
  String grade() {
    final avg = averageMarks();
    for (final band in _gradeBands) {
      if (avg >= band.threshold) return band.label;
    }
    return _failingGrade;
  }

  /// Multi-line, human-readable report card.
  ///
  /// Overriding [toString] (instead of inventing a `displayInfo()`)
  /// keeps the model decoupled from any particular output channel:
  /// `print(student)`, string interpolation, logging, and test
  /// assertions all converge on the same representation.
  @override
  String toString() {
    return '-------------------------------\n'
        'Name      : $name\n'
        'Roll No.  : $rollNo\n'
        'Marks     : $marks\n'
        'Total     : $totalMarks\n'
        'Average   : ${averageMarks().toStringAsFixed(2)}\n'
        'Grade     : ${grade()}';
  }
}

void main() {
  print('=== Student Report Generator ===\n');

  // Each call to the constructor yields a new, independent Student.
  final students = <Student>[
    Student(name: 'Aniket', rollNo: 101, marks: [88, 92, 79, 85, 90]),
    Student(name: 'Riya', rollNo: 102, marks: [95, 91, 98, 89, 94]),
    Student(name: 'Karan', rollNo: 103, marks: [55, 48, 60, 52, 45]),
  ];

  // print() implicitly calls toString() on each Student.
  for (final student in students) {
    print(student);
  }

  print('-------------------------------');

  // `reduce` expresses "fold a list down to its single best element"
  // more clearly than a manual scan with a mutable `topper` variable.
  final topper = students.reduce(
    (a, b) => a.totalMarks >= b.totalMarks ? a : b,
  );
  print('\nClass topper (by total marks):');
  print('${topper.name} with ${topper.totalMarks} marks (${topper.grade()})');
}
