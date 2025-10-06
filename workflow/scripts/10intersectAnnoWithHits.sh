bedtools intersect -a GCF_905115235.1_iHerIll2.2.curated.20191125_genomic.gff -b pbs100k001perc.bed | awk  '$3=="gene"' > pbs100k001perc.intersect
bedtools intersect -a GCF_905115235.1_iHerIll2.2.curated.20191125_genomic.gff -b pbs100k001permill.bed | awk  '$3=="gene"' > pbs100k001permill.intersect
