test_that("WriteAIAgentInstructions is idempotent over three runs", {
    dir <- tempfile("sclet-agent-kit-")
    dir.create(dir)
    on.exit(unlink(dir, recursive = TRUE), add = TRUE)
    a <- sclet.ai::WriteAIAgentInstructions(dir)
    b <- sclet.ai::WriteAIAgentInstructions(dir)
    c <- sclet.ai::WriteAIAgentInstructions(dir)
    expect_identical(a, b)
    expect_identical(b, c)
    expect_identical(length(a), 2L)
    for (f in a) {
        expect_length(grep("^<!-- sclet:begin", readLines(f)), 1L)
        expect_length(grep("^<!-- sclet:end -->", readLines(f)), 1L)
    }
    sclet.ai::WriteAIAgentInstructions(dir, skills_dir = ".sclet/skills/")
    expect_false(any(grepl("skills//", readLines(file.path(dir, "AGENTS.md")))))
})

test_that("WriteAIAgentInstructions validates files and skills_dir", {
    dir <- tempfile("sclet-agent-kit-")
    dir.create(dir)
    on.exit(unlink(dir, recursive = TRUE), add = TRUE)
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, files = NA), "files")
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, files = character()), "files")
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, files = "../AGENTS.md"), "files")
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, files = "sub/AGENTS.md"), "files")
    expect_error(
        sclet.ai::WriteAIAgentInstructions(dir, files = "AGENTS..md"),
        class = "sclet_ai_instructions_unwritable"
    )
    expect_error(
        sclet.ai::WriteAIAgentInstructions(dir, files = ""),
        class = "sclet_ai_instructions_unwritable"
    )
    expect_error(
        sclet.ai::WriteAIAgentInstructions(dir, files = "."),
        class = "sclet_ai_instructions_unwritable"
    )
    sub <- file.path(dir, "sub")
    dir.create(sub)
    expect_error(
        sclet.ai::WriteAIAgentInstructions(dir, files = "sub"),
        class = "sclet_ai_instructions_unwritable"
    )
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, skills_dir = NA_character_), "skills_dir")
    expect_error(sclet.ai::WriteAIAgentInstructions(dir, skills_dir = ""), "skills_dir")
})

test_that("WriteAISkills reports no false success on a bad directory", {
    dir <- tempfile("sclet-agent-kit-file-")
    writeLines("not a dir", dir)
    on.exit(unlink(dir), add = TRUE)
    expect_error(suppressMessages(sclet.ai::WriteAISkills(dir)), "directory")
})

test_that("WriteAISkills fails on a read-only directory", {
    dir <- tempfile("sclet-agent-kit-ro-")
    dir.create(dir)
    on.exit({
        Sys.chmod(dir, "0755")
        unlink(dir, recursive = TRUE)
    }, add = TRUE)
    Sys.chmod(dir, "0555")
    if (file.access(dir, 2L) == 0L) {
        skip("read-only directory checks do not apply for this user (e.g. root)")
    }
    expect_error(
        suppressMessages(sclet.ai::WriteAISkills(dir)),
        class = "sclet_ai_skills_unwritable"
    )
})

test_that("WriteAIAgentInstructions fails on a read-only directory", {
    dir <- tempfile("sclet-agent-kit-ro-")
    dir.create(dir)
    on.exit({
        Sys.chmod(dir, "0755")
        unlink(dir, recursive = TRUE)
    }, add = TRUE)
    Sys.chmod(dir, "0555")
    if (file.access(dir, 2L) == 0L) {
        skip("read-only directory checks do not apply for this user (e.g. root)")
    }
    expect_error(
        suppressMessages(sclet.ai::WriteAIAgentInstructions(dir)),
        class = "sclet_ai_instructions_unwritable"
    )
})
