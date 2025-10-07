#!/bin/bash

#Input file and sample names
input_bam="$1"
chunk_size=$2
output_dir="$3"
mkdir -p "$output_dir"

tmp=${input_bam#*/}
sample=${tmp%.bam*}
# Get list of chromosomes from BAM file where mapped reads > 0
chromosomes=($(samtools idxstats "$input_bam" | awk '$3 > 0 {print $1}'))

# Split chromosomes into chunks of specified size
for chromosome in "${chromosomes[@]}"
do
    # Get chromosome length
    chr_length=$(samtools idxstats "$input_bam" | awk -v chr="$chromosome" '$1 == chr {print $2}')

    start=0
    chunk_i=1

    while [ $start -lt $chr_length ]
    do
        end=$((start + chunk_size))
        
        if [ $end -gt $chr_length ]; then
            end=$chr_length
        fi

        output_chunk="${output_dir}/${chromosome}.${chunk_i}.bam"
        samtools view -b "$input_bam" "$chromosome:$start-$end" > "$output_chunk"
        start=${end}
        chunk_i=$((chunk_i + 1))
    done
done

