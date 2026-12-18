outdir  <- "Character_AC_Annotation_parts"
outfile <- "Character_AC_Annotation.csv"

parts <- sort(list.files(outdir, pattern = "^part_\\d{3}\\.bin$", full.names = TRUE))
con <- file(outfile, "wb")
for (p in parts) writeBin(readBin(p, "raw", n = file.size(p)), con)
close(con)

stopifnot(unname(tools::md5sum(outfile)) == readLines(file.path(outdir, "checksum.md5")))
cat("Rebuilt file is byte-identical to the original\n")

d <- read.csv("Character_AC_Annotation.csv")

