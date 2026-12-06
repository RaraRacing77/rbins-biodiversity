# ==================================================
# RBINS CICADIDAE COLLECTION REORGANISATION
#
# Script: 03A_extract_taxonomy_backbone.R
#
# Purpose:
# Extract a complete taxonomy backbone from the
# Species File JSON export and classify taxa
# using taxonomic naming conventions.
#
# Author:
# Bart van Hoof
#
# Date:
# 2026-12-06
# ==================================================


# ==================================================
# Create taxonomy_backbone
# ==================================================

taxonomy_backbone <- data.frame(
  OTU_ID = integer(),
  Parent_OTU_ID = integer(),
  Depth = integer(),
  
  Raw_Name = character(),
  Clean_Name = character(),
  
  Leaf_Node = logical(),
  
  stringsAsFactors = FALSE
)


# ==================================================
# extract_taxonomy_backbone()
# ==================================================

extract_taxonomy_backbone <- function(
    node,
    depth = 0,
    parent_otu_id = NA
) {
  
  taxonomy_backbone <<- rbind(
    taxonomy_backbone,
    data.frame(
      OTU_ID = node$otu_id,
      Parent_OTU_ID = parent_otu_id,
      
      Depth = depth,
      
      Raw_Name = node$name,
      Clean_Name = clean_taxon_name(
        node$name
      ),
      
      Leaf_Node = node$leaf_node,
      
      stringsAsFactors = FALSE
    )
  )
  
  if(length(node$descendants) > 0) {
    
    for(child in node$descendants) {
      
      extract_taxonomy_backbone(
        child,
        depth = depth + 1,
        parent_otu_id = node$otu_id
      )
      
    }
    
  }
  
}


# ==================================================
# Build taxonomy backbone
# ==================================================

extract_taxonomy_backbone(taxonomy)


# ==================================================
# Classification helper fields
# ==================================================

taxonomy_backbone$Italicised <- grepl(
  "<i>",
  taxonomy_backbone$Raw_Name
)

taxonomy_backbone$Bracketed <- grepl(
  "^\\[",
  taxonomy_backbone$Clean_Name
)

taxonomy_backbone$Fossil <- grepl(
  "^†",
  taxonomy_backbone$Raw_Name
)


# ==================================================
# Remove fossil marker
# ==================================================

remove_fossil_marker <- function(name) {
  
  trimws(
    sub(
      "^†\\s*",
      "",
      name
    )
  )
  
}

taxonomy_backbone$Working_Name <-
  sapply(
    taxonomy_backbone$Clean_Name,
    remove_fossil_marker
  )


# ==================================================
# Extract scientific name
# ==================================================

extract_scientific_name <- function(name) {
  
  scientific_name <- stringr::str_remove(
    name,
    "\\s+(\\(|[[:upper:]]).*,\\s*\\d{4}\\)?$"
  )
  
  trimws(scientific_name)
  
}

taxonomy_backbone$Scientific_Name <-
  sapply(
    taxonomy_backbone$Working_Name,
    extract_scientific_name
  )


# ==================================================
# Scientific word count
# ==================================================

taxonomy_backbone$Scientific_Word_Count <-
  sapply(
    strsplit(
      taxonomy_backbone$Scientific_Name,
      " "
    ),
    length
  )


# ==================================================
# Candidate rank assignment
# ==================================================

taxonomy_backbone$Rank_Candidate <- NA_character_


# --------------------------
# Genus
# --------------------------

taxonomy_backbone$Rank_Candidate[
  taxonomy_backbone$Italicised &
    taxonomy_backbone$Scientific_Word_Count == 1
] <- "genus"


# --------------------------
# Species
# --------------------------

taxonomy_backbone$Rank_Candidate[
  taxonomy_backbone$Italicised &
    taxonomy_backbone$Scientific_Word_Count == 2
] <- "species"


# --------------------------
# Subspecies
# --------------------------

taxonomy_backbone$Rank_Candidate[
  taxonomy_backbone$Italicised &
    taxonomy_backbone$Scientific_Word_Count == 3
] <- "subspecies"


# --------------------------
# Family
# --------------------------

taxonomy_backbone$Rank_Candidate[
  !taxonomy_backbone$Italicised &
    grepl(
      "idae$",
      taxonomy_backbone$Scientific_Name
    )
] <- "family"


# --------------------------
# Subfamily
# --------------------------

taxonomy_backbone$Rank_Candidate[
  !taxonomy_backbone$Italicised &
    grepl(
      "inae$",
      taxonomy_backbone$Scientific_Name
    )
] <- "subfamily"


# --------------------------
# Tribe
# --------------------------

taxonomy_backbone$Rank_Candidate[
  !taxonomy_backbone$Italicised &
    grepl(
      "ini$",
      taxonomy_backbone$Scientific_Name
    )
] <- "tribe"


# --------------------------
# Subtribe
# --------------------------

taxonomy_backbone$Rank_Candidate[
  !taxonomy_backbone$Italicised &
    grepl(
      "ina$",
      taxonomy_backbone$Scientific_Name
    ) &
    !grepl(
      "inae$",
      taxonomy_backbone$Scientific_Name
    )
] <- "subtribe"


# ==================================================
# Validation
# ==================================================

table(
  taxonomy_backbone$Scientific_Word_Count[
    taxonomy_backbone$Italicised
  ]
)

table(
  taxonomy_backbone$Rank_Candidate,
  useNA = "ifany"
)

# ==================================================
# MILESTONE
#
# Taxonomy backbone successfully extracted.
#
# 4233 taxa processed.
#
# Taxonomic names normalised through:
#
# Raw_Name
#   ↓
# Clean_Name
#   ↓
# Working_Name
#   ↓
# Scientific_Name
#
# Candidate ranks assigned using:
#
# - italicisation
# - scientific word count
# - zoological suffix rules
#
# Fossil taxa preserved.
#
# ==================================================
# FINDING
#
# Taxonomy reconstruction identified a previously
# omitted rank:
#
# Subtribe
#
# Workbook structure should eventually include:
#
# Subfamily
# Tribe
# Subtribe
# Genus
# Species
# Subspecies
#
# ==================================================
# ==================================================

# ==================================================
# Validation
# ==================================================

taxonomy_backbone[
  taxonomy_backbone$Rank_Candidate == "subtribe",
  c(
    "Scientific_Name",
    "Rank_Candidate"
  )
]

taxonomy_backbone[
  taxonomy_backbone$Bracketed,
  c(
    "Scientific_Name",
    "Rank_Candidate"
  )
]

taxonomy_backbone[
  taxonomy_backbone$Fossil,
  c(
    "Scientific_Name",
    "Rank_Candidate"
  )
]

# ==================================================
# STATUS
#
# Taxonomy backbone extraction completed.
#
# Outputs:
# - Scientific_Name
# - Rank_Candidate
# - Fossil
# - Bracketed
# - Italicised
#
# Used as input for:
#
# 03B_build_taxonomy_master_v2.R
#
# ==================================================