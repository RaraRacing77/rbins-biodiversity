# Workflow

## Phase 1 - Project Setup

Status: Complete

### Tasks

- Create project structure
- Create README worksheet
- Download Species File taxonomy
- Create R project

------------------------------------------------------------------------

## Phase 2 - Import Taxonomy

Status: Complete

### Tasks

- Import taxonomy_cicadidae.json
  - 01_project_setup.R
- Investigate JSON structure
  - 02_explore_taxonomy.R
- Document data fields

------------------------------------------------------------------------

## Phase 3 - Build Taxonomy Master

Status: Complete

### Tasks

- Extract accepted taxa
- Build hierarchy
- Populate taxonomy_master

------------------------------------------------------------------------

## Phase 4 - Build Synonym Table

Status: Complete

### Tasks

- Investigate synonym structure
  - 04_explore_synonyms.R
- Extract synonyms
- Link to accepted taxa
- Populate synonyms worksheet
  - 05_build_synonym_master.R

------------------------------------------------------------------------

## Phase 5 - Validation

Status: Pending

### Tasks

- Review with curator
- Correct issues
- Freeze Version 1.0

## Script Execution Order

1. 01_project_setup.R

   Loads JSON export and required packages.

2. 03_build_taxonomy_master.R

   Loads taxonomy parsing functions.

3. 04_explore_synonyms.R

   Extracts raw synonym records.

4. 05_build_synonym_master.R

   Cleans and transforms synonym data.

5. 06_export_workbook.R

   Exports final workbook.
   
   ## Restarting the Project

After opening RStudio:

source("scripts/01_project_setup.R")

source("scripts/03_build_taxonomy_master.R")

source("scripts/04_explore_synonyms.R")

source("scripts/05_build_synonym_master.R")
