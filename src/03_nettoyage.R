# ==============================================================================
# 03_nettoyage.R
# Ce script transforme les données brutes en données exploitables.
# ==============================================================================

# Nettoyage des données
df <- df_raw |>
  filter(CNT == "FRA")

# Exportation des données nettoyées vers S3
MY_BUCKET <- "<votre_bucket>"
FILE_KEY_OUT_S3 <- "<dossier>/<nom_fichier>.csv"

aws.s3::s3write_using(
  df,
  FUN = function(x, ...) readr::write_delim(x, delim = ";", ...),
  object = FILE_KEY_OUT_S3,
  bucket = MY_BUCKET,
  opts = list("region" = "")
)

