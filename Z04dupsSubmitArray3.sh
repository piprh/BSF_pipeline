#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)

#$ -N dups_BSF
#$ -cwd 
#$ -pe sharedmem 4
#$ -l h_rt=10:00:00 
#$ -l h_vmem=30G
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
module load java/jdk-20.0.2

pjar=/exports/cmvm/eddie/eb/groups/HighlanderLab/anaconda/envs/bawmem2/share/picard-3.0.0-0/picard.jar

cd /home/hbecher/scratch/BSFmapcall
#picard MarkDuplicates I=S"$SGE_TASK_ID"n.bam O=S"$SGE_TASK_ID"nd.bam M=S"$SGE_TASK_ID"nd.txt ASSUME_SORT_ORDER=queryname #SORTING_COLLECTION_SIZE_RATIO=0.15
java -Xms512m -Xmx8g -Djava.io.tmpdir=/exports/eddie/scratch/hbecher -jar $pjar MarkDuplicates I=S"$SGE_TASK_ID"n.bam O=S"$SGE_TASK_ID"nd.bam M=S"$SGE_TASK_ID"nd.txt ASSUME_SORT_ORDER=queryname
echo "#####################################"
echo "Done."
date
echo "#####################################"
