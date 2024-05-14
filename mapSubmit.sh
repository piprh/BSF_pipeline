#!/bin/sh
# qsub mapSubmit.sh
# Grid Engine options (lines prefixed with #$)


#$ -N hello
#$ -cwd 
#$ -P roslin_HighlanderLab
#$ -l h_rt=00:01:00 
#  These options are:
#  job name: -N
#  use the current working directory: -cwd
#  runtime limit of 5 minutes: -l h_rt
#  memory limit of 1 Gbyte: -l h_vmem
# Initialise the environment modules
. /etc/profile.d/modules.sh



echo Hello world!
