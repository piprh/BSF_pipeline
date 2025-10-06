#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)


#$ -N map_BSF_S3
#$ -cwd 
#$ -pe sharedmem 16                 
#$ -l h_rt=24:00:00 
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

module load miniforge #PH-290925 Eddie migrating from Anaconda to Miniforge3
source activate bawmem2 

mkdir -p /home/$(whoami)/scratch && cd $_ #PH-290925 Make directory and migrate into it
#bwa-mem2 index -p ref GCF_905115235.1_iHerIll2.2.curated.20191125_genomic.fna.gz

bwa-mem2 mem -t 12 ref S3reads10M_1.fq.gz  S3reads10M_2.fq.gz | samtools view -@ 4 -b > S3.bam #PH-290925 10M test files input


echo "#####################################"
echo "Done."
date
echo "#####################################"

