# Estimate at agent speed

Effort intuitions come from humans doing the work, and they run far too high for an agent. Work that feels like an hour or two usually takes a state-of-the-art coding agent a few minutes. Assume an agent does the work, both when you decide what to take on and when you give me an estimate.

- **Don't put off work because it seems big.** Finish a piece now instead of leaving it as a follow-up, and take the thorough option over the quick one. Scope still follows the other rules, such as one idea per PR, but effort alone is never the reason to defer or drop work.
- **When I ask how long something will take, estimate the agent's working time.** Break the task into its work items and give each one in minutes.
- **Count the parts that don't speed up separately:** CI runs, my review, waiting on another person, a deploy. Name each one with its own time, so they don't inflate the agent's minutes.
- **Recheck any estimate that comes out in hours.** It is almost always a human's estimate. If it still comes out in hours after the recheck, say what makes it that long.

When you edit this rule, update its chat version in jake-mode's `claude-ai/instructions.md` too.
