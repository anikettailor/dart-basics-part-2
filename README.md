# Dart Basics — Part 2

Submission for the **Dart Basics (Part 2)** assignment.

This repository contains four small, well-documented Dart command-line
programs that demonstrate advanced Dart concepts, plus a `test/` suite
that proves each program behaves correctly.

## Topics covered

- **User-defined functions** — positional, named, and optional parameters; arrow functions; records for multiple return values.
- **Collections** — `List`, `Set`, and `Map` with their idiomatic operations (`map`, `where`, `fold`, `union`, `intersection`, `difference`, etc.).
- **String manipulation** — interpolation, case conversion, search/replace/trim, substring, split, reverse, word count.
- **Object-oriented programming** — a `Student` class with immutable fields, a defensive-copy constructor, getters, methods, and a `toString` override.

## Project structure

```
dartbasicspart2/
├── bin/
│   ├── functions.dart      # User-defined functions demo
│   ├── collections.dart    # List / Set / Map demo
│   ├── strings.dart        # String manipulation demo
│   └── oop.dart            # Student class demo
├── lib/
│   └── dartbasicspart2.dart
├── test/
│   ├── functions_test.dart # Unit tests for functions.dart
│   ├── oop_test.dart       # Unit tests for oop.dart
│   ├── strings_test.dart   # Unit tests for strings.dart helpers
│   └── dartbasicspart2_test.dart
├── screenshots/            # Output screenshots (see below)
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## How to run

From the `dartbasicspart2/` folder:

```powershell
dart pub get                  # one-time: fetch dependencies
dart run bin/functions.dart
dart run bin/collections.dart
dart run bin/strings.dart
dart run bin/oop.dart
```

To run all unit tests:

```powershell
dart test
```

To check for any analyzer warnings or errors:

```powershell
dart analyze
```

## Sample output

### `dart run bin/functions.dart`

```text
=== User-Defined Functions Demo ===

add(5, 7)            => 12
square(9)            => 81
--------------------------------------------------
Hello, Guest! Welcome to Dart.
Hello, Aniket! Welcome to Dart.
--------------------------------------------------
power(3)             => 9.0
power(2, 5)          => 32.0
--------------------------------------------------
Numbers: [42, 7, 19, 88, 3, 56]
Min = 3, Max = 88
```

![functions.dart output](screenshots/01-functions.png)

### `dart run bin/collections.dart`

```text
=== LIST DEMO ===
Initial list : [Apple, Banana, Mango]
After add()  : [Apple, Banana, Mango, Orange]
After remove : [Apple, Mango, Orange]
Index of Mango: 1
Iterating fruits:
  - Apple
  - Mango
  - Orange

Numbers : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
Squared : [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]
Evens   : [2, 4, 6, 8, 10]
Sum     : 55

=== SET DEMO ===
Set A: {1, 2, 3, 4, 5}
Set B: {4, 5, 6, 7, 8}
Union        (A ∪ B): {1, 2, 3, 4, 5, 6, 7, 8}
Intersection (A ∩ B): {4, 5}
Difference   (A − B): {1, 2, 3}

=== MAP DEMO ===
Initial map: {Aniket: 88, Riya: 92, Karan: 75}
After adding Sneha: {Aniket: 88, Riya: 92, Karan: 75, Sneha: 81}
After updating Karan: {Aniket: 88, Riya: 92, Karan: 80, Sneha: 81}
All names : [Aniket, Riya, Karan, Sneha]
All marks : [88, 92, 80, 81]
Aniket scored 88

Report card:
  Aniket => 88
  Riya => 92
  Karan => 80
  Sneha => 81
```

![collections.dart output](screenshots/02-collections.png)

### `dart run bin/strings.dart`

```text
=== Interpolation ===
My name is Aniket and I am 21 years old.
Next year I will be 22.

=== Case Conversion ===
Original   : Learning Dart is Fun!
Uppercase  : LEARNING DART IS FUN!
Lowercase  : learning dart is fun!

=== Search / Replace / Trim ===
Original     : "   Dart is a modern programming language.   "
Trimmed      : "Dart is a modern programming language."
Contains "modern"? true
Replaced     : "Dart is a powerful programming language."

=== Substring & Length ===
Word          : Programming
Length        : 11
First 4 chars : Prog
From index 4  : ramming

=== Split ===
CSV    : red,green,blue,yellow
Split  : [red, green, blue, yellow]

=== Reverse ===
"Dart" reversed is "traD"

=== Word Count ===
Sentence  : "Dart makes building apps fast and fun."
Word count: 7
```

![strings.dart output](screenshots/03-strings.png)

### `dart run bin/oop.dart`

```text
=== Student Report Generator ===

-------------------------------
Name      : Aniket
Roll No.  : 101
Marks     : [88, 92, 79, 85, 90]
Total     : 434
Average   : 86.80
Grade     : A
-------------------------------
Name      : Riya
Roll No.  : 102
Marks     : [95, 91, 98, 89, 94]
Total     : 467
Average   : 93.40
Grade     : A+
-------------------------------
Name      : Karan
Roll No.  : 103
Marks     : [55, 48, 60, 52, 45]
Total     : 260
Average   : 52.00
Grade     : C
-------------------------------

Class topper (by total marks):
Riya with 467 marks (A+)
```

![oop.dart output](screenshots/04-oop.png)

### `dart test`

```text
00:04 +41: All tests passed!
```

![dart test output](screenshots/05-tests.png)

## Quality checks

- `dart analyze` → **No issues found**
- `dart test` → **41 / 41 tests passed**

## Author

Aniket — Dart Basics (Part 2) submission.

