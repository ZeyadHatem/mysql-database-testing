#!/usr/bin/env bash
# ------------------------------------------------------------------
# Runs every SQL test in tests/ against the sakila database.
#
# How a test decides PASS or FAIL (read from the header of each file):
#   -- Expect: no rows   -> PASS if the query returns nothing (no bad data found)
#   -- Expect: error     -> PASS if MySQL refuses the statement (the database protects itself)
#   -- Error: 1452       -> ...and refuses it with this exact error code (refused for the right reason)
#   -- Defect: DEF-xx    -> a failure here is a known, documented defect, not a new problem
#
# Output: a table in the terminal, results/report.md and results/results.csv
# ------------------------------------------------------------------
set -u

DB_HOST="${DB_HOST:-127.0.0.1}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}"
DB_PASSWORD="${DB_PASSWORD:-}"

mysql_run() {
  if [ -n "$DB_PASSWORD" ]; then
    MYSQL_PWD="$DB_PASSWORD" mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" --batch --skip-column-names sakila "$@"
  else
    mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" --batch --skip-column-names sakila "$@"
  fi
}

header() {   # header <file> <field>  ->  value of "-- Field: value"
  grep -m1 "^-- $2:" "$1" | sed "s/^-- $2: *//"
}

# Stop early if we cannot even connect, so a connection problem is never counted as a result
if ! mysql_run -e "SELECT 1" > /dev/null 2>&1; then
  echo "Cannot connect to the sakila database on $DB_HOST:$DB_PORT as $DB_USER"
  exit 2
fi

mkdir -p results
REPORT=results/report.md
CSV=results/results.csv
echo "ID,Title,Type,Expect,Status,Rows found,Defect" > "$CSV"
{
  echo "| ID | Title | Type | Status | Details |"
  echo "|----|-------|------|--------|---------|"
} > "$REPORT"

passed=0; failed=0; known=0

for file in $(find tests -name '*.sql' | sort); do
  id=$(header "$file" ID)
  title=$(header "$file" Title)
  type=$(header "$file" Type)
  expect=$(header "$file" Expect)
  defect=$(header "$file" Defect)
  error_code=$(header "$file" Error | cut -d' ' -f1)

  output=$(mysql_run < "$file" 2>&1)
  exit_code=$?

  if [ "$expect" = "error" ]; then
    actual_code=$(printf "%s" "$output" | grep -o 'ERROR [0-9]*' | head -1 | cut -d' ' -f2)
    if [ $exit_code -eq 0 ]; then ok=no; details="Statement was accepted"
    elif [ -n "$error_code" ] && [ "$actual_code" != "$error_code" ]; then ok=no; details="Rejected with error $actual_code, expected $error_code"
    else ok=yes; details="Rejected with error $actual_code as expected"
    fi
    rows=0
  else
    rows=$(printf "%s" "$output" | grep -c . )
    if [ $exit_code -ne 0 ]; then ok=no; details="SQL error: $(echo "$output" | head -1)"
    elif [ "$rows" -eq 0 ]; then ok=yes; details="No bad rows"
    else ok=no; details="$rows bad row(s), e.g. $(echo "$output" | head -1 | tr '\t' ' ')"
    fi
  fi

  if [ "$ok" = yes ]; then status="PASS"; passed=$((passed + 1))
  elif [ -n "$defect" ]; then status="KNOWN DEFECT"; known=$((known + 1))
  else status="FAIL"; failed=$((failed + 1))
  fi

  printf "%-12s %-13s %s\n" "$id" "$status" "$title"
  echo "| $id | $title | $type | **$status** | ${details//|//} ${defect:+($defect)} |" >> "$REPORT"
  echo "\"$id\",\"$title\",\"$type\",\"$expect\",\"$status\",\"$rows\",\"$defect\"" >> "$CSV"
done

total=$((passed + failed + known))
summary="**$total tests:** $passed passed, $known known defects, $failed new failures"
echo
echo "$total tests: $passed passed, $known known defects, $failed new failures"
{ echo; echo "$summary"; } >> "$REPORT"

# Show the report on the GitHub Actions run page
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  { echo "## Database test results"; echo; cat "$REPORT"; } >> "$GITHUB_STEP_SUMMARY"
fi

# Only new, unexplained failures break the build
[ "$failed" -eq 0 ]
