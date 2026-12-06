# Project Log

## 2026-10-30

Downloaded Cicadidae taxonomy from Species File.

## 2026-11-02

Completed initial project setup.

Created:

- Workbook structure
- R Project library
- README documentation
- Workflow documentation
- Data dictionary
- Curator notes

Installed required R packages:

- jsonlite
- dplyr
- purrr
- stringr
- tidyr
- openxlsx

### Next step

Investigate JSON structure and determine extraction strategy for taxonomy_master and synonyms. Test import of taxonomy_cicadidae.json.

Successfully imported taxonomy_cicadidae.json.

Top-level taxon:

Cicadidae Batsch, 1789

JSON structure contains:

otu_id name nomenclatural_synonyms descendants leaf_node. The taxonomy is stored as a hierarchical tree structure.

### Next step

Investigate descendant nodes and identify taxonomic hierarchy levels.

Investigated Species File JSON structure.

Hierarchy confirmed:

Family → Subfamily → Tribe → Genus → Species

Species are identified using:

leaf_node = TRUE

Each taxonomic node contains:

- otu_id
- name
- nomenclatural_synonyms
- descendants
- leaf_node

Parent-child relationships are maintained through the descendants field.

### Next step

Create a recursive function to traverse the hierarchy and extract taxa into taxonomy_master.

Successfully imported Species File JSON.

Investigated taxonomic hierarchy.

Confirmed hierarchy:

Family → Subfamily → Tribe → Genus → Species

Created prototype taxonomy_master record:

Aragualna plenalinea OTU_ID 5978

Confirmed extraction of:

- OTU_ID
- Parent_OTU_ID
- Rank
- Taxonomic hierarchy
- Author
- Year

### Next step

Design recursive function to traverse all taxa and populate taxonomy_master automatically.

Successfully created first taxonomy_master records.

Records created:

- Cicadidae (family)
- Aragualna plenalinea (species)

Confirmed ability to:

- Extract OTU_ID
- Extract hierarchy
- Create taxonomy records
- Append records to taxonomy_master

### Next step

Create a recursive traversal function to automatically extract all taxa from the Species File hierarchy.

Phase 3 Progress

Created taxonomy_master dataframe structure.

Successfully generated prototype records for:

Family Species Successfully appended records to taxonomy_master.

Validated field structure:

OTU_ID Rank Parent_OTU_ID Subfamily Tribe Genus Species Accepted_Name Author Year Status Next task: Create extract_taxon() function.

Successfully implemented:

- clean_taxon_name()
- parse_taxon_name()
- create_taxon_record()
- extract_taxon()

Taxonomic records can now be generated automatically.

Verified extraction of:

- OTU_ID
- Parent_OTU_ID
- Rank
- Subfamily
- Tribe
- Genus
- Species
- Accepted_Name
- Author
- Year
- Status

### Next step

Develop recursive traversal function to walk the entire Cicadidae taxonomy tree.

Current milestone:

Taxonomic records can now be extracted automatically.

Next objective:

Develop traverse_taxonomy() function to recursively walk the Species File hierarchy and visit all taxa.

Major milestone achieved.

Successfully implemented recursive traversal of the Species File taxonomy tree.

The function can now visit all taxa within the Cicadidae hierarchy from family level to species level.

Next task:

Generate taxonomy_master records automatically during tree traversal.

Important Finding

Tree traversal works correctly.

Taxonomic hierarchy is not uniform across all branches.

Depth values provide useful context but do not always correspond directly to taxonomic rank.

Future work is required to determine rank assignment logic.

Conducted taxonomy hierarchy analysis using recursive traversal of the Species File JSON export.

Key findings:

- Family = depth 0
- Subfamily = depth 1
- Tribe = depth 2
- Genus predominantly occurs at depth 3
- Species and subspecies occur at multiple depths

Conclusion:

Taxonomic rank cannot be reliably inferred from tree depth alone.

Implemented scientific name parsing:

- clean_taxon_name()
- extract_scientific_name()
- parse_scientific_name()

Scientific name parsing successfully separates:

- Genus
- Species
- Subspecies

Validation results:

1-word scientific names: 656 2-word scientific names: 3440 3-word scientific names: 135 4-word scientific names: 2

The two 4-word cases were caused by the author name "Ōuchi" being incorrectly identified as part of the scientific name.

Parsing accuracy considered acceptable (\>99%).

Decision:

Future rank determination will be based on parsed scientific names rather than hierarchy depth.

### Next step

Integrate parsing, rank determination and recursive traversal to automatically populate taxonomy_master.

Known Issues

A small number of taxa enclosed in square brackets (e.g. [Cicada] acutipennis) are currently assigned an incorrect rank.

The issue affects a very small number of records and can be corrected manually in the final workbook.

The underlying taxon names and OTU identifiers remain correct.

Authority parsing currently extracts:

- Author
- Year

Parentheses indicating changed generic combination are not currently preserved.

Potential future enhancement: Store complete authority string separately.

Current Status

Successfully generated a complete taxonomy backbone containing 4,233 taxa from the Species File JSON export.

Recursive traversal, scientific-name parsing, authority parsing and hierarchy processing are operational.

The exported CSV requires further validation before being adopted as the final taxonomy master file.

Next session:

- Review CSV structure
- Validate rank assignments
- Validate lineage fields
- Refine export model

# Project Log

## 2026-11-08

### Taxonomy Backbone Development

Completed major refactoring of `03_build_taxonomy_master.R`.

#### Code Cleanup

Retired legacy functions from the active workflow:

- `parse_taxon_name()`
- `create_taxon_record()`
- `extract_taxon()`

Retained as commented legacy code for reference.

Moved exploratory and validation activities out of the production workflow.

------------------------------------------------------------------------

### Scientific Name Parsing

Implemented dedicated parsing functions:

- `extract_scientific_name()`
- `parse_scientific_name()`
- `parse_authority()`

Scientific names are now separated reliably from author/year information.

Validated against the complete Cicadidae Species File export.

------------------------------------------------------------------------

### Unicode Authority Handling

Identified parsing failures caused by author names containing Unicode uppercase characters.

Example:

\`\`\`text Katoa tenmokuensis Ōuchi, 1938

Known Issues

A small number of fossil taxa do not conform to the standard Family → Subfamily → Tribe → Genus → Species hierarchy.

For these taxa, Rank and Tribe may be populated incorrectly because hierarchy depth is interpreted using rules developed from extant taxa.

Core taxonomic information remains correct:

- OTU_ID
- Accepted_Name
- Genus
- Species
- Author
- Year
- Fossil status

Issue deferred pending fossil taxonomy review. (resolved)

Known Taxonomy Edge Cases

A small number of bracketed taxa remain:

- [Cicada] ...
- [Sawda] ...
- [Tettigonia] ...

These taxa represent uncertain or historical generic placements and do not conform to the standard hierarchy used by the majority of the dataset.

Core taxonomic information is retained:

- OTU_ID
- Parent_OTU_ID
- Accepted_Name
- Author
- Year
- Authority

Further review deferred pending synonym and nomenclatural analysis.

## 2026-11-08

Completed taxonomy backbone generation.

Outputs:

- taxonomy_master.csv
- 4,233 accepted taxa processed

Enhancements:

- Scientific name parsing
- Authority extraction
- Parenthesised authority detection
- Fossil detection
- Unicode authority handling
- Subfamily and tribe lineage tracking

Validation:

- 4,233 taxa processed successfully
- Authority column added (TRUE/FALSE)
- Subfamily propagation restored

Investigation of synonym data:

count_synonyms(taxonomy)

Result:

- 3,070 nomenclatural synonyms detected

Decision:

Synonym processing will be developed as a separate workflow in:

04_build_synonym_master.R

## 2026-11-11

### Synonym Exploration

Created and populated a raw synonym dataset.

Developed:

- find_synonyms()
- find_synonym_examples()
- extract_synonyms()

Results:

- 3,070 synonym records identified
- 3,070 synonym records extracted
- Extraction count matched recursive count exactly

Output:

synonym_master_raw.csv

Structure:

- Accepted_OTU_ID
- Accepted_Name
- Synonym_Text

### Findings

Synonym records include:

- Nomenclatural synonyms
- Misspellings ([sic])
- Historical combinations
- Rank variants
- Variety names
- Nomenclatural notes ("non")

### Workflow Revision

Synonym processing split into:

04_explore_synonyms.R Exploration and extraction

05_build_synonym_master.R Cleaning and transformation

06_export_workbook.R Final workbook export

### Synonym Master

Started synonym cleaning workflow.

Implemented:

clean_synonym_text()

Current cleaning:

- Remove HTML tags (<i></i>)

Example:

Before: <i>Carinata</i> [sic] Amyot & Audinet-Serville, 1843

After: Carinata [sic] Amyot & Audinet-Serville, 1843

Next tasks:

- Extract Notes field
- Handle [sic]
- Handle "non"
- Handle varieties
- Resolve character encoding issues
- Populate final synonym worksheet

## 2026-11-29

### Synonym Master Development

Resumed synonym processing work after a project pause.

Re-established project execution sequence and confirmed that all prerequisite functions and objects were loading correctly.

Verified:

- taxonomy loaded successfully
- synonym extraction functions available
- synonym_master_raw rebuilt successfully
- 3,070 synonym records recovered

------------------------------------------------------------------------

### Parser Review

Investigated authority parsing across all 3,070 synonym records.

Key finding:

Authority citations occur in two primary formats:

- Species Author, YYYY
- Species (Author, YYYY)

Subgeneric names embedded within scientific names required
special handling to avoid loss of taxonomic information.

A revised extraction workflow was developed to:

- Remove authority information
- Preserve subgeneric names
- Preserve accepted taxon links
- Preserve OTU identifiers

Resulting synonym extraction accuracy exceeds 99% based on
manual review of identified edge cases.

### Notes Extraction

Created a Notes field and extracted common nomenclatural annotations from synonym strings.

Categories identified:

| Note Type | Records |
|-----------|--------:|
| [sic]     |   1,457 |
| non       |     203 |
| var.      |     308 |

The Notes field is now populated during synonym processing.

------------------------------------------------------------------------

### Synonym Cleaning

Implemented cleaning workflow to:

- Remove HTML formatting tags
- Remove nomenclatural notes from synonym strings
- Preserve accepted taxon names
- Preserve OTU identifiers

Created:

\`\`\`r Synonym_Text Synonym_Clean

## 2026-12-06

### Taxonomy Backbone Reconstruction

Began development of a new taxonomy reconstruction workflow independent of the original depth-based rank assignment system.

Created:

03A_extract_taxonomy_backbone.R

Purpose:

Extract taxonomy structure from the Species File JSON export while preserving hierarchy information and postponing rank assignment.

---

### Architecture Change

Previous workflow:

JSON
→ determine_rank()
→ taxonomy_master

New workflow:

JSON
→ taxonomy_backbone
→ taxonomy classification
→ taxonomy_master_v2

This separates extraction from interpretation and allows rank logic to be validated independently.

---

### Taxonomy Backbone

Successfully extracted:

- 4,233 taxonomic records

Fields currently retained:

- OTU_ID
- Parent_OTU_ID
- Depth
- Raw_Name
- Clean_Name
- Leaf_Node

Additional investigation fields:

- Italicised
- Bracketed
- Fossil
- Working_Name
- Scientific_Name
- Scientific_Word_Count
- Rank_Candidate

---

### Scientific Name Classification

Developed rank classification based on taxonomic naming conventions rather than hierarchy depth.

Current approach:

Italicised taxa:

- 1 word → Genus
- 2 words → Species
- 3 words → Subspecies

Non-italicised taxa:

- -idae → Family
- -inae → Subfamily
- -ini → Tribe
- -ina → Subtribe

Results:

Family      1
Subfamily   5
Tribe      57
Subtribe   31
Genus     563
Species  3442
Subspecies 134

All 4,233 records classified.

---

### Bracketed Taxa

Validated bracketed names such as:

[Purana] ubina

These are now correctly classified using the scientific-name workflow and no longer require depth-based interpretation.

---

### Fossil Taxa

Implemented separate fossil handling.

Current fossil count:

48 taxa

Fossil marker (†) is preserved independently from rank assignment.

Scientific names are now extracted after removal of the fossil marker.

---

### Source Data Issue

#### Fidicinoides kirkaldyi

Investigation suggests that Fidicinoides kirkaldyi has been incorrectly marked as a fossil in the source taxonomy.

Evidence indicates that this is an extant species and that the fossil designation likely originates from a historical data-entry error.

Decision:

- Preserve the original source value during import.
- Do not silently correct generated output.
- Record the issue through a documented exceptions workflow.
- Future correction should be implemented through a formal exception table and/or the taxonomic_issues sheet.

This serves as the reference example for handling source-data anomalies.

---

### Next Steps

- Validate the 31 candidate subtribes.
- Build taxonomy_master_v2 from taxonomy_backbone.
- Introduce Subtribe as a formal workbook field.
- Design exception-handling workflow.
- Compare taxonomy_master_v2 against the original taxonomy_master output.

## 2026-12-06

### Taxonomy Backbone Reconstruction

Developed a new taxonomy reconstruction workflow independent
of hierarchy depth.

Created:

03A_extract_taxonomy_backbone.R

Purpose:

Extract taxonomy structure while preserving source hierarchy
and taxonomic naming information.

---

### Classification Engine

Developed rank classification based on taxonomic naming
conventions rather than hierarchy depth.

Rules validated:

Non-italicised taxa:

- idae  → Family
- inae  → Subfamily
- ini   → Tribe
- ina   → Subtribe

Italicised taxa:

- 1 word  → Genus
- 2 words → Species
- 3 words → Subspecies

Results:

Family       1
Subfamily    5
Tribe       57
Subtribe    31
Genus      530
Species   3475
Subspecies 134

All 4233 taxa classified.

---

### Fossils

48 fossil taxa identified.

Implemented fossil-aware name cleaning and preserved taxonomic
classification independently of fossil status.

Status values:

- Accepted
- Fossil

---

### Bracketed Taxa

Validated bracketed taxa such as:

[Purana] ubina

These now classify correctly as species-level records.

---

### Authority Parsing

Migrated authority extraction from the original workflow.

Resolved final known parsing issue affecting bracketed taxa:

Example:

[Cicada] acutipennis Walker, 1858

Now correctly returns:

Author = Walker
Year = 1858

without contaminating the Author field with the
scientific name.

---

### Taxonomy Master V2

Developed a rank-independent taxonomy reconstruction workflow.

Created:

03A_extract_taxonomy_backbone.R

and

03B_build_taxonomy_master_v2.R

Key architectural change:

Previous taxonomy master relied heavily on
hierarchy depth.

New workflow:

taxonomy JSON
→ taxonomy_backbone
→ Scientific_Name
→ Rank_Candidate
→ taxonomy_master_v2

Classification based on:

- Scientific name structure
- Taxonomic suffixes
- Parent-child relationships

rather than hierarchy depth.

Results:

Family       1
Subfamily    5
Tribe       57
Subtribe    31
Genus      530
Species    3475
Subspecies 134

Total:

4233 taxa

Authority parsing updated to correctly handle
bracketed taxa such as:

[Cicada] acutipennis Walker, 1858

which now correctly returns:

Author = Walker

Status:

taxonomy_master_v2 considered functionally complete
and ready for workbook integration.

---

### Source Data Issue

Fidicinoides kirkaldyi appears to be incorrectly
flagged as a fossil in the source taxonomy.

Decision:

- Preserve source value in generated datasets.
- Record issue in future exception workflow.
- Do not apply undocumented manual corrections.

---

### Status

taxonomy_master_v2 considered functionally complete.

Next steps:

- Compare taxonomy_master_v2 with original taxonomy_master.
- Add Accepted_Rank field to synonym_master.
- Integrate datasets into workbook template.
- Develop exception-handling workflow.

Dropdowns to implement

- Identification_Status
- Issue_Type
- Issue_Status (recommended)

Controlled vocabularies identified for workbook
implementation.

Required dropdowns:

Identification_Status

- Confirmed
- Provisional
- Doubtful
- Misidentified
- Unidentified
- Requires expert review

Issue_Type

- Identification
- Synonymy
- Fossil flag
- Hierarchy
- Authorship
- Missing taxon
- Collection placement
- Source-data anomaly

Recommended:

Issue_Status

- Open
- Under Review
- Resolved
- Deferred

Implementation deferred to
06_export_workbook.R.

