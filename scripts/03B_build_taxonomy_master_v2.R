# ==================================================
# RBINS CICADIDAE COLLECTION REORGANISATION
#
# Script: 03B_build_taxonomy_master_v2.R
#
# Purpose:
# Build taxonomy_master_v2 from the reconstructed
# taxonomy backbone.
#
# Prerequisites:
#
# 01_project_setup.R
# 03A_extract_taxonomy_backbone.R
#
# Required object:
#
# taxonomy_backbone
#
# Expected records:
#
# 4233
#
# ==================================================

if(!exists("taxonomy_backbone")) {
  
  stop(
    "Run 03A_extract_taxonomy_backbone.R first."
  )
  
}

# ==================================================
# Initial taxonomy master population
# ==================================================

taxonomy_master_v2 <- data.frame(
  OTU_ID = taxonomy_backbone$OTU_ID,
  Rank = taxonomy_backbone$Rank_Candidate,
  Parent_OTU_ID = taxonomy_backbone$Parent_OTU_ID,
  
  Subfamily = NA_character_,
  Tribe = NA_character_,
  Subtribe = NA_character_,
  Genus = NA_character_,
  Species = NA_character_,
  Subspecies = NA_character_,
  
  Accepted_Name = taxonomy_backbone$Scientific_Name,
  
  Author = NA_character_,
  Year = NA_integer_,
  Authority = FALSE,
  
  Status = ifelse(
    taxonomy_backbone$Fossil,
    "Fossil",
    "Accepted"
  ),
  
  stringsAsFactors = FALSE
)

dim(taxonomy_master_v2)

# ==================================================
# Initial taxonomy master population
# ==================================================

taxonomy_master_v2$OTU_ID <-
  taxonomy_backbone$OTU_ID

taxonomy_master_v2$Rank <-
  taxonomy_backbone$Rank_Candidate

taxonomy_master_v2$Parent_OTU_ID <-
  taxonomy_backbone$Parent_OTU_ID

taxonomy_master_v2$Accepted_Name <-
  taxonomy_backbone$Scientific_Name

taxonomy_master_v2$Status <-
  ifelse(
    taxonomy_backbone$Fossil,
    "Fossil",
    "Accepted"
  )

find_parent <- function(
    parent_id
) {
  
  taxonomy_backbone[
    taxonomy_backbone$OTU_ID == parent_id,
  ]
  
}

# ==================================================
# Find ancestor by rank
# ==================================================

find_ancestor_rank <- function(
    otu_id,
    target_rank
) {
  
  current <- taxonomy_backbone[
    taxonomy_backbone$OTU_ID == otu_id,
  ]
  
  while(nrow(current) > 0) {
    
    if(current$Rank_Candidate == target_rank) {
      
      return(
        current$Scientific_Name
      )
      
    }
    
    parent_id <- current$Parent_OTU_ID
    
    if(is.na(parent_id)) {
      
      return(NA_character_)
      
    }
    
    current <- taxonomy_backbone[
      taxonomy_backbone$OTU_ID == parent_id,
    ]
    
  }
  
  NA_character_
  
}

# ==================================================
# Populate lineage fields
# ==================================================

taxonomy_master_v2$Subfamily <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "subfamily"
  )

taxonomy_master_v2$Tribe <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "tribe"
  )

taxonomy_master_v2$Subtribe <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "subtribe"
  )

taxonomy_master_v2$Genus <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "genus"
  )

taxonomy_master_v2$Species <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "species"
  )

taxonomy_master_v2$Subspecies <-
  sapply(
    taxonomy_master_v2$OTU_ID,
    find_ancestor_rank,
    target_rank = "subspecies"
  )

# ==================================================
# Extract authority information
# ==================================================

parse_authority <- function(name) {
  
  scientific_name <- extract_scientific_name(name)
  
  authority_text <- trimws(
    substring(
      name,
      nchar(scientific_name) + 1
    )
  )
  
  year_match <- regmatches(
    authority_text,
    regexpr(
      "[0-9]{4}",
      authority_text
    )
  )
  
  year <- suppressWarnings(
    as.integer(year_match)
  )
  
  author <- gsub(
    ",?\\s*[0-9]{4}\\)?",
    "",
    authority_text
  )
  
  author <- gsub(
    "^\\(",
    "",
    author
  )
  
  author <- trimws(author)
  
  parenthesised <- grepl(
    "^\\(",
    authority_text
  )
  
  list(
    author = author,
    year = year,
    parenthesised = parenthesised
  )
  
}

authority_data <- lapply(
  taxonomy_backbone$Working_Name,
  parse_authority
)

taxonomy_master_v2$Author <-
  sapply(
    authority_data,
    function(x) x$author
  )

taxonomy_master_v2$Year <-
  sapply(
    authority_data,
    function(x) x$year
  )

taxonomy_master_v2$Authority <-
  sapply(
    authority_data,
    function(x) x$parenthesised
  )

# ==================================================
# VALIDATED CLASSIFICATION RULES
#
# Non-italicised taxa:
#
# idae  -> family
# inae  -> subfamily
# ini   -> tribe
# ina   -> subtribe
#
# Italicised taxa:
#
# 1 word  -> genus
# 2 words -> species
# 3 words -> subspecies
#
# Validation date:
# 2026-12-06
#
# ==================================================
# ==================================================
# MILESTONE
#
# taxonomy_master_v2 generated successfully.
#
# 4233 taxa processed.
#
# Fields populated:
#
# - OTU_ID
# - Rank
# - Parent_OTU_ID
# - Subfamily
# - Tribe
# - Subtribe
# - Genus
# - Species
# - Subspecies
# - Accepted_Name
# - Author
# - Year
# - Authority
# - Status
#
# Based on taxonomy_backbone rather than
# hierarchy depth.
#
# ==================================================

write.csv(
  taxonomy_master_v2,
  "output/taxonomy_master_v2_PREVIEW.csv",
  row.names = FALSE
)

write.csv(
  taxonomy_master_v2,
  "data_processed/taxonomy_master_v2.csv",
  row.names = FALSE
)

cat(
  "taxonomy_masterv2.csv exported successfully.\n"
)