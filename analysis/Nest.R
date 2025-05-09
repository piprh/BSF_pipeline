#install.packages("~/git_repos/Nest/Release/Nest_1.1.9.tar.gz", repo=NULL, type="source")


library(Nest)


# dat<- read.table("~/temp/BSF2025/FiveGoodReg.counts",
#                  sep=" ",
#                  header=TRUE)

dat<- read.table("~/temp/BSF2025/all5GoodReg4fold.dosages",
                 sep="\t",
                 header=FALSE)

deps4 <- read.table("~/temp/BSF2025/all5GoodReg4fold.deps",
                    sep="\t",
                    header=FALSE)[,1:7]

head(dat)
head(deps4)

names(dat) <- c("CHR", "POS", "REF", "ALT", "WT", "HF23", "JF23", "JF24", "HF24")
names(deps4) <- c("CHR", "POS", "WT", "HF23", "JF23", "JF24", "HF24")
head(dat)
head(deps4)
relFreqs <- t(apply(dat[,5:9],1,function(x) x/c(48,100,100,100,100)))
dim(relFreqs)
head(relFreqs)
hist(relFreqs[,1])
hist(relFreqs[,2])
hist(relFreqs[,3])
hist(relFreqs[,4])
hist(relFreqs[,5])

datRel <- dat
datRel[,5:9] <- relFreqs


str(deps4)
deps4$WT[deps4$WT == "."] <- "0"
deps4$HF23[deps4$HF23 == "."] <- "0"
deps4$HF24[deps4$HF24 == "."] <- "0"
deps4$JF23[deps4$JF23 == "."] <- "0"
deps4$JF24[deps4$JF24 == "."] <- "0"
deps4$WT <- as.numeric(deps4$WT)
deps4$HF23 <- as.numeric(deps4$HF23)
deps4$HF24 <- as.numeric(deps4$HF24)
deps4$JF23 <- as.numeric(deps4$JF23)
deps4$JF24 <- as.numeric(deps4$JF24)
head(deps4)
str(deps4)


hist(deps4$WT[deps4$WT < 1000], breaks=100)

hist(deps4$HF23, breaks=100)
hist(deps4$HF24, breaks=100)

hist(deps4$JF23[deps4$JF23<1000], breaks=100)
hist(deps4$JF24[deps4$JF23<1000], breaks=100)

# Just --------------------------------------------------------------------
# p.planII
estimateNe(
              p0=datRel$JF23,
              pt=datRel$JF24,
              cov0 = deps4$JF23,
              covt = deps4$JF24,
              t = 11,
              method = c("P.planII", "W.planII", "JR.planII"),
              poolSize = c(50,50)
)

# Nw.planII Njr.planII  Np.planII 
#  68.26014   55.64842   69.69334 



# adding actual depth from VCF did not change much compared to using 100
estimateNe(
  p0=datRel$HF23,
  pt=datRel$HF24,
  cov0 = deps4$HF23,
  covt = deps4$HF24,
  t = 11,
  method = c("P.planII", "W.planII", "JR.planII"),
  poolSize = c(50,50)
)
# Nw.planII Njr.planII  Np.planII 
#  20.72594   16.70261   17.22490 






nejf10m <- estimateWndNe(chr= datRel$CHR,
              pos=datRel$POS,
              p0=datRel$JF23,
              pt=datRel$JF24,
              wndSize = 2e7,
              unit = "bp",
              cov0 = rep(100, nrow(datRel)),
              covt = rep(100, nrow(datRel)),
              t = 11,
              method = "P.planII",
              poolSize = c(50,50)
)




# HiPer -------------------------------------------------------------------



estimateWndNe(chr= datRel$CHR,
              pos=datRel$POS,
              p0=datRel$HF23,
              pt=datRel$HF24,
              wndSize = 10000,
              unit = "SNP",
              cov0 = rep(100, nrow(datRel)),
              covt = rep(100, nrow(datRel)),
              t = 11,
              method = "P.planII",
              poolSize = c(50,50)
)


nehf10m <- estimateWndNe(chr= datRel$CHR,
              pos=datRel$POS,
              p0=datRel$HF23,
              pt=datRel$HF24,
              wndSize = 20000000,
              unit = "bp",
              cov0 = rep(100, nrow(datRel)),
              covt = rep(100, nrow(datRel)),
              t = 11,
              method = "P.planII",
              poolSize = c(50,50)
)

plot(nehf10m$Np.planII,
     nejf10m$Np.planII,
     xlab="HF",
     ylab="JF")
plot(nehf10m$Np.planII,
     nejf10m$Np.planII,
     xlab="HF",
     ylab="JF",
     log="xy")

plot(nejf10m$Np.planII, ylim=c(0, 300))
grid()
points(nehf10m$Np.planII, col=2)

