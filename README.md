# xiang_natcomms_2026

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
| `01_eclip_vero_48hpi/eCLIP8b.yaml` | eCLIP CWL manifest (pipeline 0.6.0), Vero E6 48 hpi, NSP8/NSP12/N + IgG control, mapped to a combined ChlSab2 + SARS-CoV-2 (MN908947.3) index | GSE173498 processed files `eCLIP8_1.Vero_*` (bigWigs, `peakClusters.normed.compressed.bed`); read-density panels Fig. 1b, 1e, 1f, 2b, 2d, 3a, 3b, 5b, 7b (48 hpi traces) |
| `01_eclip_vero_48hpi/IDR/eCLIP8_{N,nsp8,nsp12}.yaml` | IDR pipeline manifests (0.0.6) over the eCLIP8b replicate peak clusters | GSE173498 `eCLIP8b_Vero_{N,NSP8,NSP12}-1.vs.*-2.bed` |
| `01_eclip_vero_48hpi/IDR/compare_two_bedfiles.ipynb` | Replicate peak-overlap check | QC for the IDR step |
| `01_eclip_vero_48hpi/filter_and_convert_bigbeds.ipynb` | Filters normalized peaks and converts to bigBed for browsing | Genome-browser tracks of the 48 hpi peaks |
| `01_eclip_vero_48hpi/run_qc.sh` | `eclipqc` summary over the run's results | Library QC (usable reads, mapping rates) |
| `02_eclip_vero_6hpi/eCLIP11_0.yaml` | eCLIP CWL manifest (pipeline 0.7.0), Vero E6 6 hpi, N (`NCP`)/NSP8/NSP12, same ChlSab2 + SARS-CoV-2 index | BAMs and bedGraphs behind the 6 hpi read-density panels (Fig. 1b–f, 2b, 2d, 3b, 5b, 7b) |
| `02_eclip_vero_6hpi/cutadapt_cmds.ipynb`, `run_star.sh`, `02_dedup_nonunique.sh`, `run_readnums.sh` | Re-run of trimming, STAR alignment (default / relaxed / super-relaxed settings), UMI dedup and read counting for the 6 hpi libraries | Alignments used for the 6 hpi densities |
| `02_eclip_vero_6hpi/generate_clipper_cmds.ipynb`, `clipper-ChlSab2_Sars.sh`, `generate_clipper_inputnorm_cmds.ipynb`, `normalization.sh` | CLIPper peak calling on the ChlSab2+SARS index and IP-vs-SMInput normalization | 6 hpi peak calls |
| `02_eclip_vero_6hpi/generate_IDR_manifest.ipynb`, `aggregate_STAR_summary.ipynb` | IDR manifest generation and mapping-statistics table for the 6 hpi run | QC / reproducibility |
| `03_geo_submission/SUPPLEMENT_GEO.ipynb` | Builds the GEO submission: resolves each sample to its pipeline outputs and raw FASTQs from the run manifests, writes the metadata table and the symlink tree that was uploaded | GSE173508 / GSE173498 file manifest |

## Tools and versions (as the code loads them)

- eCLIP CWL pipeline `0.6.0` (48 hpi run) and `0.7.0` (6 hpi run), with normalization helpers
  from `eclip/0.7.1`; IDR pipeline `0.0.6` (IDR 2.0.2).
- STAR index `star_2_5_2b_Chlorocebus_sabaeus_Sars_cov_2` (STAR 2.5.2b), repeat-element index
  RepBase 18.05; `samtools/1.6`, `umi_tools/1.0.0`, CLIPper (`8566530`, ChlSab2_Sars species).
- The Methods of the paper cite **STAR 2.7.11a** and **SAMtools v1.9**; the code in this repo
  loads the versions listed above. Downstream bedGraph/window analysis (co-author code, see
  below) may have used the versions named in the Methods.

## Co-author analyses (not included)

Only B. Yee's code is in this repository. The downstream analyses that produce the published
panels were done by Joy S. Xiang; her code is not published here. For internal reference the
git-ignored folder `joy_xiang/` holds symlinks to it:

| Analysis | Co-author | Code |
|---|---|---|
| bedGraph generation and genome-wide read-density plots, 6 hpi vs 48 hpi comparison, 20-nt window enrichment and region breakdown (Fig. 1b–f, 2b, 2d, 3a, 3b, 5b, 7b; Supplementary Figs. 1c, 2–4) | Joy S. Xiang | `joy_xiang/eclip11/*.ipynb`, `joy_xiang/Vero_eCLIPs/*.ipynb` |
| Peak-level analyses of the Vero eCLIPs (counts, regions, delta-delta) | Joy S. Xiang | `joy_xiang/eclip8b/bed_analysis.ipynb`, `joy_xiang/eclip8b/deltadelta_analysis.ipynb` |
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
- In `eCLIP8b.yaml` two IP samples are crossed with respect to their FASTQ file names
  (`Vero_NSP8-2-IP` reads `Vero_NSP12-1-IP_*.fastq.gz` and `Vero_NSP12-1-IP` reads
  `Vero_NSP8-2-IP_*.fastq.gz`), and `Vero_RbIgG_LMW-1` reads the `Vero_MsIgG_LMW-1` FASTQs.
  The manifest is kept exactly as it was run, since its outputs are the files deposited in GEO.
- GEO GSE173498 describes the Vero E6 infection as MOI 0.02 for 48 h; the Methods of this paper
  state MOI 0.01 for 48 h (and MOI 1 for 6 h).
- The 6 hpi eCLIP libraries (`02_eclip_vero_6hpi/`) are not present in GSE173508, which was last
  updated in 2022; the 48 hpi libraries and processed files are.
- An earlier February 2021 Vero eCLIP round (`permanent_data/20210219_eclip8/`) was superseded by
  the April 2021 run kept here and is not included.
