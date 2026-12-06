# ==================================================
# RBINS CICADIDAE COLLECTION REORGANISATION
#
# Script: 05_build_synonym_master.R
#
# Purpose:
# Transform raw synonym data into the final
# synonym worksheet structure.
#
# Input:
# synonym_master_raw.csv
#
# Output:
# synonym_master.csv
#
# Author:
# Bart van Hoof
#
# Date:
# 2026-11-11
# ==================================================
# ==================================================
# FUTURE ENHANCEMENTS
#
# - Add Accepted_Rank
# - Add Accepted_Status
# - Add validation against taxonomy_master
# - Integrate workbook export
#
# ==================================================

# ==================================================
# Clean text - remove HTML tags
# ==================================================

clean_synonym_text <- function(text) {
  
  text <- gsub(
    "<i>|</i>",
    "",
    text
  )
  
  trimws(text)
  
}

synonym_master_raw$Synonym_Text <-
  sapply(
    synonym_master_raw$Synonym_Text,
    clean_synonym_text
  )


# ==================================================
# Extract notes
# ==================================================

synonym_master_raw$Notes <- NA_character_

synonym_master_raw$Notes[
  grepl(
    "\\[sic\\]",
    synonym_master_raw$Synonym_Text
  )
] <- "[sic]"

synonym_master_raw$Notes[
  grepl(
    "non ",
    synonym_master_raw$Synonym_Text
  )
] <- "non"

synonym_master_raw$Notes[
  grepl(
    "var\\.",
    synonym_master_raw$Synonym_Text
  )
] <- "var."


# ==================================================
# Remove note text from synonym string
# ==================================================

remove_notes <- function(text) {
  
  text <- gsub(
    "\\s*\\[sic\\]",
    "",
    text
  )
  
  text <- gsub(
    "\\s+non .*",
    "",
    text
  )
  
  text <- gsub(
    "\\s+var\\..*",
    "",
    text
  )
  
  trimws(text)
  
}

synonym_master_raw$Synonym_Clean <-
  sapply(
    synonym_master_raw$Synonym_Text,
    remove_notes
  )


# ==================================================
# Original synonym parser
# ==================================================

extract_synonym_name <- function(text) {
  
  text <- sub(
    "\\s+[[:upper:]].*$",
    "",
    text
  )
  
  trimws(text)
  
}

synonym_master_raw$Synonym <-
  sapply(
    synonym_master_raw$Synonym_Clean,
    extract_synonym_name
  )


# ==================================================
# Remove trailing authority
# ==================================================

remove_trailing_authority <- function(text) {
  
  sub(
    "\\s*\\([A-Za-z].*,\\s*[0-9]{4}\\)$",
    "",
    text
  )
  
}

synonym_master_raw$Synonym_Final <-
  sapply(
    synonym_master_raw$Synonym,
    remove_trailing_authority
  )

# ==================================================
# Extract synonym name
#
# Removes authority strings while preserving
# subgenera.
# ==================================================

synonym_master_raw$Synonym_Best <- sub(
  "\\s*\\([^)]*,\\s*[0-9]{4}\\)$",
  "",
  synonym_master_raw$Synonym_Clean
)

synonym_master_raw$Synonym_Best <- sub(
  "\\s+[A-ZÀ-ÖØ-Ý][^,]*,\\s*[0-9]{4}$",
  "",
  synonym_master_raw$Synonym_Best
)

synonym_master_raw$Synonym_Best <-
  trimws(
    synonym_master_raw$Synonym_Best
  )

# ==================================================
# Populate synonym master
# ==================================================

synonym_master <- data.frame(
  Synonym = synonym_master_raw$Synonym_Best,
  Accepted_Name = synonym_master_raw$Accepted_Name,
  OTU_ID = synonym_master_raw$Accepted_OTU_ID,
  Notes = synonym_master_raw$Notes,
  stringsAsFactors = FALSE
)

write.csv(
  synonym_master,
  "data_processed/synonym_master.csv",
  row.names = FALSE
)

cat(
  "synonym_master.csv exported successfully.\n"
)

# ==================================================
# MILESTONE
#
# synonym_master successfully generated.
#
# Outputs:
# - Synonym
# - Accepted_Name
# - OTU_ID
# - Notes
#
# Processing:
# - HTML removed
# - Notes extracted
# - Authorities removed
# - Subgenera preserved
#
# Status:
# Ready for workbook export.
#
# ==================================================