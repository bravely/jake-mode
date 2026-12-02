#!/usr/bin/env bats
#
# Tests for bin/link's instructions kind, run against a throwaway
# repository holding a copy of bin/ and linking into throwaway targets.
# Run with `bats test/`.

setup() {
  REPO="$BATS_TEST_TMPDIR/repo"
  HARNESS="$BATS_TEST_TMPDIR/harness"
  mkdir -p "$REPO/skills/test/some-skill" "$REPO/rules" "$REPO/claude-code" "$HARNESS"
  cp -R "$BATS_TEST_DIRNAME/../bin" "$REPO/bin"
  printf -- '---\nname: some-skill\ndescription: A test skill.\n---\nBody\n' \
    > "$REPO/skills/test/some-skill/SKILL.md"
  printf 'A rule.\n' > "$REPO/rules/some-rule.md"
  printf 'User instructions.\n' > "$REPO/claude-code/CLAUDE.md"
  git -C "$REPO" init -q -b main
  export JAKE_MODE_SKILLS_TARGET="$HARNESS/skills" JAKE_MODE_RULES_TARGET="$HARNESS/rules"
  export JAKE_MODE_INSTRUCTIONS_TARGET="$HARNESS"
}

link() { "$REPO/bin/link" "$@"; }

@test "links claude-code/CLAUDE.md as the harness's user CLAUDE.md" {
  run link
  [ "$status" -eq 0 ]
  [ "$(readlink "$HARNESS/CLAUDE.md")" = "$REPO/claude-code/CLAUDE.md" ]
}

@test "leaves a CLAUDE.md that is not ours alone and fails" {
  printf 'Written by hand.\n' > "$HARNESS/CLAUDE.md"
  run link
  [ "$status" -eq 1 ]
  [ ! -L "$HARNESS/CLAUDE.md" ]
  [ "$(cat "$HARNESS/CLAUDE.md")" = "Written by hand." ]
}

@test "--skip instructions leaves the user CLAUDE.md unlinked" {
  run link --skip instructions
  [ "$status" -eq 0 ]
  [ ! -e "$HARNESS/CLAUDE.md" ]
  [ -L "$HARNESS/rules/some-rule.md" ]
}

# A reach `all` skill, which the Account plugin carries instead of a link.
add_all_skill() {
  mkdir -p "$REPO/skills/test/$1"
  printf -- '---\nname: %s\ndescription: A test skill.\nmetadata:\n  reach: all\n---\nBody\n' "$1" \
    > "$REPO/skills/test/$1/SKILL.md"
}

@test "reach all skills get one line pointing at Check for updates, not one each" {
  add_all_skill first-all
  add_all_skill second-all
  run link
  [ "$status" -eq 0 ]
  [ ! -e "$HARNESS/skills/first-all" ]
  [[ "$output" != *"skip first-all"* ]] || false
  [[ "$output" != *"skip second-all"* ]] || false
  [ "$(grep -c 'Check for updates' <<<"$output")" -eq 1 ]
  [[ "$output" == *"2 skills come from the jake-mode account plugin"* ]] || false
}

@test "no reach all skills, no account plugin line" {
  run link
  [ "$status" -eq 0 ]
  [[ "$output" != *"Check for updates"* ]] || false
}

@test "a leftover link to a reach all skill still gets its own warning" {
  add_all_skill first-all
  mkdir -p "$HARNESS/skills"
  ln -s "$REPO/skills/test/first-all" "$HARNESS/skills/first-all"
  run link
  [[ "$output" == *"first-all"*"--prune removes it"* ]] || false
}
