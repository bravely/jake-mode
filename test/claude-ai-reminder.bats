#!/usr/bin/env bats
#
# Tests for bin/claude-ai-reminder, run with a fake curl on PATH that
# records each request instead of sending it. Run with `bats test/`.

setup() {
  STUB_BIN="$BATS_TEST_TMPDIR/bin"
  REQUESTS="$BATS_TEST_TMPDIR/requests"
  mkdir -p "$STUB_BIN" "$REQUESTS"
  # The fake curl writes its arguments, one per line, to the next
  # numbered file under $REQUESTS, and the argument after --data to the
  # same name with .body added. Then it exits with $CURL_EXIT (0 by default).
  cat > "$STUB_BIN/curl" <<'EOF'
#!/usr/bin/env bash
n=$(( $(find "$REQUESTS" -type f ! -name '*.body' | wc -l) + 1 ))
printf '%s\n' "$@" > "$REQUESTS/$n"
while [ "$#" -gt 0 ]; do
  if [ "$1" = --data ]; then printf '%s' "$2" > "$REQUESTS/$n.body"; fi
  shift
done
exit "${CURL_EXIT:-0}"
EOF
  chmod +x "$STUB_BIN/curl"
  export PATH="$STUB_BIN:$PATH" REQUESTS
  export TODOIST_API_TOKEN=test-token
  export GITHUB_SERVER_URL=https://github.com GITHUB_REPOSITORY=someone/jake-mode GITHUB_SHA=abc123
}

remind() { "$BATS_TEST_DIRNAME/../bin/claude-ai-reminder"; }

# The JSON body of request number $1.
body() { cat "$REQUESTS/$1.body"; }

# Fail unless $1 contains $2. A failing [[ ]] that is not a test's last
# line does not fail the test under bash 3.2, which macOS ships.
contains() { [[ "$1" == *"$2"* ]] || return 1; }

@test "creates an Inbox task to paste the Instructions into the personal account" {
  run remind
  [ "$status" -eq 0 ]
  [ "$(body 1 | jq -r .content)" = "Paste the updated Claude.ai Instructions into the personal Claude account" ]
  [ "$(body 1 | jq -r .project_id)" = null ]
  grep -qx 'https://api.todoist.com/api/v1/tasks' "$REQUESTS/1"
  grep -qx 'Authorization: Bearer test-token' "$REQUESTS/1"
}

@test "creates a second task for the work account" {
  run remind
  [ "$status" -eq 0 ]
  [ "$(body 2 | jq -r .content)" = "Paste the updated Claude.ai Instructions into the work Claude account" ]
  [ ! -e "$REQUESTS/3" ]
}

@test "each description links the Instructions file at the merged commit" {
  run remind
  [ "$status" -eq 0 ]
  contains "$(body 1 | jq -r .description)" https://github.com/someone/jake-mode/blob/abc123/claude-ai/instructions.md
  contains "$(body 2 | jq -r .description)" https://github.com/someone/jake-mode/blob/abc123/claude-ai/instructions.md
}

@test "each description names the settings page and field to paste into" {
  run remind
  [ "$status" -eq 0 ]
  contains "$(body 1 | jq -r .description)" "open Settings > Your Claude and replace the Instructions"
  contains "$(body 2 | jq -r .description)" "open Settings > Your Claude and replace the Instructions"
}

@test "without a token it fails before sending anything" {
  unset TODOIST_API_TOKEN
  run remind
  [ "$status" -ne 0 ]
  contains "$output" TODOIST_API_TOKEN
  [ ! -e "$REQUESTS/1" ]
}

@test "a refused request fails the run" {
  CURL_EXIT=22 run remind
  [ "$status" -eq 22 ]
  [ ! -e "$REQUESTS/2" ]
}
