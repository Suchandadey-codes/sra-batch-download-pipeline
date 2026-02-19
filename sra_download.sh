#!/bin/bash

set -e  # Exit on error

# Usage check
if [ $# -ne 1 ]; then
    echo "Usage: bash sra_download.sh SRR_ID.txt"
    exit 1
fi

SRA_LIST_FILE=$1

# Create directories
mkdir -p sra_downloads logs results
cd sra_downloads

while IFS= read -r SRA_ID
do
    echo "Processing $SRA_ID"
    echo "Started at: $(date)" >> ../logs/${SRA_ID}.log

    # Download
    prefetch $SRA_ID >> ../logs/${SRA_ID}.log 2>&1

    # Convert to FASTQ
    fasterq-dump $SRA_ID --split-files -O ../results >> ../logs/${SRA_ID}.log 2>&1

    # Compress FASTQ files
    gzip ../results/${SRA_ID}_*.fastq

    # Remove SRA file
    rm -rf $SRA_ID

    echo "Finished at: $(date)" >> ../logs/${SRA_ID}.log
done < "../$SRA_LIST_FILE"

echo "All SRA files processed successfully."
