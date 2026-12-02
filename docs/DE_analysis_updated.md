# Differential Expression Analysis

**Kang et al. IFN-β-stimulated PBMC scRNA-seq \| GSE96583, Batch 2**

*Working analysis record --- whole-PBMC pseudobulk DESeq2 completed;
interpretation and validation ongoing.*

## 1. Starting dataset

This analysis uses Batch 2 of the Kang et al. IFN-β-stimulated PBMC
single-cell RNA-seq dataset (GEO accession: **GSE96583**).

-   **GSM2560248:** control
-   **GSM2560249:** IFN-β stimulated (6-hour stimulation)

The comparison is between control and IFN-β-stimulated PBMC samples from
SLE donors. It is **not** an SLE-versus-healthy comparison.

  Processing stage                Genes    Cells
  ---------------------------- -------- --------
  Raw combined Batch 2 input     35,635   29,065
  After cell/gene QC             16,105   28,788
  After singlet selection        16,105   24,447

The raw input comprised 14,619 control cells and 14,446 IFN-β cells.
After QC, 28,788 cells remained. The singlet-only object contained
24,447 cells: 12,238 control and 12,209 IFN-β.

## 2. Preprocessing before differential expression

### 2.1 Cell-level QC and singlet selection

-   Cell-level QC metrics were calculated from the raw count matrices.
-   Potential cell outliers were identified separately within each
    condition using a **5-MAD rule** on `log1p(total_counts)` and
    `log1p(n_genes_by_counts)`. A cell was flagged if either metric fell
    outside its condition-specific limits.
-   Genes detected in fewer than **3 cells** were removed during
    cell-level QC.
-   Donor, stimulation and multiplet metadata were integrated.
-   The original stimulation label disagreed with GEO sample identity
    for some cells. Therefore, condition was assigned using GEO sample
    identity:
    -   GSM2560248 → `control`
    -   GSM2560249 → `IFN_beta`
-   The original stimulation label was retained separately for
    traceability.
-   Only cells labelled as singlets were retained for downstream
    pseudobulk analysis.

The resulting singlet object was `batch2_singlets.h5ad`. Raw integer
counts were preserved in `AnnData.layers["counts"]`.

### 2.2 Pseudobulk preparation

Raw counts were summed across cells for each donor-condition
combination. This generated **16 pseudobulk samples** (8 donors × 2
conditions), with one control and one IFN-β sample per donor.

-   Pseudobulk count matrix: **16,105 genes × 16 samples**
-   Pseudobulk metadata: **16 samples × 3 columns** (`donor_id`,
    `condition`, `n_cells`)

Aggregation was validated by confirming that the sum of all pseudobulk
counts exactly matched the sum of the original singlet raw counts:
**37,998,493** in each case.

Exports: - `results/pseudobulk/pseudobulk_counts.csv` -
`results/pseudobulk/pseudobulk_metadata.csv`

## 3. DESeq2 preparation and statistical model

Differential expression was run in R:

-   R **4.6.2**
-   DESeq2 **1.52.0**
-   Bioconductor **3.23**

Counts and metadata were imported, sample names were aligned exactly,
and the paired design was validated: each of the eight donors had
exactly one sample per condition.

### 3.1 Gene filtering for DESeq2

Genes with fewer than **10 total counts across all 16 pseudobulk
samples** were removed.

  Measure                          Number of genes
  ------------------------------ -----------------
  Genes before DE-level filter              16,105
  Genes retained                            13,361
  Genes removed                              2,744
  Percentage retained                       82.96%

This DE-level filter is distinct from the earlier cell-level filter that
retained genes detected in at least 3 cells.

### 3.2 Model design

The DESeq2 design was:

``` r
~ donor_id + condition
```

Donor is included as a blocking/fixed-effect term to account for
baseline differences between individuals. The coefficient
`condition_IFN_beta_vs_control` estimates the average stimulation effect
after accounting for donor.

-   Positive `log2FoldChange` means higher estimated expression in IFN-β
    than control.
-   Negative `log2FoldChange` means lower estimated expression in IFN-β
    than control.

No donor-by-condition interaction is included, so this model does not
estimate a separate treatment effect for each donor. It adjusts for
donor-associated baseline differences while estimating a common
treatment effect.

## 4. DESeq2 output and current results

DESeq2 completed size-factor estimation, gene-wise and final dispersion
estimation, negative-binomial model fitting, and Wald testing for the
condition coefficient.

### 4.1 Results summary

  Measure                                      Current result
  ------------------------------------------ ----------------
  Genes entering DESeq2 after count filter             13,361
  Genes with non-missing adjusted p-values             12,065
  Significant genes (`padj < 0.05`)                     3,410
  Significant genes with positive `log2FC`              1,861
  Significant genes with negative `log2FC`              1,549
  Genes with missing `padj`                             1,296

The top 20 genes ranked by adjusted p-value all had positive log2 fold
changes. This describes the strongest statistical ranking, not the
direction of every significant gene. Ranking by adjusted p-value is not
the same as ranking by absolute fold change.

The largest absolute log2 fold change seen in the inspected output was
approximately **+9.62**. Some very large estimates occur for genes with
low average abundance; these need normalized-count and donor-consistency
checks before interpretation.

### 4.2 Output files

-   `results/differential_expression/DESeq2_all_gene_results.csv` ---
    all tested genes.
-   `results/differential_expression/DESeq2_significant_genes.csv` ---
    genes with `padj < 0.05`.
-   `results/differential_expression/pseudobulk_dds_initial.rds` ---
    initial DESeqDataSet saved before model fitting.
-   `results/differential_expression/pseudobulk_dds_fitted.rds` ---
    fitted DESeqDataSet for downstream inspection.
-   `results/pseudobulk/pseudobulk_counts.csv` --- genes × pseudobulk
    samples.
-   `results/pseudobulk/pseudobulk_metadata.csv` --- donor, condition
    and cell count per sample.

## 5. Exploratory expression analysis and visualisation

Following DESeq2 model fitting, exploratory analyses were performed to
investigate overall sample-level variation and gene-expression patterns
across the eight paired donors.

### 5.1 Principal Component Analysis (PCA)

PCA was performed using variance-stabilized expression values obtained
from the fitted DESeq2 object.

-   Transformation: DESeq2 Variance Stabilizing Transformation (VST),
    using `blind = FALSE`.
-   Input: 13,361 genes across 16 pseudobulk samples.
-   Features used by `plotPCA()`: the 500 most variable genes
    (`ntop = 500`, default).
-   Samples were visualised using PC1 and PC2, with condition and donor
    identity retained as sample annotations.

  Component     Variance explained
  ----------- --------------------
  PC1                          85%
  PC2                           4%
  Combined                     89%

**Observations and interpretation:**

-   All eight control samples had positive PC1 scores, whereas all eight
    IFN-β samples had negative PC1 scores.
-   This indicates strong separation between treatment conditions along
    the first principal component.
-   The separation was observed across all eight donors.
-   PC2 captured a smaller proportion of variation (4%) and showed
    additional variation among samples.

The PCA suggests that treatment condition is a major source of variation
in the pseudobulk expression profiles. PCA is exploratory and does not
independently establish statistical significance. It also does not
identify the individual genes responsible for the separation.

Output: `figures/analysis/pseudobulk_PCA.png`

### 5.2 Heatmap of the top 30 differentially expressed genes

A heatmap was generated using the 30 genes with the smallest adjusted
p-values among significant DESeq2 results.

**Methodology:**

-   Gene selection: top 30 genes ranked by adjusted p-value.
-   Expression values: VST-transformed expression values.
-   Scaling: row-wise Z-score standardisation across all 16 samples.
-   Clustering: hierarchical clustering of genes and samples.
-   Sample annotations: donor identity and treatment condition.

**Observations:**

-   The selected genes predominantly showed higher relative expression
    in IFN-β samples than in control samples.
-   Expression patterns were broadly consistent across the eight donors.
-   The heatmap provided a visual representation of the
    treatment-associated expression patterns identified by differential
    expression analysis.

Output: `figures/analysis/top30_DEG_heatmap.png`

### 5.3 Balanced heatmap of upregulated and downregulated genes

A second heatmap was generated to visualise both directions of
differential expression.

**Gene selection:** - 15 most significant upregulated genes, ranked by
adjusted p-value. - 15 most significant downregulated genes, ranked by
adjusted p-value. - Total: 30 genes.

**Methodology:** - Expression values: VST-transformed expression
values. - Scaling: row-wise Z-score standardisation across the 16
samples. - Clustering: hierarchical clustering of genes and samples. -
Sample annotations: donor identity and treatment condition.

**Observations:** - The 15 upregulated genes generally showed higher
relative expression in IFN-β samples and lower relative expression in
control samples. - The 15 downregulated genes showed the opposite
pattern. - These patterns were broadly consistent across the eight
donors. - Donor-to-donor variation was still visible, particularly in
the relative expression intensities of individual samples. - The samples
showed strong clustering by treatment condition.

**Interpretation:**

The balanced heatmap suggests that IFN-β stimulation is associated with
both increased and decreased gene expression in PBMCs from SLE donors.
The consistency of the expression patterns across donors suggests a
broadly shared treatment-associated transcriptional response, despite
individual variation.

The genes were selected based on differential expression in the same
dataset. Therefore, the heatmap visualises the DESeq2 findings rather
than providing independent validation. Row-wise Z-scores show relative
expression within each gene and do not quantify absolute donor-specific
response magnitude.

Output: `figures/analysis/balanced_DEG_heatmap.png`

### 5.4 Volcano plot and candidate differentially expressed genes

A volcano plot was generated using all 12,065 genes with non-missing
adjusted p-values.

**Visualisation criteria:** - X-axis: log2 fold change (IFN-β vs
control). - Y-axis: −log10 adjusted p-value. - Statistical significance
threshold: adjusted p-value \< 0.05. - Fold-change threshold for colour
classification: absolute log2 fold change \> 1.

Genes meeting both thresholds were classified as strongly upregulated or
downregulated for visualisation.

  Category                                         Number of genes
  ---------------------------------------------- -----------------
  Upregulated (`log2FC > 1`, `padj < 0.05`)                    904
  Downregulated (`log2FC < −1`, `padj < 0.05`)                 450
  Not meeting both thresholds                               10,711

The volcano plot showed an asymmetric distribution, with more genes
meeting the upregulation threshold than the downregulation threshold.

**Selected labelled genes:** - **Upregulated:** IL1RN, ISG20, DRAP1,
NT5C3A, DYNLT1, DDX58 (RIG-I), IRF7, PARP14, NMI and IFI16. -
**Downregulated:** CLEC5A, VCAN, PID1, IER3, CD9, CD14, MCEMP1, OSM,
CXCL8 and INSIG1.

Several upregulated candidates, including ISG20, IRF7, DDX58 and IFI16,
are associated with innate immune and interferon-related biology. The
downregulated candidates include genes associated with immune-cell
functions and inflammatory signalling. These are candidates for further
investigation; their biological significance and pathway associations
require gene annotation and enrichment analysis.

The labelled genes were selected by adjusted p-value within each
direction; they are not necessarily the genes with the largest absolute
fold changes.

Output: `figures/analysis/volcano_plot_labelled.png`

### 5.5 Donor-level patterns and variation observed in heatmaps

The balanced heatmap containing the 15 most significant upregulated and
15 most significant downregulated genes was examined across all eight
paired donors.

**Observations:** - The upregulated gene group generally showed higher
relative expression in IFN-β samples than in their corresponding control
samples. - The downregulated gene group showed the opposite pattern. -
These opposing patterns were broadly consistent across all eight
donors. - Donor-specific differences in relative expression intensity
were visible. For example, some control samples, including those from
donors 107 and 1016, showed variation in expression patterns compared
with other donors.

**Interpretation:**

The heatmap suggests that the direction of the treatment-associated
expression response is broadly consistent across donors, despite
individual variation in baseline expression profiles. However, row-wise
Z-scores do not quantify the absolute magnitude of the response in each
donor. Differences in colour intensity should not be interpreted as
formal estimates of donor-specific treatment effects.

The current DESeq2 model (`~ donor_id + condition`) accounts for
donor-associated baseline differences but estimates a common treatment
effect. It does not formally test whether the magnitude of the IFN-β
response differs between donors. Paired donor-level expression analysis
and donor-specific response estimates are required to investigate
response heterogeneity quantitatively.

### 5.6 Combined interpretation of exploratory analyses

The PCA, heatmaps and volcano plot provide complementary views of the
differential expression results:

-   **PCA** demonstrates overall separation between control and IFN-β
    pseudobulk samples.
-   **The top-30 heatmap** illustrates expression patterns among the
    strongest statistically supported DE genes.
-   **The balanced heatmap** illustrates both upregulated and
    downregulated expression patterns across individual donors.
-   **The volcano plot** displays the relationship between estimated
    fold change and adjusted p-value across tested genes, and highlights
    selected candidate genes.

Together, these analyses suggest a strong and broadly consistent
transcriptional response associated with IFN-β stimulation across the
eight SLE donors. The results include both increased and decreased gene
expression.

These analyses are based on whole-PBMC pseudobulk data. Consequently,
the observed patterns may reflect both within-cell transcriptional
changes and differences in immune-cell composition. Cell-type-specific
analyses will be required to distinguish these possibilities.

## 6. Where we are in the analysis

The whole-PBMC pseudobulk DESeq2 model has been fitted and the all-gene
and significant-gene tables have been exported. PCA, heatmaps and a
volcano plot have also been generated and reviewed. We are now at the
**results interpretation and validation stage**, rather than the initial
DESeq2 setup stage.

### 6.1 Completed

-   Inspect top genes ranked by adjusted p-value.
-   Count significant upregulated and downregulated genes.
-   Inspect genes ranked by absolute log2 fold change.
-   Generate pseudobulk PCA and examine treatment-associated sample
    separation.
-   Generate a heatmap of the top 30 significant DE genes.
-   Generate a balanced heatmap of 15 upregulated and 15 downregulated
    genes.
-   Examine broad consistency of expression patterns across the eight
    donors.
-   Generate a volcano plot using adjusted p-values and fold-change
    thresholds.
-   Label selected upregulated and downregulated genes on the volcano
    plot.

### 6.2 Pending

-   Determine why 1,296 genes have missing adjusted p-values by checking
    missing raw p-values and independent filtering/outlier handling.
-   Summarise the log2FC distribution using significant genes with
    non-missing `padj`.
-   Inspect normalized expression across paired donors for selected
    genes.
-   Map Ensembl IDs to gene symbols using the dataset annotation and
    review annotation ambiguity.
-   Consider log2 fold-change shrinkage before interpreting extreme fold
    changes.
-   Quantitatively assess donor-specific treatment responses and
    response heterogeneity.
-   Perform GO enrichment analysis and GSEA to identify biological
    processes and pathways associated with the transcriptional response.
-   Later: perform cell-type-specific pseudobulk differential expression
    and assess donor-to-donor response heterogeneity.

## 7. Interpretation boundaries

-   This is an IFN-β stimulation comparison within SLE donor PBMCs, not
    an SLE-versus-healthy comparison.
-   Whole-PBMC pseudobulk can reflect both within-cell transcriptional
    changes and changes in cell-type proportions. The current model does
    not separate these effects.
-   The paired donor model adjusts for donor baseline differences but
    does not estimate donor-specific treatment effects.
-   PCA and heatmaps are exploratory visualisations; they do not replace
    gene-level statistical testing.
-   Heatmap row-wise Z-scores represent relative expression within each
    gene across the samples, not absolute expression or donor-specific
    fold changes.
-   The balanced heatmap genes were selected using the same DESeq2
    results being visualised, so the heatmap is not independent
    validation.
-   Statistical significance is not the same as biological importance.
    Fold change, expression abundance, donor consistency and pathway
    context should be considered together.
-   The volcano plot's `|log2FC| > 1` threshold is an additional
    visualisation/classification threshold; it is not the criterion used
    to define all 3,410 significant genes.

## 8. Reproducibility and documentation

The QC and pseudobulk preparation are documented in the project
notebooks and exported count/metadata files. Executable R code is
maintained in separate `.R` files; this Markdown document records the
dataset, rationale, results and analysis status.

Key analysis outputs are stored under `results/` and figures under
`figures/analysis/`. The fitted DESeq2 object,
`pseudobulk_dds_fitted.rds`, is used for downstream inspection and
VST-based visualisation.

This document should be updated as the remaining interpretation and
validation steps are completed.
