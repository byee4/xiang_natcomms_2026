#!/bin/bash

### sorts and dedups unique+multimapped reads ###

module load samtools/1.6 umitools/1.0.0

for BAM in $( ls inputs/*.bam ); do
  samtools sort -n -o ${BAM%.*}So.bam ${BAM};
  samtools sort -o ${BAM%.*}SoSo.bam ${BAM%.*}So.bam;
  samtools index ${BAM%.*}SoSo.bam;
  umi_tools dedup \
  --random-seed 1 \
  -I ${BAM%.*}SoSo.bam \
  --method unique \
  -S ${BAM%.*}SoSo.rmDup.bam;
  samtools sort -o ${BAM%.*}SoSo.rmDupSo.bam ${BAM%.*}SoSo.rmDup.bam;
  samtools index ${BAM%.*}SoSo.rmDupSo.bam;
done
