test_that("every hatched core internal is a function and does not collide", {
    internals <- sclet::sclet_internals()
    expect_identical(length(internals), 263L)
    expect_true(all(vapply(internals, is.function, logical(1L))))
    own <- unique(c(getNamespaceExports("sclet.ai"), getNamespaceExports("sclet")))
    expect_false(any(names(internals) %in% own))
    ns <- asNamespace("sclet.ai")
    for (n in names(internals)) {
        expect_identical(get(n, envir = ns, inherits = FALSE), internals[[n]])
    }
})

test_that("the .onLoad hatch guard rejects collisions with exports and imports", {
    guard <- sclet.ai:::.sclet_ai_hatch_guard
    expect_true(guard(sclet::sclet_internals()))
    # An export of sclet.ai and an importFrom(sclet, ...) binding both win
    # over the hatch.
    expect_error(guard(c(sclet::sclet_internals(),
        WriteAISkills = function() NULL)), "collide")
    expect_error(guard(c(sclet::sclet_internals(),
        GetAnalysisLedger = function() NULL)), "collide")
    # .onLoad checks the live hatch before registering the catalogue.
    with_mocked_bindings(
        expect_error(sclet.ai:::.onLoad(NULL, "sclet.ai"), "collide"),
        sclet_internals = function() c(GetAnalysisLedger = function() NULL),
        .package = "sclet"
    )
})
