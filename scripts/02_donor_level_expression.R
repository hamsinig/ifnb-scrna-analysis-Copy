
# ============================================================
# 02_donor_level_expression.R
#
# Project: Kang et al. IFN-beta stimulated PBMC scRNA-seq
# GEO: GSE96583
# Analysis: Paired donor-level expression analysis
#
# Purpose:
#   1. Extract DESeq2 size-factor-normalized counts.
#   2. Calculate within-donor IFN-beta vs control expression
#      differences for every gene.
#   3. Summarize response consistency across eight donors.
#
# Important:
#   These are descriptive paired expression differences.
#   They are NOT independent donor-specific DESeq2 tests.
#
# Input:
#   results/differential_expression/pseudobulk_dds_fitted.rds
#   results/pseudobulk/pseudobulk_metadata.csv
#
# Output:
#   results/donor_analysis/
#
# ============================================================


# ------------------------------------------------------------
# 1. Load packages
# ------------------------------------------------------------

suppressPackageStartupMessages({
    library(DESeq2)
})


# ------------------------------------------------------------
# 2. Locate project directory
# ------------------------------------------------------------

find_project_root <- function(start_dir = getwd()) {

    current_dir <- normalizePath(start_dir)

    repeat {

        required_dirs <- c(
            file.path(current_dir, "scripts"),
            file.path(current_dir, "results", "pseudobulk")
        )

        if (all(dir.exists(required_dirs))) {
            return(current_dir)
        }

        parent_dir <- dirname(current_dir)

        if (parent_dir == current_dir) {
            stop("Could not locate project root.")
        }

        current_dir <- parent_dir
    }
}


project_dir <- find_project_root()

de_dir <- file.path(
    project_dir,
    "results",
    "differential_expression"
)

pseudobulk_dir <- file.path(
    project_dir,
    "results",
    "pseudobulk"
)

output_dir <- file.path(
    project_dir,
    "results",
    "donor_analysis"
)

dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
)


# ------------------------------------------------------------
# 3. Load fitted DESeq2 object and metadata
# ------------------------------------------------------------

dds <- readRDS(
    file.path(
        de_dir,
        "pseudobulk_dds_fitted.rds"
    )
)

metadata <- read.csv(
    file.path(
        pseudobulk_dir,
        "pseudobulk_metadata.csv"
    ),
    stringsAsFactors = FALSE
)


# ------------------------------------------------------------
# 4. Validate inputs
# ------------------------------------------------------------

required_columns <- c(
    "X",
    "donor_id",
    "condition",
    "n_cells"
)

if (!all(required_columns %in% colnames(metadata))) {
    stop("Required metadata columns are missing.")
}

if (!setequal(metadata$X, colnames(dds))) {
    stop("Metadata sample IDs do not match DESeq2 samples.")
}

if (nrow(metadata) != 16) {
    stop("Expected 16 pseudobulk samples.")
}

if (length(unique(metadata$donor_id)) != 8) {
    stop("Expected exactly 8 donors.")
}

pair_table <- table(
    metadata$donor_id,
    metadata$condition
)

if (!all(pair_table == 1)) {
    stop("Each donor must have exactly one sample per condition.")
}

if (!all(c("control", "IFN_beta") %in% metadata$condition)) {
    stop("Expected control and IFN_beta conditions.")
}


# ------------------------------------------------------------
# 5. Extract normalized counts
# ------------------------------------------------------------

normalized_counts <- counts(
    dds,
    normalized = TRUE
)

normalized_counts <- as.matrix(normalized_counts)

# Align metadata to the DESeq2 column order.
metadata <- metadata[
    match(colnames(normalized_counts), metadata$X),
]

stopifnot(
    identical(metadata$X, colnames(normalized_counts))
)


# ------------------------------------------------------------
# 6. Calculate paired donor-level log2 expression changes
# ------------------------------------------------------------

donors <- sort(unique(metadata$donor_id))

genes <- rownames(normalized_counts)

donor_changes <- vector(
    "list",
    length(donors)
)

for (i in seq_along(donors)) {

    donor <- donors[i]

    donor_metadata <- metadata[
        metadata$donor_id == donor,
    ]

    control_sample <- donor_metadata$X[
        donor_metadata$condition == "control"
    ]

    ifn_sample <- donor_metadata$X[
        donor_metadata$condition == "IFN_beta"
    ]

    control_values <- normalized_counts[
        ,
        control_sample
    ]

    ifn_values <- normalized_counts[
        ,
        ifn_sample
    ]

    log2_change <- log2(
        (ifn_values + 1) /
        (control_values + 1)
    )

    donor_changes[[i]] <- data.frame(
        gene_id = genes,
        donor_id = donor,
        control_normalized_count = control_values,
        IFN_beta_normalized_count = ifn_values,
        log2_paired_change = log2_change
    )
}


donor_long <- do.call(
    rbind,
    donor_changes
)


# ------------------------------------------------------------
# 7. Save donor-level long-format table
# ------------------------------------------------------------

write.csv(
    donor_long,
    file.path(
        output_dir,
        "donor_level_paired_expression_long.csv"
    ),
    row.names = FALSE
)


# ------------------------------------------------------------
# 8. Summarize paired changes across donors
# ------------------------------------------------------------

gene_summary <- do.call(
    rbind,
    lapply(genes, function(gene) {

        gene_data <- donor_long[
            donor_long$gene_id == gene,
        ]

        changes <- gene_data$log2_paired_change

        data.frame(
            gene_id = gene,

            mean_log2_paired_change =
                mean(changes, na.rm = TRUE),

            median_log2_paired_change =
                median(changes, na.rm = TRUE),

            sd_log2_paired_change =
                sd(changes, na.rm = TRUE),

            donors_increased =
                sum(changes > 0, na.rm = TRUE),

            donors_decreased =
                sum(changes < 0, na.rm = TRUE),

            donors_unchanged =
                sum(changes == 0, na.rm = TRUE),

            stringsAsFactors = FALSE
        )
    })
)


# ------------------------------------------------------------
# 9. Add average expression information
# ------------------------------------------------------------

mean_expression <- rowMeans(normalized_counts)

gene_summary$mean_normalized_expression <- mean_expression[
    gene_summary$gene_id
]

gene_summary$absolute_mean_change <- abs(
    gene_summary$mean_log2_paired_change
)

gene_summary <- gene_summary[
    order(
        -gene_summary$absolute_mean_change
    ),
]


# ------------------------------------------------------------
# 10. Save summary table
# ------------------------------------------------------------

write.csv(
    gene_summary,
    file.path(
        output_dir,
        "donor_level_response_summary.csv"
    ),
    row.names = FALSE
)


# ------------------------------------------------------------
# 11. Save analysis summary
# ------------------------------------------------------------

analysis_summary <- data.frame(
    metric = c(
        "Number of genes",
        "Number of donors",
        "Number of pseudobulk samples",
        "Control samples",
        "IFN_beta samples",
        "Normalized expression source",
        "Pseudocount",
        "Analysis type"
    ),

    value = c(
        nrow(normalized_counts),
        length(donors),
        ncol(normalized_counts),
        sum(metadata$condition == "control"),
        sum(metadata$condition == "IFN_beta"),
        "DESeq2 size-factor-normalized counts",
        "1",
        "Descriptive paired donor-level analysis"
    )
)

write.csv(
    analysis_summary,
    file.path(
        output_dir,
        "donor_analysis_summary.csv"
    ),
    row.names = FALSE
)


# ------------------------------------------------------------
# 12. Print completion information
# ------------------------------------------------------------

cat("\n============================================\n")
cat("DONOR-LEVEL ANALYSIS COMPLETED\n")
cat("============================================\n")

cat("Project:", project_dir, "\n")
cat("Genes:", nrow(normalized_counts), "\n")
cat("Donors:", length(donors), "\n")
cat("Samples:", ncol(normalized_counts), "\n")

cat("\nDonor pairing:\n")
print(pair_table)

cat("\nOutput directory:\n")
cat(output_dir, "\n")

cat("\nGenerated files:\n")
print(
    list.files(
        output_dir,
        full.names = FALSE
    )
)

cat("\nTop 10 genes by absolute mean paired change:\n")
print(head(gene_summary, 10))

cat("\n============================================\n")
