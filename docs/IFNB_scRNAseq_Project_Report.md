# Interferon-β-Induced Transcriptional Responses in PBMCs from Patients with Systemic Lupus Erythematosus

## An integrated single-cell RNA-sequencing, pseudobulk differential expression and pathway enrichment analysis

**Dataset:** Kang et al. — GSE96583, Batch 2
**Organism:** *Homo sapiens*
**Experimental conditions:** Control and IFN-β stimulation
**Stimulation duration:** 6 hours
**Biological replicates:** 8 paired SLE donors
**Analysis:** Single-cell RNA-seq, pseudobulk differential expression, donor-level response analysis and Gene Set Enrichment Analysis (GSEA)

---

# Abstract

Interferon signalling is an important component of the immune dysregulation associated with systemic lupus erythematosus (SLE). Type I interferons, particularly interferon-α and interferon-β, activate transcriptional programmes involving interferon-stimulated genes, innate immune signalling and immune-cell activation.

This project investigates the transcriptional response associated with IFN-β stimulation in peripheral blood mononuclear cells (PBMCs) from patients with SLE. The analysis uses Batch 2 of the Kang et al. single-cell RNA-sequencing dataset, available through the Gene Expression Omnibus under accession GSE96583. The experimental comparison consists of paired control and IFN-β-stimulated samples from eight SLE donors, with six hours of stimulation.

The computational workflow combines single-cell quality control, singlet selection, normalization, dimensionality reduction, clustering, marker-gene analysis and cell-type annotation with donor-aware pseudobulk differential expression analysis. Differential expression was performed using DESeq2 with a paired design accounting for donor identity. Pathway-level responses were investigated using Gene Set Enrichment Analysis against MSigDB Hallmark gene sets. Additional analyses examined paired donor expression responses, shared interferon leading-edge genes and differences in annotated cell-type proportions.

After quality control and singlet selection, 24,447 cells and 16,105 genes were retained for downstream single-cell analysis. Whole-PBMC pseudobulk analysis identified 3,410 differentially expressed genes at an adjusted p-value threshold of 0.05. GSEA identified strong positive enrichment of interferon-alpha and interferon-gamma response pathways. Sixty-seven genes were shared between the leading edges of these two pathways; all 67 were significant in the DESeq2 analysis and showed increased expression in all eight donors in the paired donor-level analysis.

The results support a strong and broadly consistent interferon-associated transcriptional response following IFN-β stimulation. The findings are interpreted in the context of whole-PBMC measurements, compositional effects, the small number of biological donors and the distinction between transcriptional cell states and changes in actual cell abundance.

---

# 1. Introduction

## 1.1 Systemic lupus erythematosus

Systemic lupus erythematosus is a chronic autoimmune disease characterized by immune dysregulation and the production of autoantibodies against self-antigens. The disease can affect multiple organ systems and is associated with complex interactions between innate and adaptive immune responses.

One important feature of SLE is the abnormal activation of interferon-associated immune pathways. Type I interferon signalling is frequently implicated in the disease and can influence immune-cell activation, antigen presentation and inflammatory responses.

## 1.2 Interferons and immune signalling

Interferons are cytokines involved in immune regulation and host defence. Type I interferons include interferon-α and interferon-β.

IFN-β stimulation can activate signalling pathways that alter the expression of numerous genes. These include interferon-stimulated genes involved in antiviral defence, nucleic-acid sensing, transcriptional regulation and immune signalling.

The expression of genes such as ISG15, MX1, IFIT-family genes and other interferon-associated transcripts can provide evidence of an activated interferon response.

Importantly, the expression of interferon-associated genes does not necessarily indicate that every immune cell has undergone the same response. Different cell populations can respond differently to stimulation.

## 1.3 Peripheral blood mononuclear cells

PBMCs are a heterogeneous population of circulating immune cells. They include:

- T lymphocytes
- B lymphocytes
- Natural killer cells
- Monocytes
- Dendritic cells
- Other minor blood-cell populations

Because PBMCs contain several immune-cell populations, bulk measurements can reflect both changes in gene expression within individual cell populations and differences in the proportions of cells contributing to the sample.

Single-cell RNA sequencing provides an opportunity to examine this cellular heterogeneity.

## 1.4 Why single-cell RNA sequencing?

Single-cell RNA sequencing measures gene expression at the individual-cell level.

Unlike conventional bulk RNA sequencing, it can be used to:

1. Identify transcriptionally distinct cell populations.
2. Examine differences in gene expression across cell populations.
3. Investigate treatment-associated transcriptional states.
4. Visualize cellular heterogeneity.
5. Examine the distribution of cell populations across experimental conditions.

In this project, single-cell analysis was used to characterize the PBMC landscape and explore cell-state differences associated with IFN-β stimulation.

## 1.5 Why pseudobulk differential expression?

Although single-cell measurements provide information at cellular resolution, individual cells from the same donor are not independent biological replicates.

Treating thousands of cells as independent replicates can lead to pseudoreplication and inflated statistical confidence.

Pseudobulk analysis addresses this issue by aggregating raw single-cell counts across cells belonging to the same biological sample.

The resulting dataset contains one expression profile for each donor-condition combination. This permits statistical modelling at the biological sample level.

In this project, pseudobulk aggregation produced 16 samples corresponding to eight donors, each with a control and IFN-β-stimulated sample.

---

# 2. Research objectives

## 2.1 Primary objective

To characterize the transcriptional response associated with six-hour IFN-β stimulation in PBMCs from patients with SLE using single-cell RNA sequencing and donor-aware pseudobulk differential expression analysis.

## 2.2 Specific objectives

1. Process and quality-control the Batch 2 single-cell count matrices.
2. Integrate donor, stimulation and multiplet metadata.
3. Identify and retain singlet cells for downstream analysis.
4. Perform normalization, dimensionality reduction and clustering.
5. Identify marker genes and annotate transcriptionally distinct cell populations.
6. Examine cell-type composition across control and stimulated conditions.
7. Aggregate raw counts by donor and condition.
8. Perform paired pseudobulk differential expression using DESeq2.
9. Investigate sample-level expression patterns using PCA and heatmaps.
10. Examine paired donor-level expression responses.
11. Perform Hallmark pathway enrichment analysis using GSEA.
12. Identify shared interferon-associated leading-edge genes.
13. Assess the consistency of the shared interferon response across donors.

## 2.3 Research questions

- What transcriptional changes are associated with IFN-β stimulation?
- Which genes show statistically significant differences between conditions?
- Are interferon-associated pathways enriched following stimulation?
- Are the observed expression responses consistent across the eight donors?
- Which cell populations and transcriptional states are represented in the dataset?
- Are there differences in the proportions of annotated cell populations between conditions?

---

# 3. Dataset and experimental design

## 3.1 Dataset source

The project uses the Kang et al. IFN-β-stimulated PBMC single-cell RNA-sequencing dataset.

**GEO accession:** GSE96583
**Organism:** *Homo sapiens*
**Technology:** 10x Genomics Chromium
**Selected dataset subset:** Batch 2

The analysis focuses on two GEO samples:

| GEO sample | Experimental condition |
|---|---|
| GSM2560248 | Control |
| GSM2560249 | IFN-β stimulated |

The stimulation duration was six hours.

## 3.2 Experimental design

The dataset contains PBMC samples from eight SLE donors.

Each donor contributes two conditions:

- Control
- IFN-β stimulated

This produces eight paired comparisons and 16 donor-condition samples.

| Experimental feature | Description |
|---|---|
| Biological donors | 8 |
| Conditions | 2 |
| Samples per donor | 2 |
| Total donor-condition samples | 16 |
| Stimulation | IFN-β |
| Stimulation duration | 6 hours |
| Biological design | Paired |

The comparison is between control and IFN-β-stimulated PBMCs from SLE donors.

**This is not an SLE-versus-healthy comparison.** The analysis investigates a stimulation-associated response within the SLE donor samples.

## 3.3 Raw data structure

The raw Batch 2 input consisted of gene-expression matrices and associated barcode and gene annotation files.

The files included:

- `GSE96583_batch2.genes.tsv.gz`
- `GSM2560248`-associated barcode and matrix files
- `GSM2560249`-associated barcode and matrix files
- `GSE96583_RAW.tar`
- Additional compressed matrix and barcode files

The gene annotation file contained 35,635 genes.

The two raw sample matrices contained:

| Condition | Initial cells |
|---|---:|
| Control | 14,619 |
| IFN-β | 14,446 |
| **Total** | **29,065** |

The matrices were processed into a combined single-cell dataset for downstream analysis.

---

# 4. Computational environment and project organization

## 4.1 Computational environment

The analysis used a macOS environment on an Apple Silicon machine.

The recorded environment included:

- Python 3.11
- Scanpy 1.11.5
- AnnData
- MNE was used in a separate EEG project and is not part of this analysis.
- R 4.6.2
- DESeq2 1.52.0
- Bioconductor 3.23
- clusterProfiler 4.20.3
- msigdbr 26.1.1
- enrichplot
- org.Hs.eg.db 3.23.1

The exact versions of all Python dependencies and all plotting packages should be taken from the final environment records rather than inferred.

## 4.2 Project directory

The consolidated project directory is stored on the external SSD:

`/Volumes/ghamsini/Hamsini_Documents/projects/ifnb_scrna`

The project was reorganized to maintain a clear separation between raw data, processed data, analysis scripts, figures and results.

```text
ifnb_scrna/
│
├── data/
│   └── raw/
│
├── docs/
│
├── figures/
│   ├── analysis/
│   └── qc/
│
├── notebooks_archive/
│
├── r_workspace/
│
├── results/
│   ├── differential_expression/
│   ├── logs/
│   ├── processed/
│   ├── pseudobulk/
│   ├── tables/
│   └── donor_analysis/
│
├── scripts/
│
└── reproducibility_test/
```

Raw source files were retained as backups. Subsequent analysis was consolidated into the SSD project directory.

---

# 5. Single-cell quality control and preprocessing

## 5.1 Construction of the single-cell dataset

The raw gene-expression matrices were loaded and combined into an AnnData object.

AnnData provides a structured representation of single-cell data, including:

- The expression matrix.
- Cell-level metadata in `obs`.
- Gene-level metadata in `var`.
- Additional data layers.
- Dimensionality-reduction results.
- Neighbour graphs and other analysis outputs.

The combined dataset initially contained 29,065 cells and 35,635 genes.

## 5.2 Quality-control metrics

Cell-level quality-control metrics were calculated to assess sequencing depth and gene detection.

The analysis included:

- Total counts per cell.
- Number of detected genes per cell.
- Additional cell-level expression metrics.
- Mitochondrial-related metrics where available.

The QC notebook generated diagnostic visualizations, including:

- Histograms of QC measurements.
- Violin plots.
- Total counts versus detected genes.

The dataset did not provide a reliable mitochondrial expression measurement for the analysis, so mitochondrial QC should not be interpreted as an established filtering criterion.

## 5.3 Outlier detection using the 5-MAD method

Potential outlier cells were identified separately within each experimental condition.

The analysis used the median absolute deviation (MAD) method on:

- `log1p(total_counts)`
- `log1p(n_genes_by_counts)`

For a measurement \(x\), the median absolute deviation is:

\[
MAD = median(|x_i - median(x)|)
\]

A five-MAD threshold was used to identify unusually low or high observations.

Cells were flagged when either of the two metrics fell outside the condition-specific limits.

Using condition-specific thresholds avoids applying one common distributional threshold to both conditions.

## 5.4 Gene filtering

Genes detected in fewer than three cells were removed during the cell-level QC stage.

This filtering step is distinct from the later pseudobulk gene filter used by DESeq2.

## 5.5 Metadata integration

Donor, stimulation and multiplet metadata were integrated into the AnnData object.

An important data-integrity issue was identified: the original stimulation labels disagreed with GEO sample identity for some cells.

To avoid assigning conditions using inconsistent labels, condition was assigned using the GEO sample identity:

- GSM2560248 → `control`
- GSM2560249 → `IFN_beta`

The original stimulation label was retained separately for traceability.

## 5.6 Singlet selection

Only cells labelled as singlets were retained for the downstream pseudobulk analysis.

This removed cells labelled as multiplets and produced the singlet-only AnnData object.

Raw integer counts were preserved in:

`AnnData.layers["counts"]`

Preserving raw counts was important because pseudobulk aggregation and DESeq2 require count data rather than log-normalized expression values.

## 5.7 Cell-processing summary

| Processing stage | Genes | Cells |
|---|---:|---:|
| Raw combined input | 35,635 | 29,065 |
| After cell and gene QC | 16,105 | 28,788 |
| After singlet selection | 16,105 | 24,447 |

The singlet-only object contained:

- 12,238 control cells.
- 12,209 IFN-β cells.

The resulting dataset was approximately balanced by condition.

---

# 6. Single-cell expression analysis

## 6.1 Normalization and log transformation

The singlet dataset was processed for exploratory single-cell analysis.

The workflow included library-size normalization and log transformation.

The resulting normalized object was saved separately from the raw-count object.

The project contains intermediate AnnData checkpoints:

- `batch2_singlets.h5ad`
- `batch2_log_normalized.h5ad`
- `batch2_hvg_umap_leiden.h5ad`
- `batch2_clustered.h5ad`
- `batch2_celltype_annotated.h5ad`

The exact normalization target sum, scaling settings and HVG selection parameters should be transcribed from the executable analysis notebook.

## 6.2 Highly variable genes

Highly variable gene selection was used to identify genes with substantial variation across cells.

The final annotated object contains 2,000 highly variable genes for the clustering analysis.

The complete gene expression information was retained in the raw representation, which contained 16,105 genes.

## 6.3 Principal component analysis

PCA was used to reduce the dimensionality of the expression data and capture major axes of variation.

The resulting principal components were used as the basis for downstream neighbourhood construction.

A separate cumulative variance plot was saved:

`figures/qc/pca_cumulative_variance.png`

The precise number of PCs used for the neighbour graph should be confirmed from the notebook.

## 6.4 Neighbourhood graph

A nearest-neighbour graph was constructed to represent relationships between cells in the reduced-dimensionality space.

This graph provided the input for UMAP visualization and Leiden clustering.

## 6.5 UMAP visualization

Uniform Manifold Approximation and Projection (UMAP) was used to visualize the single-cell dataset in two dimensions.

The project generated UMAP plots grouped by:

- Leiden cluster.
- Experimental condition.
- Donor identity.

Files:

- `figures/analysis/umap_leiden.png`
- `figures/analysis/umap_condition.png`
- `figures/analysis/umap_donor.png`

UMAP provides a visualization of transcriptional similarity. Distances in the two-dimensional embedding should not be interpreted as direct measurements of biological distance.

## 6.6 Leiden clustering

Leiden clustering was used to identify transcriptionally distinct groups of cells.

The resulting clusters were examined using marker-gene expression.

The precise clustering resolution and neighbourhood parameters should be recovered from the executable notebook before the methods section is considered final.

---

# 7. Marker-gene analysis and cell-type annotation

## 7.1 Identification of cluster markers

Marker genes were examined to characterize the transcriptional identity of each Leiden cluster.

The project generated:

- `results/tables/all_cluster_marker_genes.csv`
- `results/tables/top15_markers_per_cluster.csv`
- `figures/analysis/leiden_cluster_markers.csv`

Marker genes were evaluated using their expression patterns and known associations with immune-cell populations.

## 7.2 Cell-type annotations

The final annotated dataset contained 24,447 cells and 15 annotated cell types.

| Annotated cell type | Number of cells |
|---|---:|
| CD4 T cells | 4,818 |
| IFN-responsive T cells | 4,340 |
| IFN-activated monocytes | 2,913 |
| Classical monocytes | 2,911 |
| Cytotoxic CD8 T cells | 2,417 |
| NK cells | 1,787 |
| Activated/memory-like B cells | 1,160 |
| Naive B cells | 1,149 |
| FCGR3A+ monocytes | 1,066 |
| Activated T cells | 831 |
| Platelets | 343 |
| Activated APC-like cells | 310 |
| Conventional DCs (cDC2-like) | 214 |
| Plasmacytoid DCs | 106 |
| Erythroid cells | 82 |
| **Total** | **24,447** |

## 7.3 Marker validation

Several cluster annotations were examined using marker-gene evidence.

### T-cell populations

CD4 T-cell identity was supported by markers including:

- CD3D
- LCK
- MAL
- LTB
- CD27

The cytotoxic CD8 T-cell cluster showed expression of:

- CD8A
- CD8B
- CCL5
- NKG7
- GZMB
- GZMH
- EOMES

The IFN-responsive T-cell cluster showed T-cell-associated markers alongside interferon-associated genes, including:

- CCR7
- SELL
- GIMAP4
- GIMAP5
- IFI6
- ISG15
- IFIT3

The activated T-cell cluster showed expression of activation-associated markers, including:

- NR4A2
- ICOS
- CD69
- IL7R

The dot plot supported T-cell identity, although the exact CD4/CD8 subtype of this cluster was not conclusively established.

### Monocyte populations

Classical monocytes were supported by:

- CD14
- S100A8
- VCAN
- CLEC5A
- IL1B
- OSM

The IFN-activated monocyte population showed expression of:

- CCL8
- CXCL10
- CXCL11
- IDO1
- APOBEC3A
- IL1RN
- ISG15
- IFITM3

FCGR3A+ monocytes showed markers including:

- FCGR3A
- MS4A7
- MS4A4A
- LST1
- AIF1
- C1QA
- C1QB
- SIGLEC10

Two Leiden clusters were combined under the FCGR3A+ monocyte annotation.

### B-cell populations

The activated/memory-like B-cell annotation was supported by:

- CD79A
- CD19
- MS4A1
- BLNK
- BANK1
- CD74
- TNFRSF13B

The naive B-cell population showed:

- TCL1A
- FCRLA
- TNFRSF13C
- CD79A
- CD79B
- MS4A1

### NK cells

NK-cell identity was supported by:

- GNLY
- NKG7
- PRF1
- GZMB
- GZMA
- KLRC1
- KLRF1

## 7.4 Annotation limitations

The annotation process identified several populations whose transcriptional states were strongly associated with interferon response.

In particular, IFN-responsive T cells and IFN-activated monocytes may represent treatment-associated transcriptional states rather than entirely separate stable lineages.

The annotation also largely followed Leiden cluster assignments, with two clusters combined for FCGR3A+ monocytes.

Consequently, cell-type labels should be interpreted as working transcriptional annotations supported by marker-gene evidence.

They do not independently establish lineage conversion, cellular expansion or differentiation.

---

# 8. Cell-type composition analysis

## 8.1 Objective

The cell-composition analysis examined whether the relative proportions of annotated cell populations differed between control and IFN-β-stimulated samples.

Because the experimental design was paired, the analysis compared the two conditions within each donor.

## 8.2 Calculation of cell-type proportions

For each donor-condition sample, the number of cells assigned to each annotated cell type was counted.

The percentage of each cell type was calculated as:

\[
\text{Cell-type proportion} =
\frac{\text{Cells assigned to cell type}}
{\text{Total cells in sample}}
\times 100
\]

Paired differences were then calculated:

\[
\Delta \text{proportion} =
\text{IFN-}\beta\text{ percentage}
-
\text{Control percentage}
\]

The resulting differences are expressed in percentage points.

## 8.3 Statistical analysis

For each cell type, paired differences across the eight donors were evaluated using the two-sided Wilcoxon signed-rank test.

The Benjamini–Hochberg procedure was used to adjust for testing across 15 cell types.

## 8.4 Results

Eight annotated cell populations showed statistically significant paired differences after multiple-testing correction.

| Cell type | Mean difference (percentage points) | Direction across donors | Adjusted p-value |
|---|---:|---|---:|
| Activated/memory-like B cells | +8.52 | Increased in 8/8 | 0.01465 |
| CD4 T cells | −33.56 | Decreased in 8/8 | 0.01465 |
| Classical monocytes | −25.45 | Decreased in 8/8 | 0.01465 |
| Conventional DCs | −1.93 | Decreased in 8/8 | 0.01465 |
| IFN-activated monocytes | +25.26 | Increased in 8/8 | 0.01465 |
| IFN-responsive T cells | +33.42 | Increased in 8/8 | 0.01465 |
| Naive B cells | −8.05 | Decreased in 8/8 | 0.01465 |
| Platelets | −0.43 | Decreased in 8/8 | 0.01465 |

The remaining seven cell types did not show statistically significant differences after correction.

## 8.5 Interpretation

The largest differences involved the IFN-responsive T-cell and IFN-activated monocyte annotations, both of which increased in relative proportion across all eight donors.

Conversely, the CD4 T-cell and classical monocyte annotations decreased in relative proportion across all eight donors.

These patterns are consistent with a substantial shift in the distribution of transcriptionally defined cell states following stimulation.

However, cell-type proportions are compositional: an increase in the proportion of one population can reduce the relative proportions of other populations even without an absolute decrease in their cell numbers.

Furthermore, the IFN-associated annotations are based partly on stimulation-related gene-expression states.

Therefore, these results should be described as differences in **annotated cell-type proportions**, not proof of biological expansion or depletion of specific lineages.

## 8.6 Outputs

- `results/tables/cell_composition_wilcoxon_results.csv`
- `results/tables/cell_composition_paired_differences.csv`
- `results/tables/cell_composition_sample_percentages.csv`
- `figures/analysis/cell_composition_paired_changes.png`
- `figures/analysis/condition_composition_by_cluster.png`

---

# 9. Pseudobulk count aggregation

## 9.1 Rationale

Single-cell RNA-sequencing produces expression measurements for thousands of cells, but cells from the same donor are not independent biological replicates.

To perform donor-aware differential expression analysis, raw counts were aggregated by donor and experimental condition.

This generated one pseudobulk expression profile per donor-condition combination.

## 9.2 Aggregation procedure

Raw integer counts were summed across singlet cells belonging to the same donor and condition.

The aggregation generated:

- Eight control pseudobulk samples.
- Eight IFN-β pseudobulk samples.
- Sixteen total pseudobulk samples.

The resulting count matrix contained:

**16,105 genes × 16 samples.**

The metadata contained:

- `donor_id`
- `condition`
- `n_cells`

## 9.3 Count conservation validation

The aggregation was validated by comparing the total number of counts in the original singlet count matrix with the total count sum in the pseudobulk matrix.

Both totals were:

**37,998,493 counts.**

This confirmed that the pseudobulk aggregation preserved the total count sum.

## 9.4 Output files

- `results/pseudobulk/pseudobulk_counts.csv`
- `results/pseudobulk/pseudobulk_metadata.csv`

---

# 10. Differential expression analysis using DESeq2

## 10.1 Objective

The objective was to identify genes showing statistically significant expression differences between control and IFN-β-stimulated PBMC samples while accounting for paired donor identity.

## 10.2 Statistical model

Differential expression was performed using DESeq2.

The design formula was:

```r
~ donor_id + condition
```

The donor term accounts for baseline differences between individuals.

The condition term estimates the average IFN-β stimulation-associated expression difference after accounting for donor.

The primary contrast was:

`condition_IFN_beta_vs_control`

Positive log2 fold change values indicate higher estimated expression under IFN-β stimulation.

Negative values indicate lower estimated expression under IFN-β stimulation.

The model does not include a donor-by-condition interaction. It therefore estimates a common treatment effect rather than a separate formal treatment coefficient for each donor.

## 10.3 Gene filtering

Genes with fewer than ten total counts across all 16 pseudobulk samples were removed.

| Filtering measure | Number of genes |
|---|---:|
| Genes before filtering | 16,105 |
| Genes retained | 13,361 |
| Genes removed | 2,744 |
| Percentage retained | 82.96% |

This filtering threshold is separate from the earlier single-cell filtering criterion of retaining genes detected in at least three cells.

## 10.4 DESeq2 fitting

The DESeq2 workflow included:

1. Importing the count matrix and sample metadata.
2. Aligning sample names.
3. Validating the paired donor-condition design.
4. Applying the total-count gene filter.
5. Constructing the DESeqDataSet.
6. Estimating size factors.
7. Estimating gene-wise and final dispersions.
8. Fitting the negative-binomial model.
9. Performing Wald testing for the IFN-β versus control contrast.
10. Exporting the complete and significant-gene result tables.

The analysis was run using:

- R 4.6.2
- DESeq2 1.52.0
- Bioconductor 3.23

## 10.5 Differential expression results

| Measure | Result |
|---|---:|
| Genes entering DESeq2 | 13,361 |
| Genes with valid adjusted p-values | 12,065 |
| Genes with missing adjusted p-values | 1,296 |
| Significant genes, adjusted p-value < 0.05 | 3,410 |
| Significant genes with positive log2FC | 1,861 |
| Significant genes with negative log2FC | 1,549 |

The analysis identified a substantial number of genes with statistically significant differences between the two conditions.

The direction of expression change was determined from the sign of the estimated log2 fold change.

## 10.6 Volcano plot

Volcano plots were generated using genes with non-missing adjusted p-values.

The visualization used:

- X-axis: log2 fold change.
- Y-axis: negative log10 adjusted p-value.
- Statistical significance threshold: adjusted p-value < 0.05.
- Fold-change threshold for visual classification: absolute log2 fold change > 1.

| Visualization category | Number of genes |
|---|---:|
| Upregulated, log2FC > 1 and adjusted p-value < 0.05 | 904 |
| Downregulated, log2FC < −1 and adjusted p-value < 0.05 | 450 |
| Not meeting both thresholds | 10,711 |

Selected labelled upregulated genes included:

- IL1RN
- ISG20
- DRAP1
- NT5C3A
- DYNLT1
- DDX58
- IRF7
- PARP14
- NMI
- IFI16

Selected labelled downregulated genes included:

- CLEC5A
- VCAN
- PID1
- IER3
- CD9
- CD14
- MCEMP1
- OSM
- CXCL8
- INSIG1

Output files:

- `figures/analysis/volcano_plot.png`
- `figures/analysis/volcano_plot_labelled.png`

## 10.7 Heatmap analysis

A balanced heatmap was generated using the 15 most significant upregulated and 15 most significant downregulated genes.

The visualization showed opposing expression patterns across the two experimental conditions.

The upregulated group generally showed higher relative expression in IFN-β samples, while the downregulated group showed the opposite pattern.

These patterns were broadly consistent across donors, although individual differences in expression intensity remained visible.

The heatmap used row-wise Z-score normalization. Consequently, it represents relative expression patterns within each gene rather than absolute expression magnitude.

Output:

`figures/analysis/balanced_DEG_heatmap.png`

---

# 11. Pseudobulk exploratory expression analysis

## 11.1 Principal component analysis

Variance-stabilizing transformation was performed using the fitted DESeq2 object with:

```r
vst(dds, blind = FALSE)
```

The PCA visualization used the 500 most variable genes.

The recorded variance explained was:

| Component | Variance explained |
|---|---:|
| PC1 | 85% |
| PC2 | 4% |
| Combined | 89% |

All eight control samples had positive PC1 scores, while all eight IFN-β samples had negative PC1 scores.

This indicates strong separation by experimental condition along the first principal component.

PCA is an exploratory visualization and does not replace the paired differential expression model.

Output:

`figures/qc/pca_cumulative_variance.png`

## 11.2 Interpretation of sample-level patterns

The PCA and heatmap analyses provide complementary views of the transcriptional response.

PCA demonstrates overall sample-level separation between conditions.

The heatmaps show relative expression patterns among selected differentially expressed genes.

Together, these results indicate a strong treatment-associated transcriptional response across the paired donor samples.

However, whole-PBMC measurements can reflect both within-cell transcriptional changes and differences in cellular composition.

---

# 12. Donor-level paired expression analysis

## 12.1 Objective

The donor-level analysis was performed to examine how expression changes were distributed across the eight individual donors.

The DESeq2 model estimates a common treatment-associated effect after accounting for donor identity. It does not independently estimate a treatment coefficient for each donor.

A separate descriptive paired analysis was therefore performed.

## 12.2 Data source

The donor-level analysis used DESeq2 size-factor-normalized counts.

The analysis used a pseudocount of one before calculating log-scale paired expression differences.

The project contained:

- `donor_level_paired_expression_long.csv`
- `donor_level_response_summary.csv`
- `donor_analysis_summary.csv`

The analysis was descriptive and intended to assess donor-level consistency.

## 12.3 Interpretation

Donor-level expression analysis complements the DESeq2 model by showing whether the observed direction of expression change is shared across individuals.

It does not replace formal donor-by-condition interaction modelling.

The use of a pseudocount can influence fold-change estimates for genes with low baseline expression. Consequently, very large donor-level fold changes should be interpreted alongside expression abundance.

---

# 13. Gene Set Enrichment Analysis

## 13.1 Objective

Differential expression identifies individual genes, but coordinated biological responses may involve groups of genes acting within the same pathway.

GSEA was used to investigate whether predefined biological gene sets were enriched toward the positive or negative ends of the ranked differential expression results.

## 13.2 Ranked gene list

The complete differential expression result was used to construct the ranked gene list.

Genes were ranked using the signed DESeq2 Wald statistic.

This approach retains both the direction and strength of the differential expression evidence.

The ranked list contained:

- 13,357 unique gene symbols.
- 5,929 positive-ranked genes.
- 7,428 negative-ranked genes.

The ranked list was not restricted to statistically significant genes.

## 13.3 Gene-set collection

The analysis used the MSigDB Hallmark gene-set collection.

The collection contained 50 Hallmark pathways, of which 49 were tested in the reported analysis.

The analysis used:

- clusterProfiler 4.20.3
- msigdbr 26.1.1
- enrichplot
- org.Hs.eg.db 3.23.1

## 13.4 GSEA sensitivity analysis

GSEA was evaluated using three sample-size settings:

- 101
- 501
- 1001

The purpose was to examine the stability of pathway enrichment estimates across runs.

The normalized enrichment scores were highly similar across the three runs.

The number of pathways meeting the adjusted p-value threshold differed:

| GSEA setting | Significant pathways |
|---|---:|
| 101 | 10 |
| 501 | 16 |
| 1001 | 11 |

Ten pathways were significant in all three runs.

The difference in the number of significant pathways indicates that pathway significance should be interpreted with the sensitivity analysis in mind.

The convergence analysis is a computational stability assessment, not an independent biological validation.

## 13.5 Major enriched pathways

The convergence results showed strong positive enrichment of interferon-associated pathways.

Selected results from the convergence analysis:

| Hallmark pathway | NES | Adjusted p-value |
|---|---:|---:|
| Interferon-gamma response | +2.645369 | 3.15 × 10⁻⁵² |
| Interferon-alpha response | +2.645558 | 1.74 × 10⁻⁴⁴ |
| Inflammatory response | +1.802569 | 1.56 × 10⁻⁵ |
| Complement | +1.752769 | 5.81 × 10⁻⁵ |
| Allograft rejection | +1.719602 | 6.25 × 10⁻⁵ |
| TNFA signalling via NF-κB | +1.669941 | 2.03 × 10⁻⁴ |
| Apoptosis | +1.714465 | 6.81 × 10⁻⁴ |
| IL2-STAT5 signalling | +1.610752 | 2.29 × 10⁻³ |
| Epithelial-mesenchymal transition | −1.597086 | 3.85 × 10⁻³ |
| Angiogenesis | −1.889992 | 6.90 × 10⁻³ |
| Apical junction | −1.416354 | 4.77 × 10⁻² |

A positive normalized enrichment score indicates enrichment toward the positive end of the ranked gene list, corresponding here to genes with higher estimated expression under IFN-β stimulation.

A negative normalized enrichment score indicates enrichment toward the negative end of the ranked list.

The strongest enrichment was observed for the interferon-gamma and interferon-alpha response gene sets.

Although the experiment used IFN-β stimulation, enrichment of Hallmark interferon-alpha and interferon-gamma response gene sets indicates overlap with broader interferon-associated transcriptional programmes. It does not mean that the experiment directly stimulated cells with IFN-α or IFN-γ.

## 13.6 GSEA visualizations

The project generated:

- `figures/analysis/GSEA_Hallmark_dotplot.png`
- `figures/analysis/GSEA_IFN_alpha_curve.png`
- `figures/analysis/GSEA_IFN_gamma_curve.png`

The enrichment curves for interferon-alpha and interferon-gamma were inspected and showed strong positive enrichment.

---

# 14. Leading-edge analysis and shared interferon genes

## 14.1 Objective

The leading-edge subset contains genes that contribute most strongly to the enrichment signal of a gene set.

The leading-edge analysis was used to identify genes shared between the Hallmark interferon-alpha and interferon-gamma response pathways.

## 14.2 Leading-edge overlap

The reported leading-edge sets contained:

| Gene set | Leading-edge genes |
|---|---:|
| Interferon-alpha response | 87 |
| Interferon-gamma response | 135 |
| Shared genes | 67 |

The overlap consisted of 67 genes.

These genes were retained for downstream examination of their differential expression and donor-level consistency.

## 14.3 Shared interferon-associated genes

The 67 shared genes were:

ADAR, B2M, BATF2, BST2, CASP1, CASP8, CD74, CMPK2, CMTR1, CXCL10, CXCL11, DDX60, DHX58, EIF2AK2, EPSTI1, GBP4, HELZ2, HERC6, IFI27, IFI35, IFI44, IFI44L, IFIH1, IFIT2, IFIT3, IFITM2, IFITM3, IL15, IRF1, IRF2, IRF7, IRF9, ISG15, ISG20, LAP3, LGALS3BP, LY6E, MX1, NMI, OASL, OGFR, PARP12, PARP14, PLSCR1, PNPT1, PSMA3, PSMB8, PSMB9, PSME1, PSME2, RIPK2, RSAD2, RTP4, SAMD9L, SLC25A28, SP110, STAT2, TAP1, TDRD7, TRAFD1, TRIM14, TRIM21, TRIM25, TRIM26, TXNIP, UBE2L6 and USP18.

## 14.4 Differential expression of shared genes

All 67 shared leading-edge genes were significant in the DESeq2 analysis at adjusted p-value < 0.05.

The paired donor-level analysis showed that all 67 genes had increased expression in all eight donors.

| Measure | Result |
|---|---:|
| Shared interferon genes | 67 |
| Significant by DESeq2 | 67 |
| Increased in all eight donors | 67 |
| Decreased in all eight donors | 0 |
| Genes with all eight donor responses positive | 67 |

This provides convergent evidence from pathway enrichment, differential expression and donor-level paired expression analysis.

## 14.5 Selected genes

Selected genes with strong DESeq2 evidence included:

| Gene | log2 fold change | Wald statistic |
|---|---:|---:|
| ISG20 | +4.117 | 35.95 |
| IRF7 | +3.416 | 32.98 |
| PARP14 | +2.690 | 32.48 |
| NMI | +2.494 | 31.19 |
| SAMD9L | +3.875 | 27.49 |
| IFI35 | +3.618 | 26.88 |
| SP110 | +2.656 | 26.70 |
| BST2 | +2.486 | 26.22 |
| EPSTI1 | +3.593 | 25.44 |
| UBE2L6 | +2.695 | 25.39 |

These genes represent selected examples from the shared interferon-associated response.

## 14.6 Donor-level response consistency

The average paired log2 expression change across the 67 shared genes was calculated for each donor.

| Donor | Average paired log2 change |
|---|---:|
| 107 | 3.968040 |
| 101 | 3.528882 |
| 1244 | 3.458277 |
| 1488 | 3.395360 |
| 1256 | 3.091116 |
| 1039 | 3.028345 |
| 1015 | 3.012906 |
| 1016 | 2.627558 |

All eight donor-level averages were positive.

These values are descriptive summaries rather than inferential tests of differences between donors.

## 14.7 Shared-gene heatmap

A heatmap was generated using paired donor-level expression changes for the 67 shared interferon genes.

The final visualization used a symmetric colour scale centred at zero.

The observed values ranged from approximately 0.1504 to 12.0664.

All 536 gene-donor paired values were positive.

Output:

`figures/analysis/GSEA_shared_interferon_heatmap_final.png`

The heatmap demonstrates the consistency of the direction of the shared interferon-associated response across donors. It should not be interpreted as independent validation because the genes were selected from the same differential expression and enrichment analysis.

---

# 15. Integrated interpretation

## 15.1 Strong interferon-associated transcriptional response

The strongest finding from the analysis is the enrichment of interferon-associated transcriptional programmes following IFN-β stimulation.

The Hallmark interferon-alpha and interferon-gamma response pathways showed strong positive enrichment.

The shared leading-edge analysis identified 67 genes that were significant in DESeq2 and increased in all eight donors.

The agreement between these analyses supports a broad and consistent interferon-associated response.

## 15.2 Inflammatory and immune signalling

Additional enriched pathways included inflammatory response, complement, TNFA signalling via NF-κB and IL2-STAT5 signalling.

These findings suggest that the transcriptional response extends beyond a narrow set of interferon-stimulated genes.

They should nevertheless be interpreted as pathway-level associations rather than direct evidence that every component of each pathway is activated in every cell type.

## 15.3 Cellular heterogeneity

Single-cell analysis identified multiple immune-cell populations and transcriptional states.

The IFN-responsive T-cell and IFN-activated monocyte annotations were particularly prominent in the cell-composition analysis.

These observations are consistent with the presence of distinct interferon-associated transcriptional states in the stimulated dataset.

However, because annotations can reflect stimulation-associated expression states, the observed proportions cannot be equated directly with absolute changes in immune-cell abundance.

## 15.4 Donor consistency

The paired experimental design allowed the analysis to account for donor-associated baseline expression differences.

The shared interferon leading-edge genes showed increased paired expression in all eight donors.

This supports the reproducibility of the direction of the interferon-associated response within the analysed donor cohort.

The sample size remains eight biological donors, and the analysis does not establish how the response generalizes to all individuals with SLE.

---

# 16. Limitations

## 16.1 Small number of biological donors

The analysis included eight donors. Although each donor contributed paired samples, the number of independent biological replicates remains limited.

## 16.2 Whole-PBMC pseudobulk analysis

The pseudobulk analysis aggregated counts across all retained PBMC singlets.

Consequently, the estimated treatment-associated expression changes can reflect both:

- Changes in gene expression within cells.
- Differences in the proportions of cell populations contributing to the samples.

The current whole-PBMC model does not separate these effects.

## 16.3 No donor-by-condition interaction in DESeq2

The design `~ donor_id + condition` accounts for donor baseline differences but does not formally estimate donor-specific treatment effects.

The donor-level paired expression analysis is descriptive and should not be presented as a formal interaction test.

## 16.4 Cell-type annotation uncertainty

Cell-type labels were derived from cluster-level marker expression.

Some annotations, particularly activation-associated and interferon-associated populations, may represent transcriptional states rather than distinct stable lineages.

## 16.5 Compositional cell proportions

The cell-composition analysis uses relative proportions.

A change in the percentage of a cell population does not establish a corresponding change in its absolute cell number.

## 16.6 GSEA sensitivity

The number of significant pathways differed across the three GSEA sample-size settings.

Pathway significance should therefore be interpreted with the convergence and sensitivity results in mind.

## 16.7 Leading-edge analysis is not independent validation

The 67 shared interferon genes were selected from the same ranked differential expression results used for GSEA.

Their consistency across donors strengthens the descriptive interpretation but does not constitute independent external validation.

## 16.8 Extreme expression estimates

Large log2 fold changes can occur for genes with low baseline abundance.

Such estimates should be interpreted alongside normalized expression, uncertainty and donor consistency.

---

# 17. Future directions

Potential extensions include:

1. Cell-type-specific pseudobulk differential expression.
2. Formal donor-by-condition interaction modelling.
3. Independent validation using another IFN-stimulation dataset.
4. Comparison of IFN-β-associated responses with IFN-α or IFN-γ datasets.
5. Investigation of specific interferon-response regulators.
6. More detailed validation of activated and interferon-responsive cell annotations.
7. Methods that account explicitly for compositional changes in cell populations.
8. Functional investigation of the shared 67-gene interferon response.

These are proposed extensions and should not be described as completed analyses.

---

# 18. Conclusion

This project integrated single-cell RNA-sequencing analysis, donor-aware pseudobulk differential expression and pathway enrichment to investigate IFN-β-associated transcriptional responses in PBMCs from patients with SLE.

The single-cell workflow retained 24,447 singlet cells and identified 15 annotated cell populations. Whole-PBMC pseudobulk analysis across eight paired donors identified 3,410 genes with adjusted p-values below 0.05.

GSEA identified strong positive enrichment of interferon-alpha and interferon-gamma response pathways. Leading-edge analysis identified 67 shared genes, all of which were significant in DESeq2 and showed increased paired expression across all eight donors.

The results support a strong and broadly consistent interferon-associated transcriptional response following IFN-β stimulation.

The analysis also demonstrates the value of combining single-cell exploration with donor-aware pseudobulk modelling: single-cell analysis characterizes cellular heterogeneity, while pseudobulk analysis provides a framework for statistical inference at the biological sample level.

The findings should be interpreted within the limitations of the eight-donor cohort, whole-PBMC aggregation, compositional cell proportions and the absence of an independent validation cohort.

---

# Appendix A. Project outputs

## A.1 Processed AnnData objects

- `batch2_qc_filtered.h5ad`
- `batch2_singlets.h5ad`
- `batch2_log_normalized.h5ad`
- `batch2_hvg_umap_leiden.h5ad`
- `batch2_clustered.h5ad`
- `batch2_celltype_annotated.h5ad`

## A.2 Quality-control figures

- `qc_counts_vs_genes.png`
- `qc_histograms.png`
- `qc_violin_plots.png`
- `pca_cumulative_variance.png`

## A.3 Single-cell analysis figures

- `umap_leiden.png`
- `umap_condition.png`
- `umap_donor.png`
- `condition_composition_by_cluster.png`
- `leiden_cluster_markers.csv`

## A.4 Differential expression figures

- `volcano_plot.png`
- `volcano_plot_labelled.png`
- `balanced_DEG_heatmap.png`

## A.5 Cell-composition figures and tables

- `cell_composition_paired_changes.png`
- `cell_composition_wilcoxon_results.csv`
- `cell_composition_paired_differences.csv`
- `cell_composition_sample_percentages.csv`

## A.6 GSEA figures and tables

- `GSEA_Hallmark_dotplot.png`
- `GSEA_IFN_alpha_curve.png`
- `GSEA_IFN_gamma_curve.png`
- `GSEA_shared_interferon_heatmap_final.png`
- `GSEA_Hallmark_all_results.csv`
- `GSEA_Hallmark_convergence.csv`
- `GSEA_Hallmark_sensitivity.csv`
- `GSEA_Hallmark_three_run_comparison.csv`
- `GSEA_Hallmark_leading_edge.csv`
- `GSEA_leading_edge_overlap_matrix.csv`
- `GSEA_shared_interferon_genes.csv`

## A.7 Differential expression and donor-analysis outputs

- `DESeq2_all_gene_results.csv`
- `DESeq2_significant_genes.csv`
- `gene_filtering_summary.csv`
- `pseudobulk_dds_initial.rds`
- `pseudobulk_dds_fitted.rds`
- `combined_donor_DESeq2_annotated.csv`
- `combined_donor_DESeq2_results.csv`
- `donor_level_paired_expression_long.csv`
- `donor_level_response_summary.csv`
- `donor_analysis_summary.csv`
- `ISG_donor_variability_summary.csv`
- `donor_level_ISG_panel.csv`

---

# Appendix B. Analysis scripts

The project contains the following R scripts:

- `scripts/01_pseudobulk_deseq2.R` — pseudobulk differential expression using DESeq2.
- `scripts/01_pseudobulk_deseq2_backup.R` — historical backup of the earlier script.
- `scripts/02_donor_level_expression.R` — donor-level paired expression analysis.

The single-cell processing and analysis were documented in Jupyter notebooks archived in the project.

The exact notebook names, execution order and parameter settings should be verified against the archived notebooks before publication.

---

# Appendix C. Reproducibility

The project was consolidated into the external SSD directory.

SHA-256 checksums were used to verify important source and result files.

A reproducibility test was performed, and five important outputs matched byte-for-byte:

- `DESeq2_all_gene_results.csv`
- `DESeq2_significant_genes.csv`
- `gene_filtering_summary.csv`
- `pseudobulk_dds_initial.rds`
- `pseudobulk_dds_fitted.rds`

The main DESeq2 script was updated to avoid hardcoded Desktop paths and to operate relative to the project root.

The historical backup script was retained for reference.

The reproducibility test supports the integrity of the verified files. It should not be interpreted as proof that every notebook and every analysis stage has been independently rerun from the raw GEO data.

---

# Appendix D. Details requiring final verification

The following details should be recovered from the original notebooks or logs before treating this document as a fully publication-ready methods report:

1. Exact Python package versions and complete environment export.
2. Exact raw GEO file-to-sample mapping.
3. Exact normalization target sum and log-transformation settings.
4. Highly variable gene selection method and parameters.
5. Scaling and regression settings, if used.
6. Number of principal components used for neighbour construction.
7. Neighbourhood graph parameters.
8. UMAP parameters.
9. Leiden resolution and implementation settings.
10. Exact marker-gene ranking method and thresholds.
11. Exact cell-type annotation mapping for each cluster.
12. Complete explanation of the 1,296 genes with missing adjusted p-values.
13. Whether log-fold-change shrinkage was performed.
14. Exact GSEA algorithm settings, including all relevant seed and permutation parameters.
15. Exact final figure dimensions, plotting settings and statistical annotations.

These are verification items, not assumed methods. They should be filled from the actual executable records.

---

# References

1. Kang et al. — Original IFN-β-stimulated PBMC single-cell RNA-sequencing study. GEO accession GSE96583.
2. Love MI, Huber W, Anders S. Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2. *Genome Biology*. 2014.
3. Wolf FA, Angerer P, Theis FJ. SCANPY: large-scale single-cell gene expression data analysis. *Genome Biology*. 2018.
4. Aibar S et al. SCENIC: single-cell regulatory network inference and clustering. *Nature Methods*. 2017. [Include only if used in the final workflow; otherwise remove.]
5. Subramanian A et al. Gene set enrichment analysis: a knowledge-based approach for interpreting genome-wide expression profiles. *PNAS*. 2005.
6. Liberzon A et al. The Molecular Signatures Database Hallmark Gene Set Collection. *Cell Systems*. 2015.
7. Yu G et al. clusterProfiler: an R package for comparing biological themes among gene clusters. *OMICS*. 2012.

**Reference note:** The exact Kang et al. publication citation and DOI, along with any additional methods references, must be verified before final submission. The SCENIC reference is conditional and should be removed if SCENIC was not used.
