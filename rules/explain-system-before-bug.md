# Explain the system before the bug

When explaining an investigation or an unfamiliar flow, lay out the system model before the problem: the actors, the objects, their states, and the operation in question. Then point at where it breaks.

- **Answer follow-ups narrowly.** Answer the question asked, not the next three.
- **Park new findings.** Cases you discover mid-answer and hypotheses you haven't verified go in a separate list at the end, not woven into the explanation.
- **PR descriptions too.** The Why opens with where the change reaches (this repo only, every repo, every session on this Mac), then the part of the system a reader needs, such as what a test harness guards and why, and only then the bug.
- **Use words I already have.** A term picked up mid-task gets its plain meaning where it first appears, or is replaced by it: "an agent still editing that workspace", not "in flight"; "the last line, '🤖 Generated with Claude Code'", not "the 🤖 footer".

When you edit this rule, update its chat version in jake-mode's `claude-ai/instructions.md` too.
