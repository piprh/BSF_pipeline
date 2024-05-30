#!/bin/sh
# qsub ....sh
# Grid Engine options (lines prefixed with #$)

#$ -N BSFcallingChrEnds
#$ -cwd 
#$ -l h_rt=10:00:00 
#$ -l h_vmem=10G
#$ -t 1-21 # job IDs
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

#module load roslin/miniconda/23.3.1
#source activate bawmem2
#module load java/jdk-20.0.2
module load roslin/freebayes/1.3.2
cd /home/hbecher/scratch/BSFmapcall

i=`head -n $SGE_TASK_ID BSFcallCommandsChrEnds.sh | tail -n 1`
echo $i
$i



echo "#####################################"
echo "Done."
date
echo "#####################################"
