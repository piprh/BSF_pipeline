#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)


#$ -N sortName_BSF
#$ -cwd 
#$ -pe sharedmem 8                 
#$ -l h_rt=10:00:00 
#$ -l h_vmem=4G
#$ -P roslin_HighlanderLab
#$ -t 1-3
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
samtools sort -@ 7 -o S"$SGE_TASK_ID"nds.bam S$SGE_TASK_ID"nd.bam"

echo "#####################################"
echo "Done."
date
echo "#####################################"

