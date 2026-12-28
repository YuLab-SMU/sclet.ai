# sclet.ai

The optional AI layer for [sclet](https://github.com/YuLab-SMU/sclet): planning, execution, reporting, skills and MCP serving for the `sclet` single-cell toolkit.

## Install

```r
remotes::install_github("YuLab-SMU/sclet.ai")
```

This installs core `sclet` too. Core owns the `SingleCellExperiment` state, ledger, readiness gates and catalogue hook; `sclet.ai` adds the planner, executor, shipped skills and MCP server, and registers its action catalogue on load (41 planner-visible of 54).

## Entry points

- `sclet.ai::ai_instruction()` — prints the path to the shipped agent onboarding document; `sclet.ai::WriteAIAgentInstructions()` writes the managed block into `AGENTS.md` / `CLAUDE.md`.
- `Rscript -e 'sclet.ai::ServeMCP()'` — starts the MCP server with a resident R session (`next_steps`, `run_action`, `run_r`, `check_analysis`, `report`).

## Optional dependencies

`aisdk` is only needed for model-bound calls (`AIPlanAnalysis`, `scletAI`, `NextAI`, `AskAI`); the external-agent path needs no provider key. `pywork` is the sole engine for Python-backed methods (SCENIC, CellRank, scVI); `sclet.backends` is no longer needed. `GetAnalysisLedger(sce)$available_actions` is 0 with core `sclet` alone and 41 with this package — the 41 planner-visible actions out of the 54 in `AIDefaultExecutionRegistry()`; the ledger works with either.
