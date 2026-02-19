🧬 SRA Batch Download and FASTQ Conversion Pipeline
📌 Overview

This repository contains a simple Bash pipeline to:

1. Download SRA datasets using prefetch

2. Convert .sra files to FASTQ format

3. Compress FASTQ files

4. Maintain logs for each sample

This project is designed for large-scale NGS data processing and automation.

⚙️ Requirements

1. Linux environment

2. SRA Toolkit installed
https://github.com/ncbi/sra-tools

3. Check installation:

prefetch --version
fasterq-dump --version

📂 Input File Format

1. Create a file (e.g., SRR_ID.txt) with one SRA ID per line:

SRR12345678
SRR12345679


🚀 How to Run
chmod +x sra_download.sh
bash sra_download.sh SRR_ID.txt

📁 Output Structure
results/     → FASTQ files (.fastq.gz)
logs/        → Individual sample logs
sra_downloads/ → Temporary SRA files

🔬 Applications

RNA-seq data download

Whole genome sequencing

Metagenomics datasets

Variant calling pipelines

GWAS data preparation

📈 Future Improvements

Add parallel processing

Add quality control (FastQC)

Add trimming (fastp)

Add MultiQC summary

Add Nextflow version

Docker container support

👩‍💻 Author

Suchanda Dey
PhD – Microbial Genomics | Bioinformatics | NGS Pipelines
