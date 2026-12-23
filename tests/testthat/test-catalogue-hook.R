test_that("the catalogue hook switches the ledger between 0 and 41 actions", {
    sce <- SingleCellExperiment::SingleCellExperiment(list(counts = matrix(1, 5, 4)))
    n_actions <- function() length(sclet::GetAnalysisLedger(sce)$available_actions)
    on.exit(sclet::sclet_ai_catalogue_register(sclet.ai:::.registered), add = TRUE)
    # With core alone (nothing registered), the ledger has no actions.
    sclet::sclet_ai_catalogue_register(NULL)
    expect_identical(n_actions(), 0L)
    sclet::sclet_ai_catalogue_register(sclet.ai:::.registered)
    expect_identical(n_actions(), 41L)
    sclet::sclet_ai_catalogue_register(NULL)
    expect_identical(n_actions(), 0L)
    sclet::sclet_ai_catalogue_register(sclet.ai:::.registered)
    expect_identical(n_actions(), 41L)
})

test_that("catalogue errors are surfaced by core, not swallowed by .registered", {
    sce <- SingleCellExperiment::SingleCellExperiment(list(counts = matrix(1, 5, 4)))
    with_mocked_bindings(
        {
            result <- sclet:::sclet_ai_catalogue(sce)
            expect_length(result, 0L)
            expect_identical(attr(result, "catalogue_error"), "catalogue exploded")
            expect_no_error(sclet::GetAnalysisLedger(sce))
        },
        AIDefaultExecutionRegistry = function(...) stop("catalogue exploded"),
        .package = "sclet.ai"
    )
})

test_that("unloading and reloading sclet.ai switches the ledger 41 -> 0 -> 41", {
    sce <- SingleCellExperiment::SingleCellExperiment(list(counts = matrix(1, 5, 4)))
    n_actions <- function() length(sclet::GetAnalysisLedger(sce)$available_actions)
    on.exit(if (!"sclet.ai" %in% loadedNamespaces()) loadNamespace("sclet.ai"), add = TRUE)
    expect_identical(n_actions(), 41L)
    unloadNamespace("sclet.ai")
    expect_identical(n_actions(), 0L)
    loadNamespace("sclet.ai")
    expect_identical(n_actions(), 41L)
})
