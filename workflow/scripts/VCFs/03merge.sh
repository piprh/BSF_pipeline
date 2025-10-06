# module load igmm/apps/bcftools/1.19
bcftools merge  -o AllThree.vcf S1.vcf.gz S2.vcf.gz S3.vcf.gz
bcftools index AllThree.vcf.gz
