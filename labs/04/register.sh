#!/bin/dash
# Register Week 4, including downloadable starter files and public tests.
set -eu
week=04
labs_dir=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
. "$labs_dir/register-common.sh"

activity lab04_digits digits.c
test_case two_digits '2\n' '3.1\n'
test_case five_digits '5\n' '3.1415\n'
test_case all_digits '10\n' '3.141592653\n'

activity lab04_array_stats array_stats.c
test_case mixed '5\n4 -2 7 0 3\n' 'Minimum: -2\nMaximum: 7\n'
test_case one_number '1\n-9\n' 'Minimum: -9\nMaximum: -9\n'
test_case all_negative '4\n-8 -2 -12 -3\n' 'Minimum: -12\nMaximum: -2\n'
test_case duplicates '3\n6 6 6\n' 'Minimum: 6\nMaximum: 6\n'
# Exercise the full capacity as well as the first few indices.
numbers=''
i=1
while [ "$i" -le 100 ]; do numbers="$numbers $i"; i=$((i + 1)); done
test_case full_array "100\n$numbers\n" 'Minimum: 1\nMaximum: 100\n'

activity lab04_points points.c
test_case two_points '2\n1 2\n3 4\n' '1: (1, 2)\n2: (3, 4)\n'
test_case one_point '1\n0 0\n' '1: (0, 0)\n'
test_case negative '3\n-2 7\n5 -9\n-1 -1\n' '1: (-2, 7)\n2: (5, -9)\n3: (-1, -1)\n'

activity lab04_grid_totals grid_totals.c
test_case rectangle '2 3\n1 2 3\n4 5 6\n' 'Row 1: 6\nRow 2: 15\nTotal: 21\n'
test_case one_cell '1 1\n-7\n' 'Row 1: -7\nTotal: -7\n'
test_case one_column '3 1\n4\n-4\n0\n' 'Row 1: 4\nRow 2: -4\nRow 3: 0\nTotal: 0\n'
test_case one_row '1 4\n2 -3 0 8\n' 'Row 1: 7\nTotal: 7\n'
numbers=''
i=0
while [ "$i" -lt 100 ]; do numbers="$numbers 1"; i=$((i + 1)); done
test_case full_grid "10 10\n$numbers\n" 'Row 1: 10\nRow 2: 10\nRow 3: 10\nRow 4: 10\nRow 5: 10\nRow 6: 10\nRow 7: 10\nRow 8: 10\nRow 9: 10\nRow 10: 10\nTotal: 100\n'

activity lab04_debug_reverse debug_reverse.c
test_case several '4\n8 3 -1 5\n' '5\n-1\n3\n8\n'
test_case one_number '1\n42\n' '42\n'
test_case repeated '3\n0 0 0\n' '0\n0\n0\n'

activity lab04_array_search array_search.c
test_case repeated_target '6\n4 7 4 -2 4 9\n4\n' 'Occurrences: 3\nFirst index: 0\n'
test_case absent '3\n1 2 3\n8\n' 'Occurrences: 0\nFirst index: -1\n'
test_case last_index '4\n9 8 7 -2\n-2\n' 'Occurrences: 1\nFirst index: 3\n'
test_case single '1\n0\n0\n' 'Occurrences: 1\nFirst index: 0\n'

activity lab04_savings savings.c
test_case growing '100 20\n10 20 30 40 50 60 70 80 90 100 110 120\n5 10 15 20 25 30 35 40 45 50 55 60\n' 'Deposits: 780\nSpending: 390\nBalance: 490\nGoal met: 9\n'
test_case exact_goal '0 15\n20 20 20 20 20 20 20 20 20 20 20 20\n5 5 5 5 5 5 5 5 5 5 5 5\n' 'Deposits: 240\nSpending: 60\nBalance: 180\nGoal met: 12\n'
test_case no_activity '0 1\n0 0 0 0 0 0 0 0 0 0 0 0\n0 0 0 0 0 0 0 0 0 0 0 0\n' 'Deposits: 0\nSpending: 0\nBalance: 0\nGoal met: 0\n'
test_case overspending '5 10\n1 1 1 1 1 1 1 1 1 1 1 1\n2 2 2 2 2 2 2 2 2 2 2 2\n' 'Deposits: 12\nSpending: 24\nBalance: -7\nGoal met: 0\n'

activity lab04_transpose transpose.c
test_case rectangle '2 3\n1 2 3\n4 5 6\n' '1 4\n2 5\n3 6\n'
test_case one_row '1 4\n2 -3 0 8\n' '2\n-3\n0\n8\n'
test_case one_column '3 1\n5\n-1\n7\n' '5 -1 7\n'
test_case one_cell '1 1\n0\n' '0\n'
test_case square '3 3\n1 2 3\n4 5 6\n7 8 9\n' '1 4 7\n2 5 8\n3 6 9\n'
