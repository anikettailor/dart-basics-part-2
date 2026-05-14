// ============================================================
// Dart Basics (Part 2) - Assignment
// Topic: User-defined Functions (parameters & return types)
// Run with: dart run bin/functions.dart
// ============================================================

/// Returns the sum of [a] and [b].
///
/// Demonstrates a plain function with positional parameters and an
/// explicit return type.
int add(int a, int b) => a + b;

/// Returns the square of [n] (i.e. `n * n`).
///
/// Demonstrates Dart's arrow (fat-arrow) shorthand for single-expression
/// functions.
int square(int n) => n * n;

/// Returns a friendly greeting addressed to [name].
///
/// [name] is a NAMED parameter with a default of `'Guest'`, so callers
/// may invoke `greet()` or `greet(name: 'Aniket')`.
String greet({String name = 'Guest'}) => 'Hello, $name! Welcome to Dart.';

/// Returns [base] raised to the power of [exponent].
///
/// [exponent] is an OPTIONAL POSITIONAL parameter and defaults to `2`,
/// so `power(3)` evaluates to `9.0`. A negative [exponent] is rejected
/// with [ArgumentError] — the assignment scope is non-negative integer
/// powers, so we fail fast rather than silently producing a fraction.
///
/// Implementation: exponentiation by squaring. This runs in
/// `O(log exponent)` multiplications instead of the naive `O(exponent)`
/// loop, which is the standard textbook optimisation for integer
/// powers and costs nothing in readability once the loop is named.
double power(double base, [int exponent = 2]) {
  if (exponent < 0) {
    throw ArgumentError.value(exponent, 'exponent', 'must be non-negative');
  }
  double result = 1;
  double b = base;
  int e = exponent;
  while (e > 0) {
    // If the current bit of the exponent is 1, fold the running base
    // into the result. Then square the base and shift to the next bit.
    if (e.isOdd) result *= b;
    b *= b;
    e >>= 1;
  }
  return result;
}

/// Returns the minimum and maximum values of [numbers] as a record.
///
/// Demonstrates Dart 3 records for returning multiple values without
/// declaring a one-off class. Rejects an empty list explicitly so the
/// caller gets a meaningful [ArgumentError] instead of a confusing
/// `RangeError` from `numbers.first`.
///
/// Single-pass O(n) implementation using `fold` over a `(int, int)`
/// accumulator — equivalent in cost to a manual loop but more
/// idiomatic and free of the duplicated `numbers[0]` initialisation.
(int min, int max) findMinMax(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError.value(numbers, 'numbers', 'must not be empty');
  }
  final seed = (numbers.first, numbers.first);
  return numbers.fold<(int, int)>(
    seed,
    (acc, n) => (n < acc.$1 ? n : acc.$1, n > acc.$2 ? n : acc.$2),
  );
}

/// Prints a horizontal separator line — useful for visually grouping
/// chunks of console output. Demonstrates a `void` function.
void printSeparator() => print('-' * 50);

void main() {
  print('=== User-Defined Functions Demo ===\n');

  print('add(5, 7)            => ${add(5, 7)}');
  print('square(9)            => ${square(9)}');

  printSeparator();

  print(greet());
  print(greet(name: 'Aniket'));

  printSeparator();

  print('power(3)             => ${power(3)}'); // 3^2 = 9
  print('power(2, 5)          => ${power(2, 5)}'); // 2^5 = 32

  printSeparator();

  final numbers = [42, 7, 19, 88, 3, 56];
  final (min, max) = findMinMax(numbers);
  print('Numbers: $numbers');
  print('Min = $min, Max = $max');
}
