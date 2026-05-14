// ============================================================
// Dart Basics (Part 2) - Assignment
// Topic: Collections — Lists, Sets, and Maps
// Run with: dart run bin/collections.dart
// ============================================================

void main() {
  _listDemo();
  _setDemo();
  _mapDemo();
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

/// LIST — an ordered collection that allows duplicates.
///
/// Demonstrates `add`, `remove`, `indexOf`, iteration, and the
/// higher-order trio `map` / `where` / `fold`.
void _listDemo() {
  _section('LIST DEMO', leadingBlank: false);

  final fruits = <String>['Apple', 'Banana', 'Mango'];
  print('Initial list : $fruits');

  fruits.add('Orange'); // append at the end
  print('After add()  : $fruits');

  fruits.remove('Banana'); // removes the FIRST matching element
  print('After remove : $fruits');

  // indexOf() returns the position of an item, or -1 if absent.
  print('Index of Mango: ${fruits.indexOf('Mango')}');

  print('Iterating fruits:');
  for (final fruit in fruits) {
    print('  - $fruit');
  }

  // Higher-order operations on a numeric list:
  //   map()   -> transform each element
  //   where() -> filter elements by a predicate
  //   fold()  -> reduce to a single value starting from an identity seed.
  // We prefer fold over reduce when the operation has an identity
  // element — fold handles empty lists safely, reduce throws.
  final numbers = <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  final squared = numbers.map((n) => n * n).toList();
  final evens = numbers.where((n) => n.isEven).toList();
  final sum = numbers.fold<int>(0, (a, b) => a + b);

  print('\nNumbers : $numbers');
  print('Squared : $squared');
  print('Evens   : $evens');
  print('Sum     : $sum');
}

/// SET — an unordered collection of UNIQUE items.
///
/// Demonstrates automatic de-duplication and the three classical
/// set-theory operations: union, intersection, and difference.
void _setDemo() {
  _section('SET DEMO');

  final setA = <int>{1, 2, 3, 4, 5};
  setA.add(3); // ignored — already present, Set de-duplicates
  print('Set A: $setA');

  final setB = <int>{4, 5, 6, 7, 8};
  print('Set B: $setB');

  print('Union        (A ∪ B): ${setA.union(setB)}');
  print('Intersection (A ∩ B): ${setA.intersection(setB)}');
  print('Difference   (A − B): ${setA.difference(setB)}');
}

/// MAP — a collection of key/value pairs (like a dictionary).
///
/// Demonstrates insertion, update, key/value views, membership
/// testing, and `forEach` iteration.
void _mapDemo() {
  _section('MAP DEMO');

  final marks = <String, int>{'Aniket': 88, 'Riya': 92, 'Karan': 75};
  print('Initial map: $marks');

  marks['Sneha'] = 81; // insert a new entry
  print('After adding Sneha: $marks');

  marks['Karan'] = 80; // update an existing entry
  print('After updating Karan: $marks');

  print('All names : ${marks.keys.toList()}');
  print('All marks : ${marks.values.toList()}');

  // containsKey() guards against silently returning null for a miss.
  if (marks.containsKey('Aniket')) {
    print('Aniket scored ${marks['Aniket']}');
  }

  print('\nReport card:');
  marks.forEach((name, score) => print('  $name => $score'));
}
