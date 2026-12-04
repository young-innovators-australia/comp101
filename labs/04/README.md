# Lab 04 · Arrays and functions

Store a sequence of values, pass an array to a function, and use nested loops
to work with a two-dimensional array. This lab builds on the loops in
[Lab 03](../03/README.md). Complete the four core exercises, then use the
practice and extension exercises to build confidence.

## Before you start

```sh
mkdir -p ~/c101/lab04
cd ~/c101/lab04
```

Fetch each starter file using the command under its exercise. You can also
download the linked file. Fetch refuses to overwrite an existing file.
Use `while` loops throughout this lab. All input is valid and supplied in
full. Print exactly the specified output, with no input prompts. End every
output line with a newline.

An array with `length` elements uses indices `0` through `length - 1`.
For a grid, `grid[row][column]` selects one cell. The outer loop usually
chooses the row; the inner loop visits its columns. Reset the column counter
when you start a new row.

Autotests check output and compiler diagnostics. Your tutor will also check
the required use of arrays, functions and `while` loops. Passing output tests
alone does not check these code structure requirements. There is no automatic
style mark for these YIA exercises.

## Quick reference

| Idea | C syntax | Remember |
| --- | --- | --- |
| An array | `int scores[100];` | Capacity is 100; only read elements you have initialised. |
| An element | `scores[i]` | Index zero selects the first value. |
| A grid | `int grid[10][10];` | The first index selects a row, the second a column. |
| A point field | `points[i].x` | Select an array element before accessing its struct field. |
| Function declaration | `int square(int value);` | Put a declaration before the first call. |
| Function call | `int result = square(5);` | The return value can be stored or used in an expression. |

A function can do a small piece of work and return a result:

```c
int square(int value) {
    return value * value;
}
```

A function declared with `void` returns no value; it can still print output.
Function parameters provide the values it works with. Pass the used length
along with an array, because a function cannot infer that length from an
array parameter. Changing array elements inside a function changes the
caller's array too, so leave elements alone when an exercise says read-only.

For each loop, identify its starting index, stopping condition and increment
before writing its body. A grid with 2 rows and 3 columns has valid row
indices `0, 1` and valid column indices `0, 1, 2`.

## 1. Digits of pi

**Core · Arrays and functions**

**File:** [digits.c](starter/digits.c) · **Activity:** `lab04_digits`

```sh
C101 fetch lab04_digits
```

Complete `void print_digits(int count)` in the starter. Its `digits` array
holds the first ten digits of pi. Print the first `count` digits, placing a
decimal point after the first digit. Finish with a newline. Keep `main`
unchanged and use a `while` loop to traverse the supplied array.

The input is one integer, from 2 to 10 inclusive. The count includes the
digit before the decimal point.

**Input**

```text
5
```

**Expected output**

```text
3.1415
```

Also try `2` (output `3.1`) and `10` (output `3.141592653`).

**Hint:** Print the first digit and decimal point, then traverse the remaining
digits. Avoid putting a newline inside the loop.

```sh
dcc -Werror digits.c -o digits
./digits
C101 autotest lab04_digits
C101 give lab04_digits digits.c
```

## 2. Scan and inspect an array

**Core · Reading arrays**

**File:** [array_stats.c](starter/array_stats.c) · **Activity:** `lab04_array_stats`

```sh
C101 fetch lab04_array_stats
```

Read an integer `length` between 1 and 100, then read `length` integers
into an array of size `MAX_SIZE`. Each value is between -1000 and 1000.
Call the supplied `print_minmax` function after filling the array. Do not
change that function or print the results yourself in `main`.

**Input**

```text
5
4 -2 7 0 3
```

**Expected output**

```text
Minimum: -2
Maximum: 7
```

Try a single negative number, an array of equal values, and an array
containing only negative values. `scanf` skips whitespace, so the numbers
can appear on one line or several lines.

**Hint:** The array has room for 100 values, but only its first `length`
elements have been read. Pass the actual length to `print_minmax`.

```sh
dcc -Werror array_stats.c -o array_stats
./array_stats
C101 autotest lab04_array_stats
C101 give lab04_array_stats array_stats.c
```

## 3. Store points of a shape

**Core · Arrays of structs**

**File:** [points.c](starter/points.c) · **Activity:** `lab04_points`

```sh
C101 fetch lab04_points
```

Read a count between 1 and 10, followed by that many pairs of integer
coordinates. Each coordinate is between -1000 and 1000. Store every pair
in an array of `struct point`. Once all points have been read, call the
supplied `print_points` function. Keep the struct and printing function
unchanged.

**Input**

```text
2
1 2
3 4
```

**Expected output**

```text
1: (1, 2)
2: (3, 4)
```

**Hint:** Use `points[i].x` and `points[i].y` to access the two fields of
one point. The array index starts at zero even though printed point numbers
start at one.

```sh
dcc -Werror points.c -o points
./points
C101 autotest lab04_points
C101 give lab04_points points.c
```

## 4. Grid totals

**Core · Two-dimensional arrays**

**File:** [grid_totals.c](starter/grid_totals.c) · **Activity:** `lab04_grid_totals`

```sh
C101 fetch lab04_grid_totals
```

Read a row count and a column count, each from 1 to 10. Then read the
grid's integer values in row order: all columns of row zero, then all
columns of row one, and so on. Each value is between -1000 and 1000.
Store the values in `int grid[MAX_ROWS][MAX_COLS]` before printing results.

Complete `int row_total(int columns, int row[MAX_COLS])` to return the
sum of the first `columns` values in a row. In `main`, call this function
for each row using `row_total(columns, grid[row])`. Print each row's total,
then the total of all cells. Printed row numbers start at one.

**Input**

```text
2 3
1 2 3
4 5 6
```

**Expected output**

```text
Row 1: 6
Row 2: 15
Total: 21
```

Also try a single cell containing `-7`: print `Row 1: -7` then `Total: -7`.
Try a grid with a single column to check that your loops use the right
dimension. Negative values and zero are valid.

**Hint:** Use nested loops to scan the grid. Initialise each sum to zero,
and take care not to carry a previous row's total into the next row.

```sh
dcc -Werror grid_totals.c -o grid_totals
./grid_totals
C101 autotest lab04_grid_totals
C101 give lab04_grid_totals grid_totals.c
```

## 5. Debug a reversed array

**Practice · Debugging array bounds**

**File:** [debug_reverse.c](starter/debug_reverse.c) · **Activity:** `lab04_debug_reverse`

```sh
C101 fetch lab04_debug_reverse
```

The starter is intended to read a length from 1 to 100, read that many
integers, then print them in reverse order, one per line. Values are between
-1000 and 1000. It has indexing bugs in both loops. Fix the program while
keeping its array and two `while` loops.

**Input**

```text
4
8 3 -1 5
```

**Expected output**

```text
5
-1
3
8
```

**Hint:** For length 4, write down the four valid indices before tracing
either loop. Check that index zero is printed and no uninitialised element
is read. The starter is deliberately broken; run `dcc` and read its errors.

```sh
dcc -Werror debug_reverse.c -o debug_reverse
./debug_reverse
C101 autotest lab04_debug_reverse
C101 give lab04_debug_reverse debug_reverse.c
```

## 6. Search an array

**Practice · Searching and return values**

**File:** [array_search.c](starter/array_search.c) · **Activity:** `lab04_array_search`

```sh
C101 fetch lab04_array_search
```

Complete `count_matches` and `first_index`. Keep `main` unchanged. The
program reads a length from 1 to 100, that many integers, and a target
integer. Every value and target is between -1000 and 1000.

`count_matches` returns how many elements equal the target. `first_index`
returns the zero-based index of its first occurrence, or `-1` if it does
not appear. Neither function should change the array.

**Input**

```text
6
4 7 4 -2 4 9
4
```

**Expected output**

```text
Occurrences: 3
First index: 0
```

If the target is absent, the output is `Occurrences: 0` followed by
`First index: -1`. Try a target that appears only in the last element.

**Hint:** Returning immediately is useful when finding the first match,
but would stop you from counting later matches.

```sh
dcc -Werror array_search.c -o array_search
./array_search
C101 autotest lab04_array_search
C101 give lab04_array_search array_search.c
```

## 7. A year of savings

**Practice · Multiple arrays and reusable functions**

**File:** [savings.c](starter/savings.c) · **Activity:** `lab04_savings`

```sh
C101 fetch lab04_savings
```

Complete `sum_values` and `months_met`; keep `main` unchanged. The input
contains a starting balance and a monthly savings goal, then 12 monthly
deposit amounts, then 12 monthly spending amounts. All amounts are whole
dollars. The starting balance is from 0 to 100000, the goal from 1 to 10000,
and each deposit or spending amount from 0 to 10000.

`sum_values` returns the total of a 12-element array. The supplied `main`
calls it for both deposits and spending. `months_met` counts the months
where that month's deposits minus spending is **at least** the goal.
Do not change either array. The final balance may be negative.

**Input**

```text
100 20
10 20 30 40 50 60 70 80 90 100 110 120
5 10 15 20 25 30 35 40 45 50 55 60
```

**Expected output**

```text
Deposits: 780
Spending: 390
Balance: 490
Goal met: 9
```

**Hint:** Compare the two arrays at the same index. A month that meets
the goal exactly must count. Do not compare a running yearly total to
the monthly goal.

```sh
dcc -Werror savings.c -o savings
./savings
C101 autotest lab04_savings
C101 give lab04_savings savings.c
```

## 8. Transpose a grid

**Extension · Two-dimensional indexing**

**File:** [transpose.c](starter/transpose.c) · **Activity:** `lab04_transpose`

```sh
C101 fetch lab04_transpose
```

Read a row count and a column count, each from 1 to 10, followed by
the grid's integers in row order. Values are between -1000 and 1000.
Store the entire input in a 2D array, then print its transpose: each
column of the original becomes a row of the result.

Separate adjacent values with exactly one space. Do not print a space
before the first value or after the last value in a row. Finish each
row with a newline. Print no heading or prompts.

**Input**

```text
2 3
1 2 3
4 5 6
```

**Expected output**

```text
1 4
2 5
3 6
```

The result has 3 rows and 2 columns. Also test a single row and a single
column; a square grid alone may hide a dimension mix-up.

**Hint:** Read in row order, then print in column order. The indices you
use to access the original grid still mean `[original_row][original_column]`.

```sh
dcc -Werror transpose.c -o transpose
./transpose
C101 autotest lab04_transpose
C101 give lab04_transpose transpose.c
```

## Check your understanding

- Why is `i < length` usually correct for an array traversal?
- Why would initialising a maximum to zero fail for an all-negative array?
- How does passing `grid[row]` let a function work with just one row?
- Which counter must be reset in a nested loop, and when?

These original YIA exercises follow the arrays, functions and struct-array
topics in [COMP1511 26T3 Lab 04](https://cgi.cse.unsw.edu.au/~cs1511/26T3/lab/04/questions),
with additional 2D array exercises. Filenames, input formats, tests and
submission commands are specific to YIA; UNSW autotests and marking are not
used here.
