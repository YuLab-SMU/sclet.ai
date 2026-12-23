# The bridge to sclet's internal state contract.
#
# `sclet` exports exactly one hatch, `sclet_internals()`, which returns the state,
# record and readiness helpers a satellite package needs as a named list. This
# file binds them into this package's namespace under their own names, so the
# code moved out of `sclet` -- which calls `sclet_get_state()`,
# `sclet_log_command()`, `sclet_readiness_result()` and so on unqualified --
# keeps working unchanged.
#
# WHY A HATCH AND NOT 29 EXPORTS: see `R/internals.R` in `sclet`. The short
# version is that the toolkit's API is tiered on purpose, and `:::` in a
# satellite package trades one import list for one `R CMD check` NOTE that then
# gets ignored.
#
# If a name here disappears from `sclet_internals()`, the assignment fails loudly
# at load time — which is what you want, because the alternative is an
# "object not found" at the moment a user runs a plan.

..sclet <- sclet::sclet_internals()
..sclet_names <- names(..sclet)
for (..n in ..sclet_names) {
    if (!is.function(..sclet[[..n]])) {
        stop("sclet_internals() entry '", ..n, "' is not a function.", call. = FALSE)
    }
    assign(..n, ..sclet[[..n]])
}
rm(..sclet, ..sclet_names, ..n)
