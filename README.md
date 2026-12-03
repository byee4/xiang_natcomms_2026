# Genome-scale eCLIP mapping of SARS-CoV-2 RNA interactions with NSP8, NSP12, and N reveals regulatory sites

Code by Brian A. Yee for:

Xiang J.S., Zhao K.X., Tadri L., Tamaru K., Yee B.A., Rothamel K.L., Schmok J.C., Mueller J.R.,
Park S.S., Madrigal A.A., McVicar R.N., Kwong E.M., Croker B.A., Clark A.E., Carlin A.F.,
Acevedo C., McCole D.F., O'Leary S.E., Hai R., Leibel S.L., Yeo G.W.
*Genome-scale eCLIP mapping of SARS-CoV-2 RNA interactions with NSP8, NSP12, and N reveals
regulatory sites.* Nature Communications (2026). doi:10.1038/s41467-026-78788-z

## Data

- GEO SuperSeries **GSE173508** (cited by the paper); the eCLIP data are in subseries
  **GSE173498**, RNA-seq in GSE173507, Ribo-seq in GSE198899. BioProject PRJNA725849.
- The Vero E6 48 hpi eCLIP processed files in GSE173498 (`eCLIP8_1.Vero_*`,
  `eCLIP8b_Vero_*.vs.*.bed`) are the outputs of `01_eclip_vero_48hpi/`.
- The 6 hpi eCLIP (eCLIP11, `NCP`/`NSP8`/`NSP12`, processed by `02_eclip_vero_6hpi/`) is **not**
  in GSE173508 as of this writing; see Notes.

## Contents

| File | Description | Feeds |
|---|---|---|
| `01_eclip_vero_48hpi/eCLIP8b.yaml` | eCLIP CWL manifest (pipeline 0.6.0), Vero E6 48 hpi, NSP8/NSP12/N + IgG control, mapped to a combined ChlSab2 + SARS-CoV-2 (MN908947.3) index | GSE173498 processed files `eCLIP8_1.Vero_*` (bigWigs, `peakClusters.normed.compressed.bed`); BAMs behind the 48 hpi read-density panels Fig. 1b, 1e, 1f, 2b, 2d, 3a, 3b, 5b, 7b |
| `01_eclip_vero_48hpi/IDR/eCLIP8_{N,nsp8,nsp12}.yaml` | IDR pipeline manifests (0.0.6) over the eCLIP8b replicate peak clusters | GSE173498 `eCLIP8b_Vero_{N,NSP8,NSP12}-1.vs.*-2.bed` |
| `02_eclip_vero_6hpi/eCLIP11_0.yaml` | eCLIP CWL manifest (pipeline 0.7.0), Vero E6 6 hpi, N (`NCP`)/NSP8/NSP12, same ChlSab2 + SARS-CoV-2 index | BAMs behind the 6 hpi read-density panels (Fig. 1b–f, 2b, 2d, 3b, 5b, 7b) |
| `03_geo_submission/SUPPLEMENT_GEO.ipynb` | Builds the GEO submission: resolves each sample to its pipeline outputs and raw FASTQs from the run manifests, writes the metadata table and the symlink tree that was uploaded | GSE173508 / GSE173498 file manifest |

## Tools and versions (as the code loads them)

- eCLIP CWL pipeline `0.6.0` (48 hpi run) and `0.7.0` (6 hpi run; the comment line inside
  `eCLIP11_0.yaml` still reads "eCLIP 0.6.0", copied from the earlier manifest);
  IDR pipeline `0.0.6`.
- STAR index `star_2_5_2b_Chlorocebus_sabaeus_Sars_cov_2` (STAR 2.5.2b), repeat-element index
  RepBase 18.05, CLIPper `8566530` (ChlSab2_Sars species).
- The Methods of the paper cite **STAR 2.7.11a** and **SAMtools v1.9**. The BAMs of both runs
  were aligned with STAR 2.5.2b (BAM `@PG VN:STAR_2.5.2b` and the STAR logs).

## Co-author analyses (not included)

Only B. Yee's code is in this repository. The downstream analyses that produce the published
panels were done by Joy S. Xiang; her code is not published here. For internal reference the
git-ignored folder `joy_xiang/` holds symlinks to it:

| Analysis | Co-author | Code |
|---|---|---|
| bedGraph generation and genome-wide read-density plots, 6 hpi vs 48 hpi comparison, 20-nt window enrichment and region breakdown (Fig. 1b–f, 2b, 2d, 3a, 3b, 5b, 7b; Supplementary Figs. 1c, 2–4) | Joy S. Xiang | `joy_xiang/eclip11/*.ipynb`, `joy_xiang/Vero_eCLIPs/*.ipynb` |
| Peak-level analyses of the Vero eCLIPs (counts, regions, delta-delta); no published panel traced | Joy S. Xiang | `joy_xiang/eclip8b/bed_analysis.ipynb`, `joy_xiang/eclip8b/deltadelta_analysis.ipynb`, `joy_xiang/eclip11/06_bed_count.ipynb`, `joy_xiang/eclip11/07_bed_region.ipynb` |
| Multiple sequence alignment (MAFFT v7.453), phylogeny (Jalview 2.11.4.1), Shannon entropy (Fig. 3c, 3d, 5c, 7c) | Joy S. Xiang | Not found |
| RNAfold secondary-structure panels (Fig. 2a, 2c, 3e, 5a, 7a; Supplementary Fig. 2) | Joy S. Xiang | Not found |
| AlphaFold3 model of N with 5'UTR-SL5 and contact analysis (Fig. 6e–g, Supplementary Fig. 12a, Supplementary Table 3) | Joy S. Xiang / Karen X. Zhao | Not found |
| Luciferase, RT-qPCR, RIP-qPCR, LNA, western, immunofluorescence quantification (Figs. 3g, 4, 5d, 6b–d, 6g, 7e, 7f and supplements) | Experimental co-authors (GraphPad Prism 10, ImageJ/FIJI) | Out of scope |

## Notes

- Paths in these files point to TSCC storage (`/home/bay001/...`, `/tscc/projects/...`) as they
  were at run time and are kept for provenance.
- The raw FASTQ directory for the 6 hpi run lived in a co-author's folder; in
  `02_eclip_vero_6hpi/eCLIP11_0.yaml` it is replaced by `<raw_fastq_dir>`. Nothing else was
  changed.
- Notebook outputs were cleared and `execution_count` reset; code is otherwise unmodified.
- The raw FASTQ file names of two IP libraries are swapped: the file named
  `Vero_NSP12-1-IP_*.fastq.gz` holds the NSP8 rep2 IP, and `Vero_NSP8-2-IP_*.fastq.gz` holds the
  NSP12 rep1 IP. `eCLIP8b.yaml` assigns them to the correct samples, so the outputs and the GEO
  GSE173498 sample labels are correct (the GEO metadata pairs each sample with the same FASTQ as
  the manifest). Likewise the `Vero_MsIgG_LMW-1` FASTQs are the rabbit IgG library
  `Vero_RbIgG_LMW-1`, as named in the manifest: the IP FASTQ shares 9.6% of its distinct reads
  (first 40 nt, UMI included) with the February 2021 sequencing of `Vero_RbIgG_LMW-1-IP`, against
  1.0–1.7% for other libraries. No mouse IgG library was sequenced in either run.
- The earlier February 2021 sequencing of the same libraries (`permanent_data/20210219_eclip8/`,
  manifests `eCLIP8_0/1/2`, not included) paired each sample with its own-named FASTQ, so its
  NSP8-2 and NSP12-1 IP outputs are swapped. Viral-genome coverage confirms it: February
  "NSP8-2" correlates with April NSP12-1 (Spearman 0.98, 50-nt bins, + strand) and February
  "NSP12-1" with April NSP8-2 (0.98). The published analyses read the April outputs.
- GEO GSE173498 describes the Vero E6 infection as MOI 0.02 for 48 h; the Methods of this paper
  state MOI 0.01 for 48 h (and MOI 1 for 6 h).
- The 6 hpi eCLIP libraries (`02_eclip_vero_6hpi/`) are not present in GSE173508, which was last
  updated in 2022; the 48 hpi libraries and processed files are.
- An earlier February 2021 Vero eCLIP round (`permanent_data/20210219_eclip8/`) was superseded by
  the April 2021 run kept here and is not included. An ad hoc re-run of the 6 hpi libraries
  (relaxed STAR settings, CLIPper peaks), browser bigBed tracks and library QC summaries were also
  left out: none of them feeds a published panel, number or GEO file.
