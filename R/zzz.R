#' @importFrom sclet AIAction AIExecutionRegistry ActiveIdent CallMalignantCells CheckAnalysis ClassifyMalignantEpithelium CommandLog ConfirmAIDesignSemantics DefaultGraph DefaultLayer DefaultReduction FindClusters FindNeighbors FindVariableFeatures GetAnalysisLedger Idents Next NormalizeData RecordAIEvidence Result RunCCI RunCNVInference RunCellFate RunDEtest RunDecontX RunDiffusionMap RunDoubletFinder RunEnrichment RunGeneSetScoring RunImputation RunInSilicoPerturbation RunIntegration RunKEGG RunKNNPredict RunMilo RunMultimodalWorkflow RunPCA RunPerturbationPriority RunPhenotypeAssociation RunRareCellDetection RunRegVelo RunSCENIC RunSampleEmbedding RunSampleTrajectory RunSampleTrajectoryAssociation RunSingleR RunSlingshot RunSpatialColocalization RunSpatialDeconvolution RunSpatialNiche RunSuperCell RunSymphonyMapping RunUMAP RunVelocity ScaleData Status ValidateAIEvidenceRefs VariableFeatures assay check_annotation_readiness check_claim_ceiling check_cnv_readiness check_communication_readiness check_de_readiness check_enrichment_readiness check_fate_drivers_readiness check_fate_readiness check_integration_readiness check_milo_readiness check_multimodal_readiness check_phenotype_provider check_rare_cell_readiness check_spatial_readiness check_trajectory_readiness check_velocity_readiness colData compare_multimodal_evidence compare_spatial_analyses get_detest get_integration get_milo get_sample_embedding get_sample_trajectory has_multimodal_adt has_multimodal_atac new_sclet_ai_plan rowData sclet_ai_catalogue_register sclet_internals summarize_fate_lineage_drivers summarize_multimodal_evidence summarize_small_cluster_evidence summarize_spatial_evidence
#' @keywords internal
#' @noRd
NULL

# The catalogue closure is kept so `.onUnload` can clear only our own hook,
# not one registered by another package. Errors are left to core's
# `sclet_ai_catalogue()`, which attaches `attr(result, "catalogue_error")`.
.registered <- function(object, include = "all") {
    AIDefaultExecutionRegistry(object, include = include)
}

# The hatch is assigned into this namespace by R/aaa-bridge.R at install time,
# when `getNamespaceExports("sclet.ai")` is still 0 and `importFrom` bindings
# are not yet in the namespace. Check collisions here in `.onLoad`, where both
# exports and imports are in place, before registering the catalogue.
.sclet_ai_hatch_guard <- function(hatch = sclet::sclet_internals()) {
    imports <- getNamespaceImports("sclet.ai")
    imported <- unique(unlist(lapply(imports, function(x) {
        if (is.character(x)) names(x) else NULL
    }), use.names = FALSE))
    own <- unique(c(getNamespaceExports("sclet.ai"), imported))
    collisions <- intersect(names(hatch), own)
    if (length(collisions)) {
        stop("sclet_internals() ",
            if (length(collisions) == 1L) "entry collides" else "entries collide",
            " with an export or import of sclet.ai: ",
            paste(shQuote(collisions), collapse = ", "), call. = FALSE)
    }
    invisible(TRUE)
}

.onLoad <- function(libname, pkgname) {
    .sclet_ai_hatch_guard()
    # Hand the action catalogue to the ledger. With this package absent, sclet's
    # `available_actions` is empty and everything else in the ledger still
    # answers; with it present, the catalogue is the same one that always was.
    sclet::sclet_ai_catalogue_register(.registered)
}

.onUnload <- function(libpath) {
    sclet::sclet_ai_catalogue_unregister(.registered)
}
