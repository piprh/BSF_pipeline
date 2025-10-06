# module load igmm/apps/bcftools/1.19
bcftools view -m2 -M2 -v snps -R ../gnm/goodRegionsBSF.bed -o AllThreeGoodReg.vcf.gz -Oz AllThree.vcf.gz
