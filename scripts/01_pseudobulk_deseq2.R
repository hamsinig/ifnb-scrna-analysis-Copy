
# ============================================================
# PROJECT: IFN-beta stimulation response in SLE PBMCs
# DATASET: Kang et al. - GSE96583
# ANALYSIS: Batch 2
# ============================================================

# SCIENTIFIC QUESTION:
# How does IFN-beta stimulation reshape gene expression
# in PBMCs from SLE patients, and how do these responses
# vary across individuals?

# EXPERIMENTAL DESIGN:
# - 8 SLE donors
# - 2 conditions: Control and IFN-beta
# - 6-hour IFN-beta stimulation
# - Paired samples from each donor
#
# ANALYTICAL APPROACH:
# - Aggregate single-cell raw counts by donor and condition
# - Perform pseudobulk differential expression
# - Use DESeq2 with donor-aware paired design
#
# DESIGN FORMULA:
# ~ donor_id + condition
#
# MAIN CONTRAST:
# IFN_beta vs control

# ------------------------------------------------------------
# SECTION 1: PROJECT SETUP
# ------------------------------------------------------------
# Locate the project root automatically.

find_project_root <- function(start_dir = getwd()) {

    current_dir <- normalizePath(
        start_dir,
        winslash = "/",
        mustWork = TRUE
    )

    repeat {

        has_scripts <- dir.exists(
            file.path(current_dir, "scripts")
        )

        has_pseudobulk <- dir.exists(
            file.path(current_dir, "results", "pseudobulk")
        )

        if (has_scripts && has_pseudobulk) {
            return(current_dir)
        }

        parent_dir <- dirname(current_dir)

        if (parent_dir == current_dir) {
            stop("Could not locate the IFNB project root.")
        }

        current_dir <- parent_dir
    }
}

project_dir <- find_project_root()

pseudobulk_dir <- file.path(project_dir, "results", "pseudobulk")
de_dir <- file.path(project_dir, "results", "differential_expression")
log_dir <- file.path(project_dir, "results", "logs")





# ------------------------------------------------------------
# SECTION 2: LOAD REQUIRED PACKAGES
# ------------------------------------------------------------

library(DESeq2)

# Record software versions for reproducibility
cat("R version:\n")
print(R.version.string)

cat("\nDESeq2 version:\n")
print(packageVersion("DESeq2"))

cat("\nSession information:\n")
sessionInfo()

# ------------------------------------------------------------
# SECTION 3: LOAD PSEUDOBULK DATA
# ------------------------------------------------------------

# Counts contain raw aggregated gene counts.
# Rows = genes; columns = donor-condition samples.

counts <- read.csv(
    file.path(pseudobulk_dir, "pseudobulk_counts.csv"),
    row.names = 1,
    check.names = FALSE
)

# Metadata contains donor IDs, conditions and cell counts.

metadata <- read.csv(
    file.path(pseudobulk_dir, "pseudobulk_metadata.csv"),
    row.names = 1,
    check.names = FALSE
)

# ------------------------------------------------------------
# ------------------------------------------------------------
# SECTION 4: VALIDATE INPUT DATA
# ------------------------------------------------------------

# 4.1 Check input dimensions

cat("\n===== INPUT DIMENSIONS =====\n")

cat("Genes:", nrow(counts), "\n")
cat("Samples:", ncol(counts), "\n")
cat("Metadata rows:", nrow(metadata), "\n")

if (ncol(counts) != 16) {
    stop("Expected 16 pseudobulk samples.")
}

if (nrow(metadata) != ncol(counts)) {
    stop("Count matrix and metadata have different sample counts.")
}

# 4.2 Check gene and sample identifiers

if (anyDuplicated(rownames(counts))) {
    stop("Duplicate gene IDs found in count matrix.")
}

if (anyDuplicated(colnames(counts))) {
    stop("Duplicate sample IDs found in count matrix.")
}

if (anyDuplicated(rownames(metadata))) {
    stop("Duplicate sample IDs found in metadata.")
}

# 4.3 Check required metadata columns

required_columns <- c("donor_id", "condition", "n_cells")

if (!all(required_columns %in% colnames(metadata))) {
    stop("Metadata is missing one or more required columns.")
}

# 4.4 Align metadata with count matrix

if (!setequal(colnames(counts), rownames(metadata))) {
    stop("Sample IDs in counts and metadata do not match.")
}

metadata <- metadata[
    colnames(counts),
    ,
    drop = FALSE
]

stopifnot(
    identical(colnames(counts), rownames(metadata))
)

# 4.5 Validate raw count values

count_matrix <- as.matrix(counts)

if (!all(vapply(counts, is.numeric, logical(1)))) {
    stop("Count matrix contains non-numeric values.")
}

if (anyNA(count_matrix)) {
    stop("Missing values found in count matrix.")
}

if (any(!is.finite(count_matrix))) {
    stop("Non-finite values found in count matrix.")
}

if (any(count_matrix < 0)) {
    stop("Negative counts found in count matrix.")
}

if (any(count_matrix != round(count_matrix))) {
    stop("Count matrix contains non-integer values.")
}

# 4.6 Validate metadata values

if (anyNA(metadata$donor_id) || anyNA(metadata$condition)) {
    stop("Missing donor IDs or condition labels found.")
}

metadata$donor_id <- factor(metadata$donor_id)

metadata$condition <- factor(
    metadata$condition,
    levels = c("control", "IFN_beta")
)

if (anyNA(metadata$condition)) {
    stop("Unexpected condition labels found.")
}

if (nlevels(metadata$donor_id) != 8) {
    stop("Expected exactly 8 donors.")
}

# 4.7 Verify paired experimental design

pairing_table <- table(
    metadata$donor_id,
    metadata$condition
)

cat("\n===== DONOR-CONDITION PAIRING =====\n")
print(pairing_table)

if (!all(pairing_table == 1)) {
    stop("Each donor must have exactly one sample per condition.")
}

cat("\nInput validation completed successfully.\n")
# ------------------------------------------------------------
# SECTION 5: PSEUDOBULK COUNT FILTERING
# ------------------------------------------------------------

# OBJECTIVE:
# Remove genes with extremely low total read counts
# across all donor-condition samples.

# RATIONALE:
# Genes with very few total reads provide insufficient
# information for reliable differential expression testing.
#
# FILTER:
# Retain genes with at least 10 total counts across
# all 16 pseudobulk samples.
#
# This is a permissive pre-filter. DESeq2 will additionally
# perform independent filtering during result generation.

# Convert count data frame into a numeric matrix.

count_matrix <- as.matrix(counts)

# Verify that counts are finite, non-negative integers.

stopifnot(all(is.finite(count_matrix)))
stopifnot(all(count_matrix >= 0))
stopifnot(all(count_matrix == round(count_matrix)))

# DESeq2 requires integer counts.

storage.mode(count_matrix) <- "integer"

# Record the number of genes before filtering.

genes_before_filtering <- nrow(count_matrix)

# Calculate total counts for each gene across all samples.

gene_total_counts <- rowSums(count_matrix)

# Apply low-count filter.

keep_genes <- gene_total_counts >= 10

filtered_counts <- count_matrix[keep_genes, , drop = FALSE]

# Record filtering summary.

genes_after_filtering <- nrow(filtered_counts)
genes_removed <- genes_before_filtering - genes_after_filtering

cat("Genes before filtering:", genes_before_filtering, "\n")
cat("Genes retained:", genes_after_filtering, "\n")
cat("Genes removed:", genes_removed, "\n")

cat(
    "Percentage retained:",
    round(100 * genes_after_filtering / genes_before_filtering, 2),
    "%\n"
)

# Save filtering summary.

filtering_summary <- data.frame(
    genes_before = genes_before_filtering,
    genes_retained = genes_after_filtering,
    genes_removed = genes_removed,
    filtering_threshold = "Total counts >= 10"
)

write.csv(
    filtering_summary,
    file.path(de_dir, "gene_filtering_summary.csv"),
    row.names = FALSE
)

# ------------------------------------------------------------
# SECTION 6: CONSTRUCT DESEQ2 DATASET
# ------------------------------------------------------------

# OBJECTIVE:
# Construct a DESeqDataSet using filtered raw pseudobulk counts
# and donor-condition metadata.

# EXPERIMENTAL DESIGN:
# Each donor contributes both control and IFN-beta samples.
#
# MODEL:
# ~ donor_id + condition
#
# donor_id accounts for baseline differences between donors.
# condition estimates the IFN-beta treatment effect.

dds <- DESeqDataSetFromMatrix(
    countData = filtered_counts,
    colData = metadata,
    design = ~ donor_id + condition
)

# Inspect the resulting dataset.

dds

# Verify the design formula.

design(dds)

# Verify sample information.

colData(dds)

# Verify count matrix dimensions.

dim(dds)

# Save the DESeq2 dataset for reproducibility.

saveRDS(
    dds,
    file = file.path(de_dir, "pseudobulk_dds_initial.rds")
)

# ============================================================
# END OF SECTIONS 1-6
# ============================================================





# ------------------------------------------------------------
# SECTION 7: NORMALIZATION AND DIFFERENTIAL EXPRESSION MODEL
# ------------------------------------------------------------

# OBJECTIVE:
# Normalize pseudobulk counts and fit the negative binomial
# generalized linear model using DESeq2.

# STATISTICAL APPROACH:
# DESeq2 models raw count data using a negative binomial
# distribution.
#
# Size factors account for differences in sequencing depth.
# Dispersion estimates account for biological variability.
#
# DESIGN:
# ~ donor_id + condition
#
# The donor term accounts for paired measurements and
# baseline differences between individuals.

# Run the DESeq2 analysis.
# This estimates size factors, dispersions and fits
# the negative binomial model.

dds <- DESeq(dds)

# ------------------------------------------------------------
# SECTION 7A: NORMALIZATION QUALITY CHECKS
# ------------------------------------------------------------

# Inspect estimated size factors.

sizeFactors(dds)

# Summarize size factors.

summary(sizeFactors(dds))

# Inspect estimated dispersions.

summary(dispersions(dds))

# ------------------------------------------------------------
# SECTION 7B: MODEL SUMMARY
# ------------------------------------------------------------

# Display the fitted DESeq2 object.

dds

# Save the fitted model.

saveRDS(
    dds,
    file = file.path(
        de_dir,
        "pseudobulk_dds_fitted.rds"
    )
)

# Record session information.

writeLines(
    capture.output(sessionInfo()),
    file.path(log_dir, "sessionInfo_after_deseq2.txt")
)

# ============================================================
# END OF SECTION 7
# ============================================================

# ------------------------------------------------------------
# SECTION 8: DIFFERENTIAL EXPRESSION ANALYSIS
# ------------------------------------------------------------

# OBJECTIVE:
# Identify genes whose expression differs between
# IFN-beta-stimulated and control PBMC samples.

# MAIN CONTRAST:
# IFN_beta vs control
#
# The fitted model includes donor_id as a blocking variable.
# Therefore, the treatment coefficient estimates the
# IFN-beta response while accounting for donor differences.

# Extract differential expression results.

res <- results(
    dds,
    name = "condition_IFN_beta_vs_control",
    alpha = 0.05
)

# Convert results to a data frame.

res_df <- as.data.frame(res)

# Add Ensembl gene IDs as an explicit column.

res_df$gene_id <- rownames(res_df)

# Reorder columns.

res_df <- res_df[
    ,
    c(
        "gene_id",
        "baseMean",
        "log2FoldChange",
        "lfcSE",
        "stat",
        "pvalue",
        "padj"
    )
]

# Sort genes by adjusted p-value.

res_df <- res_df[
    order(res_df$padj, na.last = TRUE),
]

# Inspect the results.

head(res_df, 10)

# ------------------------------------------------------------
# SECTION 8A: DIFFERENTIAL EXPRESSION SUMMARY
# ------------------------------------------------------------

# Count genes with valid adjusted p-values.

valid_genes <- !is.na(res_df$padj)

# Identify significantly differentially expressed genes.

significant_genes <- res_df[
    valid_genes & res_df$padj < 0.05,
]

# Separate upregulated and downregulated genes.

upregulated_genes <- significant_genes[
    significant_genes$log2FoldChange > 0,
]

downregulated_genes <- significant_genes[
    significant_genes$log2FoldChange < 0,
]

cat("Total genes tested:", nrow(res_df), "\n")

cat("Genes with valid adjusted p-values:",
    sum(valid_genes), "\n")

cat("Significantly differentially expressed genes:",
    nrow(significant_genes), "\n")

cat("Upregulated genes:", nrow(upregulated_genes), "\n")

cat("Downregulated genes:", nrow(downregulated_genes), "\n")

# ------------------------------------------------------------
# SECTION 8B: SAVE DIFFERENTIAL EXPRESSION RESULTS
# ------------------------------------------------------------

write.csv(
    res_df,
    file.path(de_dir, "DESeq2_all_gene_results.csv"),
    row.names = FALSE
)

write.csv(
    significant_genes,
    file.path(de_dir, "DESeq2_significant_genes.csv"),
    row.names = FALSE
)

# ============================================================
# END OF SECTION 8
# ============================================================
