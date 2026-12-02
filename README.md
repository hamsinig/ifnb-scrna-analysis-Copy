# IFN-β-Induced Transcriptional Responses in SLE PBMCs

An integrated single-cell RNA-sequencing, pseudobulk differential expression and pathway enrichment analysis of IFN-β-stimulated peripheral blood mononuclear cells from patients with systemic lupus erythematosus (SLE).

## Overview

This project investigates transcriptional responses to interferon-beta (IFN-β) stimulation in PBMCs from patients with SLE using single-cell RNA-sequencing data from Kang et al.

The analysis integrates quality control, cell clustering, cell-type annotation, cell-composition analysis, donor-aware pseudobulk differential expression and gene set enrichment analysis.

## Dataset

- GEO accession: GSE96583 (https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE96583)
- Organism: Homo sapiens
- Technology: 10x Genomics Chromium
- Subset: Batch 2
- Donors: 8 SLE donors
- Conditions: Control and IFN-β stimulation
- Stimulation duration: 6 hours
- Design: Paired donor-condition samples

Raw sequencing data are not included. Obtain them from GEO.

## Workflow

1. Quality control and preprocessing
2. Singlet selection and raw count preservation
3. Normalization and highly variable gene selection
4. PCA, UMAP and Leiden clustering
5. Marker analysis and cell-type annotation
6. Paired cell-composition analysis
7. Pseudobulk aggregation by donor and condition
8. Differential expression using DESeq2
9. Hallmark gene set enrichment analysis
10. Interferon leading-edge overlap and donor-level expression analysis

## Key findings

- Identified distinct PBMC transcriptional populations, including IFN-responsive T-cell and IFN-activated monocyte states.
- Identified 3,410 differentially expressed genes at adjusted p-value < 0.05.
- Hallmark enrichment highlighted strong interferon-alpha and interferon-gamma response signatures.
- Identified 67 shared leading-edge genes between the interferon-alpha and interferon-gamma signatures.
- All eight donors showed increased expression across the shared 67-gene signature.

These findings describe IFN-β responses within the analysed SLE PBMC samples, not differences between SLE patients and healthy controls.

## Repository structure

- `docs/` — detailed project report and analysis records
- `figures/` — QC and analysis visualisations
- `notebooks_archive/` — single-cell analysis notebooks
- `scripts/` — pseudobulk and donor-level analysis scripts
- `results/` — selected tables and analysis outputs

Raw sequencing data, large processed AnnData objects, R workspace files and temporary outputs are excluded from version control.

## Software

- Python 3.11
- Scanpy 1.11.5
- R 4.6.2
- DESeq2 1.52.0
- Bioconductor 3.23
- clusterProfiler 4.20.3
- msigdbr 26.1.1

## Reproducibility

Five selected outputs were compared byte-for-byte between the original analysis and a reproducibility test. All five matched. This verifies those outputs, not a complete raw-data-to-final-results rerun.

## Limitations

- Analysis is restricted to Batch 2 and eight paired SLE donors.
- Whole-PBMC pseudobulk results can reflect both within-cell transcriptional changes and differences in cell composition.
- IFN-associated clusters may represent induced transcriptional states rather than stable cell lineages.
- Cell-composition results represent annotated cluster proportions, not direct measurements of absolute cell abundance.

## Documentation

See docs/IFNB_scRNAseq_Project_Report.md for the detailed report.

## Data source

Kang et al., GEO accession GSE96583: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE96583
