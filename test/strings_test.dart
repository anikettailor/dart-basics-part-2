import 'package:test/test.dart';

import '../bin/strings.dart';

void main() {
  group('reverseString', () {
    test('reverses a simple ASCII word', () {
      expect(reverseString('Dart'), 'traD');
    });

    test('reversing twice yields the original (ASCII)', () {
      const input = 'Hello, World!';
      expect(reverseString(reverseString(input)), input);
    });

    test('an empty string reverses to itself', () {
      expect(reverseString(''), '');
    });

    test('a single character reverses to itself', () {
      expect(reverseString('x'), 'x');
    });

    test('a palindrome reverses to itself', () {
      expect(reverseString('racecar'), 'racecar');
    });

    test('preserves embedded whitespace and punctuation', () {
      expect(reverseString('a b c!'), '!c b a');
    });
  });

  group('countWords', () {
    test('counts words separated by single spaces', () {
      expect(countWords('Dart makes building apps fast and fun.'), 7);
    });

    test('treats runs of whitespace as a single delimiter', () {
      expect(countWords('one   two\t\tthree\nfour'), 4);
    });

    test('ignores leading and trailing whitespace', () {
      expect(countWords('   hello world   '), 2);
    });

    test('returns 0 for an empty string', () {
      expect(countWords(''), 0);
    });

    test('returns 0 for a whitespace-only string', () {
      expect(countWords('   \t  \n  '), 0);
    });

    test('counts a single word', () {
      expect(countWords('Dart'), 1);
    });
  });
}
