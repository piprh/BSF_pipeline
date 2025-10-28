# module load igmm/apps/bcftools/1.19

# Concatenate
#bcftools concat -o S1.vcf S1_????.filt.vcf
#bcftools concat -o S2.vcf S2_????.filt.vcf
#bcftools concat -o S3.vcf S3_????.filt.vcf

# Compress
#bgzip S1.vcf
#bgzip S2.vcf
#bgzip S3.vcf

# Index compressed files
bcftools index S1.vcf.gz
bcftools index S2.vcf.gz
bcftools index S3.vcf.gz

