# Programming fundamentals

Learn C by writing, testing and improving small programs. Work through the
labs in order, use the examples to check your output, and submit from your
own YIA Linux account.

<div class="lab-cards">
<a class="lab-card" href="../labs/01/README.md"><span>LAB 01</span><h2>Your first C program</h2><p>Find your way around the terminal, compile a program and make your first submission.</p><strong>Terminal · Compiling · Submitting</strong></a>
<a class="lab-card" href="../labs/02/README.md"><span>LAB 02</span><h2>Input and decisions</h2><p>Read values, calculate results and choose what happens next.</p><strong>Input · Arithmetic · Conditions</strong></a>
<a class="lab-card" href="../labs/03/README.md"><span>LAB 03</span><h2>Loops and patterns</h2><p>Repeat actions with while loops and combine loops to draw patterns.</p><strong>While loops · Nested loops</strong></a>
<a class="lab-card featured" href="../labs/04/README.md"><span>LAB 04</span><h2>Arrays and functions</h2><p>Store sequences, build reusable functions and work with two-dimensional grids.</p><strong>Arrays · Structs · Functions · 2D arrays</strong></a>
</div>

## Your lab workflow

Use a separate directory for each lab. Week 4 includes starter files you can
fetch directly on the server:

```sh
C101 fetch lab04_grid_totals
dcc -Werror grid_totals.c -o grid_totals
./grid_totals
C101 autotest lab04_grid_totals
C101 give lab04_grid_totals grid_totals.c
```

Read the full exercise before coding. Compare your output with the examples,
then run autotest. A submission receipt confirms your work was saved; it
does not mean every test passed. You can improve your program and submit
again. C101 keeps each version.

## Reading an autotest failure

A difference shows your output with `-` and the expected output with `+`.
The `@@` line identifies the affected lines. Check spelling, spaces and
line endings, as well as your calculations.

```text
Test rectangle - failed
  Your stdout differs from the expected output.
  Differences (- your output, + expected output):
  @@ -1,3 +1,3 @@
   Row 1: 6
  -Row 2: 6
  +Row 2: 15
   Total: 21
** 4 tests passed, 1 tests failed **
```

If compilation fails, start with the first compiler error. Ask your tutor
when you need help understanding a diagnostic or tracing a loop.
