#!/bin/dash
# Run as an existing C101 staff user after installing the updated service.
set -eu
course_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
if [ "$#" -ne 0 ]; then
    printf 'Usage: dash setup-server.sh\nRun as a C101 staff user.\n' >&2
    exit 2
fi
command -v C101 >/dev/null 2>&1 || { printf 'Install course-submission first.\n' >&2; exit 1; }
command -v dcc >/dev/null 2>&1 || { printf 'Install dcc system-wide first.\n' >&2; exit 1; }
command -v valgrind >/dev/null 2>&1 || { printf 'Install Valgrind first.\n' >&2; exit 1; }
C101 test
valgrind --quiet /bin/true
check_dir=$(mktemp -d)
trap 'rm -rf -- "$check_dir"' 0
trap 'exit 1' HUP INT TERM
printf '#include <stdio.h>\nint main(void) { puts("C101 compiler check"); return 0; }\n' > "$check_dir/check.c"
dcc -Werror -fsanitize=valgrind "$check_dir/check.c" -o "$check_dir/check"
"$check_dir/check" > "$check_dir/actual"
printf 'C101 compiler check\n' > "$check_dir/expected"
cmp -- "$check_dir/actual" "$check_dir/expected"
dash "$course_dir/labs/04/register.sh"
printf '\nWeek 4 registered. Handouts are published separately using GitHub Pages.\n'
