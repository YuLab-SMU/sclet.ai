test_that("list_skills reports non-empty descriptions without warnings", {
    skip_if_not_installed("aisdk")
    tools <- sclet.ai:::sclet_mcp_tools(sclet.ai:::sclet_mcp_new_session())
    tool <- Filter(function(t) identical(t$name, "list_skills"), tools)[[1L]]
    out <- NULL
    expect_no_warning(out <- tool$run(list()))
    lines <- strsplit(out, "\n", fixed = TRUE)[[1L]]
    expect_length(lines, length(sclet.ai::AISkills()))
    expect_true(all(grepl("^- [^:]+: .+", lines)))
    expect_true(all(nzchar(trimws(sub("^- [^:]+: ", "", lines)))))
})
