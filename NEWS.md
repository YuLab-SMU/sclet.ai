# sclet.ai 1.3.0.002

## Fixed -- the setup instructions now name this package

- `WriteAIAgentInstructions()` wrote `sclet::ServeMCP()` and
  `sclet::ai_instruction()` into `AGENTS.md` / `CLAUDE.md`, but those functions
  live in `sclet.ai`. The shipped `sclet-driver` skill and `AGENT-ONBOARDING.md`
  had the same stale prefix. All setup commands now use `sclet.ai::`.
- Re-running `WriteAIAgentInstructions()` when the managed block ended at the
  last line appended a literal `NA` and a duplicate `<!-- sclet:end -->` marker
  (`seq.int(end + 1, length(existing))` counts down in R when the end marker is
  the last line). It now appends nothing in that case, and the last end marker
  is used when a stale file already carries more than one, so a second run
  cleans up the residue of the first.
