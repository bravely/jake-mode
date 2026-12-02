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
