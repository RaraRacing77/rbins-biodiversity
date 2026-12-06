# ==================================================
# Rank Reconstruction Investigation
#
# Purpose:
# Investigate rank determination without relying
# primarily on hierarchy depth.
#
# Findings from taxonomy review:
#
# - Some subtribes are classified as genera
# - Some bracketed taxa are classified as
#   subfamilies
# - TaxonWorks JSON does not contain an explicit
#   rank field
#
# Goal:
# Develop determine_rank_v2()
#
# ==================================================

taxonomy_master$Suffix <- NA_character_

taxonomy_master$Suffix[
  grepl("idae$", taxonomy_master$Accepted_Name)
] <- "idae"

taxonomy_master$Suffix[
  grepl("inae$", taxonomy_master$Accepted_Name)
] <- "inae"

taxonomy_master$Suffix[
  grepl("ini$", taxonomy_master$Accepted_Name)
] <- "ini"

taxonomy_master$Suffix[
  grepl("ina$", taxonomy_master$Accepted_Name)
] <- "ina"

table(
  taxonomy_master$Suffix,
  taxonomy_master$Rank
)

taxonomy_master[
  grepl("ina$", taxonomy_master$Accepted_Name),
  c(
    "Accepted_Name",
    "Rank",
    "Parent_OTU_ID"
  )
]

taxonomy_master[
  grepl("^\\[", taxonomy_master$Accepted_Name),
]

# ==================================================
# Candidate Rank Rules
# ==================================================
#
# Family:
# - ends with "idae"
#
# Subfamily:
# - ends with "inae"
#
# Tribe:
# - ends with "ini"
#
# Subtribe:
# - ends with "ina"
#
# Genus:
# - 1 word
# - italicised
#
# Species:
# - 2 words
# - italicised
#
# Subspecies:
# - 3 words
# - italicised
#
# Depth used only as fallback.
#
# ==================================================

taxonomy_master[
  grepl("ina$", taxonomy_master$Accepted_Name),
  c(
    "Accepted_Name",
    "Rank"
  )
]

taxonomy_master[
  taxonomy_master$Rank == "genus" &
    grepl("ina$", taxonomy_master$Accepted_Name),
  c(
    "Accepted_Name",
    "Rank"
  )
]

nrow(
  taxonomy_master[
    taxonomy_master$Rank == "genus" &
      grepl("ina$", taxonomy_master$Accepted_Name),
  ]
)