# inspect repeat positions

rDat <- read.table("~/temp/BSFtemp/genome.rpt",
                   sep="\t",
                   header=F)
head(rDat)
chrs <- sapply(rDat$V1, function(x) substr(strsplit(x, " ")[[1]][[1]], 2, 20), USE.NAMES = F)
?substr
rDat$V1 <- chrs
head(rDat)
write.table(rDat, "~/temp/BSFtemp/genome.rpt.bed",
            col.names = F,
            row.names = F,
            quote = F)
