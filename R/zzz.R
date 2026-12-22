#' @importFrom sclet AIAction AIExecutionRegistry ActiveIdent CallMalignantCells CheckAnalysis ClassifyMalignantEpithelium CommandLog ConfirmAIDesignSemantics DefaultGraph DefaultLayer DefaultReduction FindClusters FindNeighbors FindVariableFeatures GetAnalysisLedger Idents Next NormalizeData RecordAIEvidence Result RunCCI RunCNVInference RunCellFate RunDEtest RunDecontX RunDiffusionMap RunDoubletFinder RunEnrichment RunGeneSetScoring RunImputation RunInSilicoPerturbation RunIntegration RunKEGG RunKNNPredict RunMilo RunMultimodalWorkflow RunPCA RunPerturbationPriority RunPhenotypeAssociation RunRareCellDetection RunRegVelo RunSCENIC RunSampleEmbedding RunSampleTrajectory RunSampleTrajectoryAssociation RunSingleR RunSlingshot RunSpatialColocalization RunSpatialDeconvolution RunSpatialNiche RunSuperCell RunSymphonyMapping RunUMAP RunVelocity ScaleData Status ValidateAIEvidenceRefs VariableFeatures assay check_annotation_readiness check_claim_ceiling check_cnv_readiness check_communication_readiness check_de_readiness check_enrichment_readiness check_fate_drivers_readiness check_fate_readiness check_integration_readiness check_milo_readiness check_multimodal_readiness check_phenotype_provider check_rare_cell_readiness check_spatial_readiness check_trajectory_readiness check_velocity_readiness colData compare_multimodal_evidence compare_spatial_analyses get_detest get_integration get_milo get_sample_embedding get_sample_trajectory has_multimodal_adt has_multimodal_atac new_sclet_ai_plan rowData sclet_ai_catalogue_register sclet_internals summarize_fate_lineage_drivers summarize_multimodal_evidence summarize_small_cluster_evidence summarize_spatial_evidence
#' @keywords internal
#' @noRd
NULL

.onLoad <- function(libname, pkgname) {
    # Hand the action catalogue to the ledger. With this package absent, sclet's
    # `available_actions` is empty and everything else in the ledger still
    # answers; with it present, the catalogue is the same one that always was.
    sclet::sclet_ai_catalogue_register(function(object, include = "all") {
        AIDefaultExecutionRegistry(object, include = include)
    })
}

.onUnload <- function(libpath) {
    sclet::sclet_ai_catalogue_register(NULL)
}
