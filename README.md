# RBINS Biodiversity

Repository containing biodiversity data workflows, documentation, and analyses developed in support of volunteer work with the Royal Belgian Institute of Natural Sciences (RBINS).

## Current Projects

### Cicadidae Taxonomy Workflow

Development of a reproducible workflow to:

- import TaxonWorks JSON exports
- construct taxonomy tables
- extract nomenclatural authorship
- generate data workbooks
- support collection and biodiversity analyses

### Current Status

#### Taxonomy Backbone (Version 2)

- 4,233 taxa processed
- Taxonomy backbone extracted independently of rank assignment
- Scientific name extraction completed
- Author extraction completed
- Parenthesised authority detection completed
- Fossil taxa identified and retained
- Bracketed taxa correctly classified
- Subtribe rank introduced
- Rank reconstruction implemented using:
  - taxonomic name structure
  - zoological suffix conventions
  - parent-child relationships
- taxonomy_master_v2 generated

Current rank totals:

- Family: 1
- Subfamily: 5
- Tribe: 57
- Subtribe: 31
- Genus: 530
- Species: 3,475
- Subspecies: 134

#### Synonym Processing

- 3,070 synonym records extracted
- HTML tag removal completed
- Notes extraction completed
- Synonym name reconstruction completed
- synonym_master generated

Notes categories identified:

- [sic]
- non
- var.

## Feedback and Collaboration

This repository documents an ongoing project to improve the organisation and accessibility of the Cicadidae collection at the Royal Belgian Institute of Natural Sciences (RBINS).

The workflows are developed from a data-management and biodiversity-informatics perspective. Taxonomic interpretations and collection-management decisions remain subject to review by the relevant specialists.

The repository also documents the development process, including identified data-quality issues, methodological decisions, corrections, and unresolved questions.

Feedback and suggestions are welcome, particularly regarding:

- Taxonomic assumptions and nomenclature
- Data quality and validation
- Collection-management practices
- Reproducibility and R workflows
- Opportunities to improve the resulting datasets

Researchers and other interested contributors are welcome to open a GitHub issue to report problems, ask questions, or suggest improvements.

## Project Folder Structure

- `data_raw/`: Source data
- `data_processed/`: Processed datasets
- `scripts/`: R workflows
- `documentation/`: Project documentation
- `output/`: Generated outputs

## Outputs

Current outputs include:

- taxonomy_master_v2.csv
- synonym_master.csv
- taxonomy_backbone
- taxonomic hierarchy validation tables
- authority metadata
- validation reports

Future outputs:

- Darwin Core-compatible export tables

## Workflow Architecture

### Current Reproducible Workflow

The following scripts are executed sequentially to generate the taxonomic reference data and collection workbook.

``` text
01_project_setup.R
        ↓
03A_extract_taxonomy_backbone.R
        ↓
03B_build_taxonomy_master_v2.R
        ↓
05_build_synonym_master.R
        ↓
06_export_workbook.R
```

### Supporting Investigation Scripts

The following scripts document the exploratory analyses and validation work undertaken during development:

- `02_explore_taxonomy.R`
- `04_explore_synonyms.R`

These scripts are not required to reproduce the final workbook outputs.

### Design Principle

**Extraction → Classification → Validation → Export**

This separation allows taxonomy reconstruction, rank determination, validation and workbook generation to be tested independently.

## Tools

- R
- RStudio
- Git & GitHub
- TaxonWorks
- tidyverse
- biodiversity information standards: Taxonomic workflows are designed with Darwin Core interoperability in mind, enabling future export and integration with GBIF and other biodiversity data infrastructures.

## Related Projects

- [Searching for Cullum's Bee](https://searchingforcullumanus.com/)
- [Cullumanus GitHub repository](https://github.com/RaraRacing77/cullumanus)
