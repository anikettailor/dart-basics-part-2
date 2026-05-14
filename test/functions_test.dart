import 'package:test/test.dart';

import '../bin/functions.dart';

void main() {
  group('add', () {
    test('returns the sum of two positive integers', () {
      expect(add(5, 7), 12);
    });

    test('handles negative operands', () {
      expect(add(-4, 10), 6);
      expect(add(-3, -8), -11);
    });

    test('zero is the additive identity', () {
      expect(add(0, 0), 0);
      expect(add(0, 99), 99);
    });
  });

  group('square', () {
    test('squares a positive integer', () {
      expect(square(9), 81);
    });

    test('square of a negative is positive', () {
      expect(square(-6), 36);
    });

    test('square of zero is zero', () {
      expect(square(0), 0);
    });
  });

  group('greet', () {
    test('uses default name when called without argument', () {
      expect(greet(), 'Hello, Guest! Welcome to Dart.');
    });

    test('uses the supplied name', () {
      expect(greet(name: 'Aniket'), 'Hello, Aniket! Welcome to Dart.');
    });
  });

  group('power', () {
    test('default exponent is 2', () {
      expect(power(3), 9.0);
    });

    test('computes base^exponent for explicit positive exponent', () {
      expect(power(2, 5), 32.0);
      expect(power(10, 3), 1000.0);
    });

    test('any base to the 0th power is 1.0', () {
      expect(power(7, 0), 1.0);
      expect(power(0, 0), 1.0);
    });

    test('throws ArgumentError when exponent is negative', () {
      expect(() => power(2, -1), throwsArgumentError);
      expect(() => power(5, -10), throwsArgumentError);
    });
  });

  group('findMinMax', () {
    test('returns min and max for a list of mixed values', () {
      final (min, max) = findMinMax([42, 7, 19, 88, 3, 56]);
      expect(min, 3);
      expect(max, 88);
    });

    test('handles a single-element list', () {
      final (min, max) = findMinMax([17]);
      expect(min, 17);
      expect(max, 17);
    });

    test('handles all-equal values', () {
      final (min, max) = findMinMax([5, 5, 5, 5]);
      expect(min, 5);
      expect(max, 5);
    });

    test('throws ArgumentError on an empty list', () {
      expect(() => findMinMax([]), throwsArgumentError);
    });
  });
}
