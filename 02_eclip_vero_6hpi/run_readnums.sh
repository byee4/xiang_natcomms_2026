#!/bin/bash

### runs samtools to get the number of mapped reads in each bam file ###

module load samtools/1.6

for BAM in $( ls inputs/*.bam ); do
  samtools view -cF 4 ${BAM} > ${BAM}.readnum
done
