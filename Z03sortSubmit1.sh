#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)


#$ -N sort_BSF_S1
#$ -cwd 
#$ -pe sharedmem 8                 
#$ -l h_rt=10:00:00 
#$ -l h_vmem=4G
#$ -P roslin_HighlanderLab
#  These options are:
#  job name: -N
#  use the current working directory: -cwd
#  runtime limit of 5 minutes: -l h_rt
#  memory limit of 1 Gbyte: -l h_vmem
# Initialise the environment modules
. /etc/profile.d/modules.sh

echo "#####################################"
echo "Starting..."
date
echo "#####################################"

module load roslin/miniconda/23.3.1
source activate bawmem2

cd /home/hbecher/scratch/BSFmapcall
#bwa-mem2 index -p ref GCF_905115235.1_iHerIll2.2.curated.20191125_genomic.fna.gz
#bwa-mem2 mem -t 12 ref S1f.fq.gz S1r.fq.gz | samtools view -@ 4 -b > S1.bam
samtools sort -@ 7 -o S1s.bam S1.bam

echo "#####################################"
echo "Done."
date
echo "#####################################"

