# rawmd5.R <S1S2 base> <setting>...  : version-independent md5 of the generated data (raw IEEE bytes of X and y)
a <- commandArgs(TRUE); BASE <- a[1]
source(file.path(BASE, "harness", "generate.R")); source(file.path(BASE, "harness", "methods.R"))
tab <- read_settings(file.path(BASE, "specs", "settings.tsv"))
for (s in a[-1]) {
  d <- gen_data(tab[tab$setting_id == s, ], 1L)
  raw <- c(writeBin(as.vector(d$X), raw(), endian = "little"), writeBin(as.numeric(d$y), raw(), endian = "little"))
  cat(s, R.version.string, "data_md5(serialize)=", digest::digest(list(d$X, d$y), algo = "md5"),
      "raw_md5=", digest::digest(raw, algo = "md5", serialize = FALSE), "dim=", dim(d$X), "\n")
}
