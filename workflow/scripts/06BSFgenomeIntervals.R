# BSF chromsome fragments
chrDf <- data.frame(chr=c("NC_051849.1", "NC_051850.1", "NC_051851.1", "NC_051852.1", "NC_051853.1", "NC_051854.1", "NC_051855.1"),
                    len=as.integer(c(222122703, 191142057, 180357958, 173077783, 116824456, 103444952, 15435017)))

split2len <- function(nam, cLen, fragLen){
  nFrags <- cLen %/% fragLen + 1
  starts <- 0:(nFrags-1) * fragLen
  stops <- 1:nFrags * fragLen
  stops[stops > cLen] <- cLen
  paste0(nam, ":", as.integer(starts), "-", as.integer(stops))
}
#?paste0
split2len("c1", 1009, 100)


frags <- sapply(1:nrow(chrDf), function(i) {
  split2len(chrDf[i,1], chrDf[i,2], 1000000)
}
)
column <- do.call(c, frags)

write.table(column, "~/temp/BSFtemp/BSFintervals", col.names = F, row.names = F, quote = F)
# 100h for 222M
# 1 h fo 2.22 M
# 500h for 1GB
# 1500h for 3 pops