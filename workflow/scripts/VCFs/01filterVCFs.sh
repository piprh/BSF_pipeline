#for i in S?_????.vcf; do echo $i; bcftools filter -i 'QUAL>10' -o ${i%.*}.filt.vcf $i ; done
