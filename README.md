<a id="readme-top"></a>

<h3 align="center">BSF Processing Pipeline</h3>

  <p align="center">
    Snakemake pipeline to generate VCF files for new black soldier fly genomic samples.
  </p>
</div>

<!-- GETTING STARTED -->
## Getting Started

Follow the instruction on the [Eddie wiki](https://www.wiki.ed.ac.uk/spaces/SandboxWiki/pages/484051637/How+to+submit+jobs+on+Eddie+cluster+with+Snakemake) to set up an SGE cluster snakemake profile which is used to allow Snakemake to submit jobs to Eddie.

In addition to the modifications, replace:
  ```sh
  print(shell_stdout.decode().strip())
  ```
with:
  ```sh
  print(shell_stdout.strip())
  ```

### Prerequisites

These environments and modules are used in the pipeline, all are available to Highlander lab.
* bawmem2
* freebayes
* bcftools v1.20


<!-- USAGE EXAMPLES -->
## Usage

1. Clone the repo
   ```sh
   git clone https://github.com/HighlanderLab/hbecher_BSFscripts
   ```
2. Add sample names and ploidy in config/config.yaml. All sample names, including previously run samples should be included.
3. Change forward and reverse genome read data filenames in config/config.yaml. Replace the sample name in the filename with {sample}. For example: "workflow/data/{sample}_reads10M_1.fq.gz".
4. Check the pipeline by performing a dry run and printing the shell commands.
```sh
snakemake -np --profile cluster-qsub --use-envmodules
```
5. Run the pipeline. Include the flag -w to increase latency wait time to 90 seconds. This solves the issue of missing output files when running on the cluster.
```sh
snakemake --profile cluster-qsub --use-envmodules -w 90
```

The pipeline produces gzipped vcf files for each sample that are merged into a single multi-sample vcf file. This is then filtered to only include regions specified in gnm/goodRegionsBSF.bed to produce the final gzipped vcf file. The final rule count_alleles produces a tsv file that can be read by R. This currently only contains allele counts but may be adjusted by changing [\\t%AC].

<p align="right">(<a href="#readme-top">back to top</a>)</p>
