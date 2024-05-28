#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)

#$ -N RGs_BSF
#$ -cwd 
#$ -pe sharedmem 8
#$ -l h_rt=10:00:00 
#$ -l h_vmem=4G
#$ -t 1-3 # job IDs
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
#module load java/jdk-20.0.2

cd /home/hbecher/scratch/BSFmapcall
samtools addreplacerg -@ 7 -r 'ID:G$SGE_TASK_ID' -r 'LB:G$SGE_TASK_ID' -r 'SM:G$SGE_TASK_ID' -o S"$SGE_TASK_ID"ndsg.bam S"$SGE_TASK_ID"nds.bam

echo "#####################################"
echo "Done."
date
echo "#####################################"
