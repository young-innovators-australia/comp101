# C101 lab materials

This repository contains the C programming labs for Young Innovators
Australia. Markdown is the source for the student handouts; GitHub Pages
publishes a styled website automatically. The registration scripts are for
tutors who manage activities on the YIA server.

## Students

Start with the [lab index](labs/README.md). Write and compile your programs on
the YIA server using `dcc`. The lab sheets show which `C101 autotest` and
`C101 give` commands to run from your own Linux account.

## Register the labs on YIA

Run these from the course checkout as a C101 staff user. You need a running
C101 service and a system-wide installation of `dcc` and its dependencies,
including Valgrind. The sandbox can see tools under `/usr`, including
`/usr/local/bin`. Update C101 to the runner that supports `dcc` before
registering these labs.

```sh
C101 test
command -v dcc
valgrind --quiet /bin/true
sh labs/01/register.sh
sh labs/02/register.sh
sh labs/03/register.sh
dash labs/04/register.sh
C101 admin summary
```

Register only the weeks you want to make available. You can rerun a script
to fill in missing activities and tests after an interruption. Existing tests
with matching names are kept. To update a test, remove it with
`C101 admin remove-test ACTIVITY TEST`, then rerun the week's script. This
appends the replacement. Use `C101 admin add-test --index N` directly if you
need to preserve its original position.

## Maintain or adapt a lab

- `labs/NN/README.md` specifies filenames, activity IDs, input and output.
- `labs/NN/register.sh` creates the week's activities and lists their public
  test cases. Copy one of these scripts as a starting point for a new lab.
- `labs/register-common.sh` contains the shared C101 registration helpers.
- `labs/compile-and-run.sh` is staged with each test. It compiles the submitted
  C file with `dcc -Werror -fsanitize=valgrind`, then passes test input to
  the executable. Compiler warnings fail the test. C101 compares stdout,
  stderr and exit status. Valgrind mode avoids the large virtual address
  reservation made by AddressSanitizer under the default `dcc` settings.

Keep each activity ID, source filename and example in sync when you edit a
lab. Register it on a test course and submit a sample solution before
announcing it to students. Keep private test cases and student submissions
out of this repository.

C101 itself lives in the separate [course-submission repository](https://github.com/young-innovators-australia/course-submission),
which documents installing the service and building tests for other courses.

## Week 4 server setup

After cloning or pulling both repositories on YIA, update the service first.
Run the installer with sudo, then register activities as your normal staff
Linux account. The service needs Python 3, dash and standard Unix tools;
formal marking also needs Bubblewrap. Install `dcc` and Valgrind system-wide
as described above.

```sh
cd /path/to/course-submission
sudo dash install-server.sh "$(id -un)"
cd /path/to/comp101
dash setup-server.sh
```

The setup script checks the service, compiles and runs a small program using
the same `dcc` flags as the lab tests, checks Valgrind, then registers
only Week 4. Older labs remain available if already registered. To add the
earlier labs, run their individual registration scripts above. Registration
can be rerun without duplicating tests or touching submissions.

Week 4 has eight activities, eight starter files and 32 public tests:
digits of pi, array statistics, struct points, 2D row totals, reverse-array
debugging, array searching, savings analysis and matrix transposition.
Code structure requirements are checked by tutors; output tests do not
enforce use of particular functions, arrays or loop syntax.

After installation, test from a student account with `C101 test`, fetch a
Week 4 exercise, complete it, run autotest and submit. Confirm the receipt
and `C101 summary`. The handouts show the exact commands. For a new server,
also verify the Bubblewrap marking workflow in the service README.

## Generate private student reports

Update the `course-submission` installation first. From this repository, as
a C101 staff user:

```sh
dash generate-reports.sh --roster /private/path/roster.csv \
    --output /private/path/reports-week3
```

The roster is a CSV with `username,name` columns. It includes students with
no submissions and avoids treating tutor accounts as students. The wrapper
defaults to Weeks 1–3; add `--through-week 4` when you want the final week's
work included. The catalog in `labs/catalog.csv` supplies exercise titles,
weeks and core/practice/extension labels, including exercises without any
submissions.

The new output directory contains a printable HTML report for each student,
a class `summary.csv`, exercise-level `progress.csv`, all submission versions
in `submissions.csv`, and a JSON snapshot. Dates are shown in Sydney time.
Older Week 1–3 submissions work with their existing metadata; no file-based
data migration is needed. Public results stay labelled unverified, and missing
submissions are not automatically described as skipped. Keep reports and names
outside the published website. See the service README for the full command.

## Publish the Markdown handouts with GitHub Pages

In the `comp101` repository, choose **Settings → Pages → Build and deployment
→ Source → GitHub Actions** once. Push these changes to `main` or run
**Actions → Publish lab handouts → Run workflow**. The deployment job returns
the live URL. See [GitHub's Pages setup instructions](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

The [workflow](.github/workflows/pages.yml) reads `labs/NN/README.md` and
`web/index.md`, renders them with Python-Markdown, applies the shared layout
and CSS, checks links, and publishes `dist/`. Edit the Markdown and push;
the site rebuilds automatically. Pull requests build and check without
deploying. Relative URLs work under the repository's `/comp101/` prefix
and on a custom domain. The site includes all four lab weeks, exercise
navigation, copy buttons, printable pages and downloadable Week 4 starters.

GitHub Pages serves the handouts. Students run `dcc` and `C101` on YIA.
Only generated pages, assets and student starter files are published.

To preview locally:

```sh
sudo apt install python3-markdown
python3 web/build.py
python3 web/check.py
python3 -m http.server 8000 --directory dist
```

Open `http://localhost:8000/`. The build dependency is only needed for
previewing/building; the generated website needs no Python runtime.
