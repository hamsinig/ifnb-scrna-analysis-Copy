# Interferon-β-Induced Transcriptional Responses in PBMCs from Patients with Systemic Lupus Erythematosus

*An integrated single-cell RNA-sequencing, pseudobulk differential expression and pathway enrichment analysis*

**Dataset:** Kang et al. — GSE96583, Batch 2  
**Organism:** Homo sapiens  
**Experimental conditions:** Control and IFN-β stimulation  
**Stimulation duration:** 6 hours  
**Biological replicates:** 8 paired SLE donors  
**Analysis:** Single-cell RNA-seq, pseudobulk differential expression, donor-level response analysis and Gene Set Enrichment Analysis (GSEA)

---

# Abstract

Interferon signalling is an important component of the immune dysregulation associated with systemic lupus erythematosus (SLE). Type I interferons, particularly interferon-α and interferon-β, activate transcriptional programmes involving interferon-stimulated genes, innate immune signalling and immune-cell activation.

This project investigates the transcriptional response associated with IFN-β stimulation in peripheral blood mononuclear cells (PBMCs) from patients with SLE. The analysis uses Batch 2 of the Kang et al. single-cell RNA-sequencing dataset, available through the Gene Expression Omnibus under accession GSE96583. The experimental comparison consists of paired control and IFN-β-stimulated samples from eight SLE donors, with six hours of stimulation.

The computational workflow combines single-cell quality control, singlet selection, normalization, dimensionality reduction, clustering, marker-gene analysis and cell-type annotation with donor-aware pseudobulk differential expression analysis. Differential expression was performed using DESeq2 with a paired design accounting for donor identity. Pathway-level responses were investigated using Gene Set Enrichment Analysis against MSigDB Hallmark gene sets. Additional analyses examined paired donor expression responses, shared interferon leading-edge genes and differences in annotated cell-type proportions.

After quality control and singlet selection, 24,526 cells and 16,105 genes were retained for downstream single-cell analysis. Whole-PBMC pseudobulk analysis identified 3,410 differentially expressed genes at an adjusted p-value threshold of 0.05. GSEA identified strong positive enrichment of interferon-alpha and interferon-gamma response pathways. Sixty-seven genes were shared between the leading edges of these two pathways; all 67 were significant in the DESeq2 analysis and showed increased expression in all eight donors in the paired donor-level analysis.

The results support a strong and broadly consistent interferon-associated transcriptional response following IFN-β stimulation. The findings are interpreted in the context of whole-PBMC measurements, compositional effects, the small number of biological donors and the distinction between transcriptional cell states and changes in actual cell abundance.

---

# 1. Introduction

## 1.1 Systemic lupus erythematosus

Systemic lupus erythematosus is a chronic autoimmune disease characterized by immune dysregulation and the production of autoantibodies against self-antigens. The disease can affect multiple organ systems and is associated with complex interactions between innate and adaptive immune responses.

One important feature of SLE is the abnormal activation of interferon-associated immune pathways. Type I interferon signalling is frequently implicated in the disease and can influence immune-cell activation, antigen presentation and inflammatory responses.

## 1.2 Interferons and immune signalling

Interferons are cytokines involved in immune regulation and host defence. Type I interferons include interferon-α and interferon-β.

IFN-β stimulation can activate signalling pathways that alter the expression of numerous genes. These include interferon-stimulated genes involved in antiviral defence, nucleic-acid sensing, transcriptional regulation and immune signalling.

The expression of genes such as `ISG15`, `MX1`, IFIT-family genes and other interferon-associated transcripts can provide evidence of an activated interferon response.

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

| Dataset characteristic | Description |
|---|---|
| GEO accession | GSE96583 |
| Organism | Homo sapiens |
| Technology | 10x Genomics Chromium |
| Selected dataset subset | Batch 2 |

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

This is not an SLE-versus-healthy comparison. The analysis investigates a stimulation-associated response within the SLE donor samples.

## 3.3 Raw data structure

The raw Batch 2 input consisted of gene-expression matrices and associated barcode and gene annotation files.

The files included:

- `GSE96583_batch2.genes.tsv.gz`
- GSM2560248-associated barcode and matrix files
- GSM2560249-associated barcode and matrix files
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
├── data/
│   └── raw/
├── docs/
├── figures/
│   ├── analysis/
│   └── qc/
├── notebooks_archive/
├── r_workspace/
├── results/
│   ├── differential_expression/
│   ├── logs/
│   ├── processed/
│   ├── pseudobulk/
│   ├── tables/
│   └── donor_analysis/
├── scripts/
└── reproducibility_test/
```

Raw source files were retained as backups. Subsequent analysis was consolidated into the SSD project directory.

---

# 5. Single-cell quality control and preprocessing

## 5.1 Construction of the single-cell dataset

The raw gene-expression data from Batch 2 of the Kang et al. dataset were obtained from the Gene Expression Omnibus (GEO) under accession GSE96583. Two samples were used for the analysis: GSM2560248, corresponding to the unstimulated control condition, and GSM2560249, corresponding to the IFN-β-stimulated condition.

The gene-expression matrices were provided in Matrix Market format, with genes represented as rows and cell barcodes as columns. The matrices were loaded separately, and their dimensions were checked against the corresponding barcode and gene annotation files to ensure consistency.

The matrices were transposed to obtain a cell-by-gene representation and converted into AnnData objects. The two objects were subsequently concatenated to construct a combined single-cell dataset.

The initial dataset contained 29,065 cells and 35,635 genes, distributed as follows:

| Condition | Initial number of cells |
|---|---:|
| Control | 14,619 |
| IFN-β | 14,446 |
| **Total** | **29,065** |

The raw expression values were retained as integer counts throughout the quality-control stage.

## 5.2 Metadata integration and validation

Cell-level metadata supplied with the original dataset were integrated into the combined AnnData object. The metadata contained donor identity, stimulation labels, original cluster assignments, cell-type annotations, multiplet classifications and t-SNE coordinates.

An important consideration during metadata integration was the presence of barcode-format inconsistencies. The AnnData barcodes contained sample-specific GEO prefixes, whereas the original metadata used barcodes without these prefixes. Additionally, 313 stimulated-cell barcodes used a terminal `-11` suffix in the metadata, while the corresponding expression matrix used `-1`.

To resolve these differences, the sample prefix and terminal numeric barcode suffix were removed from both sets of identifiers. A mapping key was then constructed using the barcode sequence and experimental condition. Including the condition ensured that identical barcode sequences occurring in the two samples were treated as distinct observations.

The resulting mapping keys were verified to be unique in both datasets. A one-to-one correspondence was established between all 29,065 expression-matrix barcodes and 29,065 metadata records.

The experimental condition was assigned using GEO sample identity:

- GSM2560248 → Control
- GSM2560249 → IFN-β

The assigned conditions were checked against the original stimulation labels, with complete agreement between the two sources. Donor identity was stored in a standardized `donor_id` column, while the original stimulation and multiplet labels were retained for traceability.

Nine cells lacked an original cell-type annotation. However, their donor, stimulation, cluster and multiplet metadata were available. These cells were retained rather than removed solely because of the missing cell-type annotation.

## 5.3 Calculation of cell-level quality-control metrics

Quality-control metrics were calculated using Scanpy’s `calculate_qc_metrics` function to assess sequencing depth, gene detection and the distribution of expression across genes.

The following metrics were examined:

**1. Total UMI counts per cell (`total_counts`)**

This represents the sum of all gene-expression counts detected within an individual cell. It provides an indication of the sequencing depth or total captured transcript abundance for that cell.

**2. Number of detected genes per cell (`n_genes_by_counts`)**

This represents the number of genes with non-zero expression counts in each cell. It provides an indication of the transcriptional complexity captured from that cell.

**3. Mitochondrial transcript percentage (`pct_counts_mt`)**

Thirteen genes were identified as mitochondrial genes using the human mitochondrial gene-symbol prefix `MT-`. The percentage of total counts assigned to these genes was calculated for each cell.

**4. Percentage of counts contributed by highly expressed genes**

The percentage of counts originating from the top 10, 20 and 50 most highly expressed genes was calculated. These metrics were examined to understand whether a small number of genes dominated the expression profile of individual cells.

The distributions of total counts, detected genes and mitochondrial percentages were summarized separately for the control and IFN-β conditions.

The initial QC summaries showed the following:

| Metric | IFN-β mean | IFN-β median | Control mean | Control median |
|---|---:|---:|---:|---:|
| Total counts | 1,734.74 | 1,346 | 1,610.30 | 1,256 |
| Detected genes | 611.80 | 546 | 597.36 | 520 |
| Mitochondrial percentage | 0 | 0 | 0 | 0 |

Mitochondrial percentages were zero across both conditions, despite the identification of 13 mitochondrial genes. Consequently, mitochondrial percentage was inspected but was not used as a cell-filtering criterion in this workflow.

## 5.4 Exploratory assessment of quality-control metrics

The distributions of total UMI counts and detected genes were examined using histograms and violin plots, grouped by experimental condition. A scatter plot of total counts against detected genes was also generated to assess the relationship between sequencing depth and gene detection.

**Figure 5.1. QC metric distributions by experimental condition**

![QC metric distributions by experimental condition](../figures/qc/qc_violin_plots.png)

**Figure 5.2. Relationship between total UMI counts and detected genes**

![Total counts versus detected genes](../figures/qc/qc_counts_vs_genes.png)

**Figure 5.3. Distributions of total UMI counts and detected genes**

![QC histograms](../figures/qc/qc_histograms.png)

The scatter plot showed a positive relationship between total UMI counts and the number of detected genes. Cells with higher total counts generally exhibited higher gene detection, while a small number of cells occupied the low-gene-detection region of the distribution.

The histograms showed right-skewed distributions for both total counts and detected genes, with a relatively small number of cells exhibiting substantially higher values than the majority of observations.

The number of cells below selected detected-gene thresholds was also examined:

| Detected-gene threshold | Number of cells below threshold | Percentage of initial cells |
|---|---:|---:|
| 50 | 52 | 0.18% |
| 100 | 169 | 0.58% |
| 150 | 190 | 0.65% |
| 200 | 194 | 0.67% |
| 250 | 234 | 0.81% |
| 300 | 525 | 1.81% |

An additional examination of cells with fewer than 200 detected genes showed that their median percentage of counts contributed by the top 10 genes was approximately 97% in both conditions. This indicated that expression in these low-gene-detection cells was highly concentrated among a small number of genes.

These exploratory observations motivated the subsequent distribution-based outlier detection procedure.

## 5.5 Cell-level outlier detection using the median absolute deviation method

Potential low-quality and unusually high-count cells were identified using the median absolute deviation (MAD) method.

Outlier detection was performed separately for the control and IFN-β conditions to account for differences in the distributions of quality-control measurements between the two experimental groups.

Two metrics were used for outlier detection:

- `total_counts`
- `n_genes_by_counts`

Both metrics were transformed using the natural logarithm after adding one:

```math
x_{\log} = \log(1+x)
```

The transformation was applied to reduce the influence of right-skewed distributions and extreme observations.

For each condition and each QC metric, the median and median absolute deviation were calculated. MAD was defined as:

```math
\mathrm{MAD} =
\mathrm{median}
\left(
|x_i-\mathrm{median}(x)|
\right)
```

Lower and upper thresholds were then calculated using five times the MAD:

```math
L = \mathrm{median}(x)-5\times\mathrm{MAD}
```

```math
U = \mathrm{median}(x)+5\times\mathrm{MAD}
```

A cell was flagged as an outlier if its log-transformed QC metric fell below the lower threshold or exceeded the upper threshold.

The thresholds were subsequently transformed back to the original measurement scale using the inverse transformation:

```math
x = \exp(x_{\log})-1
```

The resulting condition-specific thresholds were:

| Condition | QC metric | Lower threshold | Upper threshold |
|---|---|---:|---:|
| Control | Total UMI counts | 236.84 | 6,642.36 |
| Control | Detected genes | 174.27 | 1,547.66 |
| IFN-β | Total UMI counts | 244.73 | 7,382.85 |
| IFN-β | Detected genes | 183.24 | 1,623.03 |

A cell was classified as a QC outlier if it fell outside the threshold range for either total counts or detected genes. Therefore, cells flagged by both metrics were counted only once when calculating the total number of removed cells.

The use of condition-specific thresholds allowed each experimental group to be assessed relative to its own QC distribution rather than applying a common threshold across both conditions.

## 5.6 Cell-level filtering results

Following application of the 5-MAD thresholds, the number of cells flagged by each QC metric was summarized separately for the two conditions.

| Measure | Control | IFN-β |
|---|---:|---:|
| Initial cells | 14,619 | 14,446 |
| Total-count outliers | 15 | 8 |
| Detected-gene outliers | 148 | 124 |
| Unique cells flagged | 152 | 125 |
| Cells retained | 14,467 | 14,321 |
| Retention percentage | 98.96% | 99.13% |

Eighteen cells were flagged by both QC metrics. Consequently, the combined number of unique outlier cells was 277 rather than the sum of the individual metric-specific outlier counts.

Overall, 277 cells were removed, leaving 28,788 cells for subsequent gene filtering.

The relatively high retention percentages indicate that the filtering procedure excluded a small proportion of cells with unusually low or high QC measurements while retaining the majority of the original dataset.

## 5.7 Gene-level filtering

After cell-level outlier removal, gene filtering was performed to exclude genes detected in very few cells.

For each gene, the number of retained cells with a non-zero expression count was calculated. Genes detected in fewer than three cells were removed.

The filtering criterion was therefore:

```math
n_{\mathrm{cells}}(g) \geq 3
```
This step removed genes with extremely low detection prevalence, reducing the number of features carried into downstream analysis.

The resulting gene-filtering summary was:

| Measure | Number of genes |
|---|---:|
| Genes before filtering | 35,635 |
| Genes detected in fewer than 3 cells | 19,530 |
| Genes retained | 16,105 |

Following cell-level and gene-level filtering, the AnnData object contained 28,788 cells and 16,105 genes.

This gene-detection filter was distinct from the later gene-expression filter applied during pseudobulk differential expression analysis.

## 5.8 Singlet selection

The original dataset included multiplet classifications identifying cells as singlets, doublets or ambiguous multiplets (`ambs`).

Following QC filtering, cells labelled as singlets in the original study metadata were retained for downstream single-cell analysis and pseudobulk aggregation. Cells classified as doublets or ambiguous multiplets were excluded.

Of the 28,788 cells remaining after QC and gene filtering, 24,526 were classified as singlets.

| Measure | Number of cells |
|---|---:|
| Cells after QC and gene filtering | 28,788 |
| Singlets retained | 24,526 |
| Non-singlets excluded | 4,262 |

The final singlet distribution was:

| Condition | Singlet cells |
|---|---:|
| Control | 12,238 |
| IFN-β | 12,288 |
| **Total** | **24,526** |

The retained cells represented eight biological donors:

| Donor ID | Number of singlet cells |
|---|---:|
| 1015 | 5,084 |
| 1488 | 4,571 |
| 1256 | 4,128 |
| 1016 | 3,355 |
| 1244 | 3,341 |
| 101 | 2,016 |
| 107 | 1,041 |
| 1039 | 990 |
| **Total** | **24,526** |

## 5.9 Preservation of raw counts and generation of the final dataset

The final singlet-only AnnData object was saved for downstream single-cell analysis.

The original unnormalized integer expression counts were preserved in `AnnData.layers["counts"]`. The expression matrix in `X` also contained raw counts at this stage.

Sanity checks were performed to verify that the stored counts were non-negative integers and that the counts layer was retained in the saved object.

The final processed object was saved as:

`results/processed/batch2_singlets.h5ad`

The QC-filtered intermediate object was also saved as:

`results/processed/batch2_qc_filtered.h5ad`

No library-size normalization or logarithmic transformation was performed during this QC notebook. Normalization, log transformation, highly variable gene selection, dimensionality reduction and clustering were carried out in the subsequent single-cell analysis stage.

Preserving the raw integer counts was particularly important for pseudobulk differential expression analysis, as the downstream DESeq2 workflow requires raw count data rather than normalized or log-transformed expression values.

## 5.10 Summary of the quality-control workflow

The complete processing workflow and the number of retained cells and genes at each stage are summarized below.

| Processing stage | Number of cells | Number of genes |
|---|---:|---:|
| Initial combined dataset | 29,065 | 35,635 |
| After cell-level 5-MAD filtering | 28,788 | 35,635 |
| After gene filtering | 28,788 | 16,105 |
| After singlet selection | 24,526 | 16,105 |

The final dataset consisted of 24,526 singlet cells and 16,105 genes, with 12,238 control cells and 12,288 IFN-β-stimulated cells.

The resulting AnnData object retained donor identity, experimental condition, original stimulation labels, cluster assignments, multiplet classifications and other available cell-level metadata. Raw integer counts were preserved for subsequent normalization and pseudobulk differential expression analysis.

This QC procedure provided a filtered and metadata-validated dataset for downstream exploration of transcriptional heterogeneity and IFN-β-associated gene-expression responses.

---

# 6. Single-cell expression analysis

## 6.1 Normalization and log transformation

Following quality control and singlet selection, the dataset contained 24,526 cells and 16,105 genes. The raw integer expression counts were preserved in `AnnData.layers["counts"]` to ensure that the original count data remained available for downstream pseudobulk analysis.

For exploratory single-cell analysis, the raw counts were restored to the main expression matrix (`X`) and normalized using library-size normalization. Each cell was scaled to a target total of 10,000 counts:

```math
X'_{ij} =
\frac{X_{ij}}{\sum_j X_{ij}}
\times 10{,}000
```

A natural logarithmic transformation using `log1p` was subsequently applied:

```math
X''_{ij} = \log(1+X'_{ij})
```

The resulting matrix contained log-normalized expression values stored as `float32`, while the original count layer remained unchanged as `int32`.

The full-gene log-normalized object was saved as:

`results/processed/batch2_log_normalized.h5ad`

This separation ensured that normalized expression values were used for dimensionality reduction and exploratory analysis, while raw integer counts were retained for pseudobulk aggregation and differential expression analysis.

## 6.2 Highly variable gene selection

Highly variable genes (HVGs) were identified to select genes exhibiting substantial expression variability across cells.

The Seurat-based method implemented in Scanpy was used to select the 2,000 most highly variable genes:

- Method: Seurat
- Number of selected genes: 2,000
- Total genes before selection: 16,105

The selected genes were used for dimensionality reduction and neighbourhood graph construction.

The complete log-normalized expression matrix containing all 16,105 genes was retained in the `.raw` representation of the AnnData object. This allowed subsequent marker-gene visualization to access genes outside the HVG subset.

The HVG dispersion plot showed that the selected genes generally exhibited elevated normalized dispersion relative to the remaining genes. Several genes displayed particularly high variability, including `IGLL5`, `HBA1`, `IFNG`, `PPBP` and `HBA2`.

The selected genes were not assumed to represent biological markers automatically; their contribution to downstream clustering was interpreted alongside the resulting principal components and cluster-marker profiles.

## 6.3 Principal component analysis

Principal component analysis (PCA) was performed on the selected highly variable genes to reduce the dimensionality of the expression matrix.

Before PCA, the HVG expression matrix was scaled using gene-wise centering and scaling, with scaled values clipped at a maximum absolute value of 10.

PCA was performed using the ARPACK singular value decomposition solver, generating 50 principal components.

The resulting PCA representation contained 24,526 cells and 50 components.

The PCA visualization coloured by experimental condition showed substantial separation between IFN-β-stimulated and control cells along the first two principal components, alongside regions of overlap.

This pattern indicates that experimental condition is associated with substantial variation in gene-expression profiles. However, the PCA projection alone does not establish which genes drive the separation or distinguish stimulation-associated effects from other sources of variation.

The PCA variance-ratio plot showed a progressive reduction in the variance explained by successive components, indicating that the leading components captured more of the overall variation than later components.

**Figure 6.1. Cumulative variance explained by principal components**

![Cumulative variance explained by principal components](../figures/qc/pca_cumulative_variance.png)

## 6.4 Neighbourhood graph construction

A cell-neighbourhood graph was constructed using the PCA representation.

The graph was generated using the following parameters:

- Number of neighbours: 15
- Number of principal components: 30
- Distance metric: Euclidean
- Neighbourhood construction method: UMAP
- Random seed: 42

The resulting distance and connectivity matrices each had dimensions of 24,526 × 24,526.

The graph represented relationships between cells based on their transcriptional similarity in the reduced-dimensionality space. It was subsequently used as the input for UMAP visualization and Leiden clustering.

## 6.5 UMAP visualization

Uniform Manifold Approximation and Projection (UMAP) was applied to the neighbourhood graph to visualize the transcriptional relationships between cells in two dimensions.

Three visualizations were generated:

- UMAP coloured by experimental condition.
- UMAP coloured by donor identity.
- UMAP coloured by Leiden cluster.

**Figure 6.2. UMAP coloured by experimental condition**

![UMAP by condition](../figures/analysis/umap_condition.png)

**Figure 6.3. UMAP coloured by donor identity**

![UMAP by donor](../figures/analysis/umap_donor.png)


**Figure 6.4. UMAP coloured by Leiden cluster**

![UMAP by Leiden cluster](../figures/analysis/umap_leiden.png)

The condition-coloured UMAP showed several regions enriched for either IFN-β-stimulated or control cells, alongside regions containing cells from both conditions.

This distribution suggests that stimulation-associated transcriptional differences contribute to the organization of the cellular embedding. The presence of both conditions in some regions also indicates that the transcriptional response is not uniform across all cells.

The donor-coloured UMAP showed that cells from multiple donors were distributed across several regions of the embedding rather than forming completely donor-specific groups. This suggests that the observed organization is not simply a separation by donor identity. Nevertheless, the visualization does not exclude donor-associated variation.

UMAP represents a nonlinear projection of the neighbourhood structure. Distances and apparent separations in the two-dimensional embedding should therefore not be interpreted as direct quantitative measurements of biological distance or cell abundance.

## 6.6 Leiden clustering

Leiden clustering was applied to the constructed neighbourhood graph to identify groups of transcriptionally similar cells.

The clustering was performed with:

- Resolution: 0.8
- Random seed: 42

A total of 18 clusters were identified, numbered 0–17.

The cluster sizes ranged from 20 cells in cluster 17 to 4,492 cells in cluster 0.

The distribution of cells across clusters was:

| Cluster | Number of cells |
|---|---:|
| 0 | 4,492 |
| 1 | 4,135 |
| 2 | 3,169 |
| 3 | 2,774 |
| 4 | 2,248 |
| 5 | 1,795 |
| 6 | 1,228 |
| 7 | 1,087 |
| 8 | 800 |
| 9 | 759 |
| 10 | 556 |
| 11 | 483 |
| 12 | 310 |
| 13 | 294 |
| 14 | 188 |
| 15 | 106 |
| 16 | 82 |
| 17 | 20 |
| **Total** | **24,526** |

The condition composition varied substantially between clusters. Several clusters were strongly enriched for IFN-β-stimulated cells, whereas others predominantly contained control cells.

For example, clusters 1, 3, 6 and 10 were enriched for IFN-β-stimulated cells, while clusters 0, 2, 7 and 11 were predominantly composed of control cells.

Other clusters contained more balanced contributions from both conditions.

These differences indicate that the transcriptional organization captured by Leiden clustering is associated with experimental condition. However, cluster composition alone cannot establish cell identity or demonstrate a specific biological mechanism.

The resulting cluster structure was further investigated through marker-gene analysis.
---
# 7. Marker-gene analysis and provisional cell-type characterization

## 7.1 Identification of cluster-marker genes

Marker-gene analysis was performed to investigate the transcriptional characteristics of the 18 Leiden clusters.

The Wilcoxon rank-sum test implemented in Scanpy was used to identify genes enriched in each cluster relative to the remaining cells.

The analysis used:

- Grouping variable: Leiden cluster.
- Statistical method: Wilcoxon rank-sum test.
- Expression source: Full-gene log-normalized expression in `.raw`.
- Multiple-testing correction: Benjamini–Hochberg procedure.

A total of 289,890 cluster-gene comparisons were returned. The top 15 positive marker genes for each cluster were extracted and ranked by log-fold change.

The analysis generated:

- `results/tables/all_cluster_marker_genes.csv`
- `results/tables/top15_markers_per_cluster.csv`

**Figure 7.1. Top five marker genes per Leiden cluster**

![Top five marker genes per Leiden cluster](../figures/analysis/top5_marker_genes_per_cluster.png)

The bars represent estimated log-fold changes for the selected genes. This plot summarizes cluster-marker rankings and does not show absolute expression levels.

These results were considered alongside the canonical PBMC marker panel to investigate possible cluster identities.

## 7.2 Visualization of established PBMC markers

A reference panel of established immune-cell markers was used to examine the identities of the Leiden clusters.

The marker panel included genes associated with:

- T cells: `CD3D`, `CD3E`
- CD4 T cells: `CD4`, `IL7R`, `LTB`
- CD8 T cells: `CD8A`, `CD8B`, `GZMK`
- B cells: `MS4A1`, `CD79A`, `CD79B`, `CD74`
- NK cells: `NKG7`, `GNLY`, `KLRD1`, `PRF1`
- Monocytes: `LYZ`, `LST1`, `CTSS`, `FCN1`
- Classical monocytes: `S100A8`, `S100A9`, `VCAN`
- Non-classical monocytes: `FCGR3A`, `MS4A7`, `LILRB1`
- Dendritic cells: `FCER1A`, `CD1C`, `CLEC10A`
- Plasmacytoid dendritic cells: `CLEC4C`, `LILRA4`, `PLD4`, `DNASE1L3`, `TCF4`, `GZMB`, `IL3RA`
- Platelets: `PPBP`, `PF4`

The dot plot represents the fraction of cells expressing each marker through dot size and the mean expression within each cluster through dot colour.

**Figure 7.2. Expression of canonical PBMC lineage markers across Leiden clusters**

![Canonical PBMC marker dot plot](../figures/analysis/pbmc_marker_dotplot.png)

Marker combinations were considered rather than relying on individual genes to assign cell identities.

## 7.3 Provisional interpretation of cluster identities

The cluster identities were interpreted using positive marker rankings, canonical PBMC marker panels and the distribution of cells across conditions.

| Leiden cluster | Cell count | Provisional interpretation |
|---:|---:|---|
| 0 | 4,492 | T cells |
| 1 | 4,135 | IFN-responsive T cells |
| 2 | 3,169 | Classical/inflammatory monocytes |
| 3 | 2,774 | IFN-activated monocytes |
| 4 | 2,248 | Cytotoxic lymphocytes (T/NK) |
| 5 | 1,795 | NK cells |
| 6 | 1,228 | IFN-responsive B cells |
| 7 | 1,087 | B cells |
| 8 | 800 | T-cell-associated population |
| 9 | 759 | Unresolved |
| 10 | 556 | IFN-responsive CD16+ monocytes |
| 11 | 483 | CD16+ monocytes |
| 12 | 310 | Activated antigen-presenting cells |
| 13 | 294 | Platelets |
| 14 | 188 | IFN-activated myeloid/APC-like cells |
| 15 | 106 | Plasmacytoid dendritic cells |
| 16 | 82 | Erythroid cells |
| 17 | 20 | Unresolved rare population |

Clusters 0 and 1 are supported as T-cell populations by their marker profiles. Cluster 1 is distinguished by strong interferon-associated expression and enrichment for IFN-β-stimulated cells.

Clusters 2 and 3 both show monocyte-associated markers, but their expression profiles differ. Cluster 2 is associated with classical/inflammatory monocyte markers, whereas cluster 3 has a pronounced interferon-associated inflammatory profile.

Cluster 4 expresses cytotoxic genes alongside CD8 T-cell-associated markers. It is retained as a separate cytotoxic lymphocyte population rather than being merged with the NK-cell cluster. Cluster 5 has a stronger NK-associated profile.

Clusters 6 and 7 show B-cell-associated markers. Cluster 6 additionally displays an interferon-associated expression profile.

Clusters 10 and 11 show CD16-positive monocyte-associated profiles. Cluster 10 additionally displays a pronounced interferon-associated signature.

Cluster 12 shows antigen-presentation and activation-associated markers, but its precise lineage remains unresolved. Cluster 14 is retained as a separate activated myeloid/APC-like population rather than automatically being grouped with monocytes.

Cluster 15 is supported as a plasmacytoid dendritic-cell population by its marker profile. Cluster 16 shows erythroid-associated markers.

Clusters 8, 9 and 17 are interpreted cautiously. Cluster 8 has T-cell-associated markers but its precise subtype is unresolved. Cluster 9 does not have a sufficiently clear lineage profile, while cluster 17 contains only 20 cells and remains unresolved.

These assignments are provisional transcriptional interpretations. They do not establish that every cluster represents a distinct, stable cell type.

## 7.4 Relationship between cell identity and stimulation-associated transcriptional states

The condition distribution of clusters provides additional context for interpreting the marker profiles.

Clusters 1, 3, 6 and 10 were strongly enriched for IFN-β-stimulated cells. In particular, clusters 1 and 3 showed strong interferon-associated expression alongside their respective T-cell and monocyte-associated profiles.

These patterns are consistent with stimulation-associated transcriptional states occurring within broad immune-cell lineages.

Cluster composition alone does not demonstrate that IFN-β caused the formation or expansion of a new cell type. The observed separation may reflect changes in transcriptional state that influence neighbourhood construction and clustering.

## 7.5 Annotation limitations

The cluster annotations remain provisional for several reasons:

1. Marker rankings were obtained from cell-level comparisons and do not account for donor-level biological replication.
2. Several clusters contain both lineage-associated and activation-associated markers.
3. IFN-β stimulation can change expression of genes used to identify cell populations, potentially affecting cluster boundaries.
4. Cluster 8 has a T-cell-associated profile, but its precise subtype is not established.
5. Clusters 12 and 14 show antigen-presentation/myeloid-associated profiles but should not be assigned to a more specific subtype without additional validation.
6. Cluster 17 contains only 20 cells and remains unresolved.

The broad-lineage grouping used in Section 8 is therefore a pragmatic aggregation for exploratory composition analysis.

---

# 8. Cell-type composition analysis

## 8.1 Objective

The cell-composition analysis investigated whether the relative representation of annotated populations differed between control and IFN-β-stimulated conditions.

The analysis used 24,526 singlet cells from eight paired donors:

- Control: 12,238 cells
- IFN-β: 12,288 cells

Two complementary analyses were performed:

1. Descriptive comparison of provisional cell-type percentages across the two conditions.
2. Paired donor-level comparison of broad cell-lineage categories, using each donor as the biological replicate.

The donor-level analysis was used for statistical testing to avoid treating individual cells as independent biological replicates.

## 8.2 Provisional cell-type composition across conditions

The number of cells assigned to each provisional cluster annotation was counted separately for control and IFN-β conditions.

Percentages were calculated relative to the total number of singlet cells in the corresponding condition.

**Figure 8.1. Provisional cell-type composition across experimental conditions**

![Cell-type composition across experimental conditions](../figures/analysis/celltype_composition_by_condition.png)

The descriptive percentages showed substantial differences for several transcriptionally defined populations:

| Provisional population | IFN-β (%) | Control (%) |
|---|---:|---:|
| Activated antigen-presenting cells | 1.17 | 1.36 |
| B cells | 0.31 | 8.57 |
| CD16+ monocytes | 0.01 | 3.94 |
| Classical/inflammatory monocytes | 0.11 | 25.78 |
| Cytotoxic lymphocytes (T/NK) | 9.55 | 8.78 |
| Erythroid cells | 0.39 | 0.28 |
| IFN-activated monocytes | 22.46 | 0.11 |
| IFN-activated myeloid/APC-like cells | 1.52 | 0.01 |
| IFN-responsive B cells | 9.28 | 0.72 |
| IFN-responsive CD16+ monocytes | 4.49 | 0.03 |
| IFN-responsive T cells | 33.22 | 0.43 |
| NK cells | 7.39 | 7.25 |
| Plasmacytoid dendritic cells | 0.55 | 0.31 |
| Platelets | 1.29 | 1.10 |
| T cells | 2.11 | 34.59 |
| T-cell-associated population | 2.74 | 3.78 |
| Unresolved | 3.32 | 2.87 |
| Unresolved rare population | 0.07 | 0.09 |

The descriptive percentages show substantial differences in several IFN-associated provisional labels. For example, IFN-responsive T cells represent 33.22% of IFN-β cells compared with 0.43% of control cells. IFN-activated monocytes represent 22.46% of IFN-β cells compared with 0.11% of control cells.

These values describe the distribution of the current provisional cluster labels. They should not automatically be interpreted as changes in the absolute abundance of stable cell types.

**Figure 8.2. Distribution of cells across Leiden clusters by condition**

![Condition composition across Leiden clusters](../figures/analysis/condition_composition_by_cluster.png)

The cluster-level distribution provides context for the condition-associated separation observed in the UMAP and marker analyses. It does not, by itself, establish a change in absolute cell abundance.

## 8.3 Grouping Leiden clusters into broad categories

For paired donor-level analysis, Leiden clusters were grouped into 11 broad categories:

| Broad category | Leiden clusters |
|---|---|
| T cells | 0, 1, 8 |
| Cytotoxic lymphocytes | 4 |
| NK cells | 5 |
| B cells | 6, 7 |
| Monocytes | 2, 3, 10, 11 |
| Myeloid/APC-like cells | 14 |
| Unresolved antigen-presenting cells | 12 |
| Platelets | 13 |
| Plasmacytoid dendritic cells | 15 |
| Erythroid cells | 16 |
| Unresolved | 9, 17 |

Cluster 4 remains a separate cytotoxic-lymphocyte category, and cluster 14 remains a separate myeloid/APC-like category. Cluster 14 was not merged into the monocyte category.

For each donor-condition combination, the number of cells in each broad category was counted. Percentages were calculated relative to the total number of singlet cells from that donor in that condition.

This produced 16 donor-condition samples, representing eight donors measured under both conditions.

## 8.4 Paired donor-level composition analysis

For each donor and broad category, the paired difference was calculated as:

**Difference = IFN-β percentage − Control percentage**

A positive difference indicates a higher relative proportion in the IFN-β condition, while a negative difference indicates a lower relative proportion. These are percentage-point differences, not fold changes.

The analysis generated eight paired observations for each of the 11 broad categories.

A two-sided Wilcoxon signed-rank test was applied to the donor-level paired differences. Benjamini–Hochberg correction was applied across the 11 category-level tests.

**Figure 8.3. Paired donor-level cell-composition differences**

![Paired donor-level cell-composition differences](../figures/analysis/paired_donor_cell_composition_differences.png)

Each point represents one donor's IFN-β-minus-control difference for a broad category. The vertical reference line at zero indicates no difference in relative percentage between conditions.

## 8.5 Statistical results

The paired donor-level analysis identified two broad categories with adjusted p-values below 0.05: monocytes and myeloid/APC-like cells.

| Broad category | Mean difference (percentage points) | Donors increased | Donors decreased | Adjusted p-value |
|---|---:|---:|---:|---:|
| Monocytes | −3.471 | 0 | 8 | 0.0430 |
| Myeloid/APC-like cells | +1.644 | 8 | 0 | 0.0430 |
| Unresolved | +0.693 | 6 | 2 | 0.2865 |
| Plasmacytoid dendritic cells | +0.372 | 5 | 3 | 0.3008 |
| B cells | +0.491 | 6 | 2 | 0.3069 |
| Platelets | +0.149 | 5 | 3 | 0.3069 |
| T cells | −0.971 | 2 | 6 | 0.3069 |
| Cytotoxic lymphocytes | +0.916 | 6 | 2 | 0.3438 |
| Erythroid cells | +0.112 | 4 | 4 | 0.3819 |
| Unresolved antigen-presenting cells | −0.061 | 3 | 5 | 0.4211 |
| NK cells | +0.125 | 6 | 2 | 0.7422 |

The monocyte category showed a mean decrease of 3.471 percentage points, with a decrease observed in all eight donors.

The myeloid/APC-like category showed a mean increase of 1.644 percentage points, with an increase observed in all eight donors.

Both differences remained statistically significant after Benjamini–Hochberg correction (adjusted p = 0.0430).

The other nine categories did not meet the adjusted significance threshold of 0.05. Their observed mean differences should therefore be treated as descriptive rather than statistically significant findings.

## 8.6 Interpretation

The paired donor-level analysis identified a lower relative proportion of cells assigned to the broad monocyte category and a higher relative proportion assigned to the myeloid/APC-like category following IFN-β stimulation.

Both patterns were directionally consistent across all eight donors and remained significant after multiple-testing correction.

These findings must be interpreted in light of the cluster definitions. The monocyte category includes clusters 2, 3, 10 and 11, while cluster 14 is kept separate as myeloid/APC-like.

The increase in the myeloid/APC-like category may partly reflect the appearance or separation of an IFN-associated transcriptional state in the clustering analysis.

The analysis measures relative proportions among the recovered singlet cells. It does not measure absolute cell counts in the original blood samples and cannot establish that monocytes were physically depleted or that myeloid/APC-like cells expanded.

Because the proportions are compositional, a change in one category can also influence the relative percentages of other categories.

The contrast between the provisional cell-type chart and the broad-category analysis is also important. Provisional labels distinguish several stimulation-associated transcriptional states, resulting in large differences between conditions. The broad-category analysis combines selected clusters by lineage or broad identity, but retains cytotoxic lymphocytes and myeloid/APC-like cells as separate categories.

The results therefore depend on the cluster-to-category mapping and should be interpreted as an exploratory summary of relative representation.

## 8.7 Limitations

The following limitations apply to the composition analysis:

- **Limited biological replication:** The paired tests include eight donors, limiting statistical power and precision.
- **Relative rather than absolute abundance:** Percentages cannot establish absolute changes in cell numbers.
- **Compositional effects:** A change in the relative proportion of one category affects the proportions of other categories.
- **Provisional annotations:** Cluster identities are based on marker profiles and remain uncertain for some populations.
- **Stimulation-associated clustering:** IFN-β-induced transcriptional changes may alter cluster assignments and therefore the apparent composition.
- **Dependence on category mapping:** The paired results depend on the current grouping of Leiden clusters into 11 broad categories.
- **Small clusters:** Rare populations, particularly cluster 17, are difficult to characterize confidently and contribute limited numbers of cells.

The statistically significant results should therefore be described as differences in relative representation of the current broad categories, not as direct evidence of cellular depletion, expansion or lineage conversion.

## 8.8 Outputs

The latest composition analysis generated the following outputs.

### Figures

- `celltype_composition_by_condition.png`
- `condition_composition_by_cluster.png`
- `paired_donor_cell_composition_differences.png`

### Tables

- `donor_level_celltype_composition.csv`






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
