// ============================================================
// Dart Basics (Part 2) - Assignment
// Topic: String Manipulation
// Run with: dart run bin/strings.dart
// ============================================================

/// Returns [input] with its UTF-16 code units in reverse order.
///
/// NOTE: This is the textbook `split('') -> reversed -> join` idiom.
/// It is NOT Unicode-safe for emoji, flags, or characters built from
/// surrogate pairs / combining marks — those will be visually broken.
/// For a Unicode-correct reversal, use the `characters` package:
/// `input.characters.toList().reversed.join()`.
String reverseString(String input) => input.split('').reversed.join();

/// Returns the number of whitespace-delimited words in [input].
///
/// Uses the regex `\s+` (one or more whitespace characters) so any
/// run of spaces, tabs, or newlines counts as a single delimiter.
/// Leading/trailing whitespace is stripped via [String.trim] and
/// any empty tokens are filtered out so they cannot inflate the
/// count.
int countWords(String input) =>
    input.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;

void main() {
  _interpolationDemo();
  _caseConversionDemo();
  _searchReplaceTrimDemo();
  _substringLengthDemo();
  _splitDemo();
  _reverseDemo();
  _wordCountDemo();
}

/// Prints a banner like `=== TITLE ===`.
///
/// [leadingBlank] inserts a blank line above the banner so consecutive
/// sections are visually separated. The first section in a script
/// passes `leadingBlank: false` to avoid an empty leading line.
void _section(String title, {bool leadingBlank = true}) {
  if (leadingBlank) print('');
  print('=== $title ===');
}

/// 1. String INTERPOLATION — embed variables/expressions inside a
///    string literal with `$name` or `${expression}`.
void _interpolationDemo() {
  _section('Interpolation', leadingBlank: false);
  const name = 'Aniket';
  const age = 21;
  print('My name is $name and I am $age years old.');
  print('Next year I will be ${age + 1}.');
}

/// 2. CASE conversion via the built-in `toUpperCase` / `toLowerCase`.
void _caseConversionDemo() {
  _section('Case Conversion');
  const message = 'Learning Dart is Fun!';
  print('Original   : $message');
  print('Uppercase  : ${message.toUpperCase()}');
  print('Lowercase  : ${message.toLowerCase()}');
}

/// 3. SEARCH / REPLACE / TRIM. Strings are immutable in Dart, so each
///    operation returns a brand-new string.
void _searchReplaceTrimDemo() {
  _section('Search / Replace / Trim');
  const sentence = '   Dart is a modern programming language.   ';
  print('Original     : "$sentence"');
  print('Trimmed      : "${sentence.trim()}"');
  print('Contains "modern"? ${sentence.contains('modern')}');

  final replaced = sentence.trim().replaceAll('modern', 'powerful');
  print('Replaced     : "$replaced"');
}

/// 4. SUBSTRING and LENGTH.
void _substringLengthDemo() {
  _section('Substring & Length');
  const word = 'Programming';
  print('Word          : $word');
  print('Length        : ${word.length}');
  print('First 4 chars : ${word.substring(0, 4)}');
  print('From index 4  : ${word.substring(4)}');
}

/// 5. SPLIT a delimited string into a list of values.
void _splitDemo() {
  _section('Split');
  const csv = 'red,green,blue,yellow';
  final colors = csv.split(',');
  print('CSV    : $csv');
  print('Split  : $colors');
}

/// 6. REVERSE a string. See [reverseString] for the Unicode caveat.
void _reverseDemo() {
  _section('Reverse');
  const original = 'Dart';
  print('"$original" reversed is "${reverseString(original)}"');
}

/// 7. WORD COUNT. See [countWords] for the splitting strategy.
void _wordCountDemo() {
  _section('Word Count');
  const paragraph = 'Dart makes building apps fast and fun.';
  print('Sentence  : "$paragraph"');
  print('Word count: ${countWords(paragraph)}');
}
