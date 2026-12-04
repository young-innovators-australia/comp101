#!/bin/dash
# Export Weeks 1-3 by default; add --through-week 4 to include the last lab.
set -eu
course_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
exec C101 admin reports --catalog "$course_dir/labs/catalog.csv" --through-week 3 "$@"
