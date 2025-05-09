#install.packages("~/Downloads/poolSeq-0.3.5.tar.gz", repo=NULL, type="source")


# Load/prepare data -------------------------------------------------------



dat<- read.table("~/temp/BSF2025/FiveGoodReg.counts",
                 sep=" ",
                 header=TRUE)
head(dat)
# do all data cols start with 0?
dat[which(substr(dat$HF2025, 1, 1) != "0"),]
# remove these
dat <- dat[-which(substr(dat$HF2025, 1, 1) != "0"),]

dat[which(substr(dat$HF2025, 1, 1) != "0"),]

freqs1 <- t(apply(dat, 1, function(x){
  all0 <- sapply(x[4:8], function(y) strsplit(y, ";")[[1]][1])
  as.numeric(sapply(all0, function(y) strsplit(y, ":")[[1]][2]))
}))

freqs2 <- t(apply(dat, 1, function(x){
  all0 <- sapply(x[4:8], function(y) strsplit(y, ";")[[1]][2])
  as.numeric(sapply(all0, function(y) strsplit(y, ":")[[1]][2]))
}))


head(freqs2)

freqSum <- freqs1 + freqs2

col3RefIndex <- (freqSum[,3] == 48)

rfreqs <- t(apply(dat, 1, function(x){
  all0 <- sapply(x[4:8], function(y) strsplit(y, ";")[[1]][1])
  as.numeric(sapply(all0, function(y) strsplit(y, ":")[[1]][2])) / 100
}))

#set bodged one to 1
rfreqs[col3RefIndex,3] <- 1.0
dat[1:5,]
head(rfreqs)
dimnames(rfreqs) <- list(NULL,names(dat)[4:8])
rfreqs <- as.data.frame(rfreqs)

hist(rfreqs$HF2025)
hist(rfreqs$JF2025)
hist(rfreqs$G1)
hist(rfreqs$G2)
hist(rfreqs$G3)


library(poolSeq)
?poolSeq



# test data ---------------------------------------------------------------


simTraj <- wf.traj(p0=0.05, Ne=1000, t=seq(0, 60, by=10), s=0.1, h=0.5)
simTraj

est <- estimateSH(simTraj, Ne=1000, t=seq(0, 60, by=10), h=0.5)
confint.estsh(est)



# confint seems to require at least 3 time points
est2 <- estimateSH(simTraj[1:2], Ne=1000, t=seq(0, 60, by=10)[1:2], h=0.5)
confint.estsh(est2)

est3 <- estimateSH(simTraj[1:3], Ne=1000, t=seq(0, 60, by=10)[1:3], h=0.5)
confint.estsh(est3)





# simulate allele frequency trajectories under constant selection coefficient (and dominance)
tp <- seq(0, 100, by=10)
Ne <- 1000
traj <- wf.traj(p0=rep(0.05, times=3), Ne=Ne, t=tp, s=0.1, h=0.5, haploid=FALSE)

# test the null hypothesis that selection coefficients are identical between replicates
compareSH(traj=traj, t=tp, Ne=Ne, haploid=FALSE, N.pval = 100, h=0.5) ##### takes about 15 sec #####

