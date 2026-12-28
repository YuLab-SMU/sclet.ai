# sclet.ai 1.3.1

## Changed -- Python actions route through pywork

- README no longer claims `sclet.backends` is needed for Python-backed
  methods.


- Readiness checks and the CellRank fate action now require `pywork` instead of
  `basilisk`/`reticulate`, and the default fate backend is `"pywork"`, matching
  sclet's switch to pywork as its sole Python engine.

## Fixed

- **`list_skills` returns real skill descriptions.** It read the skills from
  `sclet` rather than from this package, so every description was empty; it now
  uses `ReadAISkill()$description`.
- **MCP `run_action` reports a failed step's `error`** in the status line and in
  `results_json`, so an agent sees why a step failed (for example the
  `sclet.backends` hint from `run_scenic`).
- **`WriteAISkills()` reports failures instead of claiming success.** It errors
  when the target directory is not writable, cannot be created, or
  `file.copy()` fails.
- **`WriteAIAgentInstructions()` validates its inputs and its writes.** It
  rejects `files` entries with `..`, an empty name, or a directory (including
  `"."`), checks that the directory is writable, and raises
  `sclet_ai_instructions_unwritable` when writing fails.
- **Re-running `WriteAIAgentInstructions()` no longer leaves a literal `NA`**
  and a duplicate `<!-- sclet:end -->` in `AGENTS.md` / `CLAUDE.md` when the
  managed block ends on the last line; a file with more than one end marker is
  cleaned up to the last one.
- **The setup commands name `sclet.ai::`.** `WriteAIAgentInstructions()` wrote
  core's namespace prefix for functions that live in this package; the shipped
  `sclet-driver` skill and `AGENT-ONBOARDING.md` had the same stale prefix. The
  driver skill now loads `sclet.ai`, qualifies core calls, and says that no
  `aisdk` or model is configured by default.
- **The hatch guard rejects bad bridges when the package loads.** Non-function
  hatch entries, and names colliding with this package's exports or imports,
  make `.onLoad` fail instead of failing later at the call site.
- **A failing catalogue hook no longer breaks the ledger.** The hook is
  unregistered through `sclet::sclet_ai_catalogue_unregister()` so only this
  package's hook is cleared, and core attaches the error message as
  `catalogue_error` on the empty action list.
- **Documentation corrections.** The README distinguishes `ai_instruction()`
  from `WriteAIAgentInstructions()` and states that 41 of the 54 catalogue
  actions are planner-visible in `GetAnalysisLedger()$available_actions`;
  `AGENT-ONBOARDING.md` no longer has a duplicated heading, and
  `?sclet-ai-entry-points` names this package.
