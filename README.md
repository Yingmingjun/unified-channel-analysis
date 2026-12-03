# Unified Channel Analysis

Supplementary material, released files, and processing code of the paper

> M. Ying, D. Shakya, N. A. Abbasi, J. Gomez-Ponce, X. Wang, X. Liu,
> H. Nikbakht, D. Abraham, T. S. Rappaport, and A. F. Molisch,
> "Cross-Processed Urban Measurements for Multi-Environment Channel
> Modeling," submitted for publication, 2026.

## Contents

| Path | Content |
|---|---|
| [`docs/supplement.pdf`](./docs/supplement.pdf) | Supplementary material of the paper |
| [`data/released_files/`](./data/released_files) | Point-data table of the 88 links under the common processing method, model parameters, measured spatial lobes and time clusters, and held-out folds with per-link scores. The `README.txt` of the folder defines every column. |
| [`matlab/`](./matlab) | Processing code for the four datasets |

The calibrated directional power delay profiles (PDPs), the antenna
patterns, and the transmit-power logs remain with the institutions that
measured them.

## Processing code

Each script reads the calibrated directional PDPs of one dataset, applies
the NYU method and the USC method described in the paper, and writes one
row per link with the omnidirectional path loss, the RMS delay spread, and
the azimuth spreads of arrival and departure.

| Dataset | Script | Inputs |
|---|---|---|
| NYU 142 GHz | `matlab/processing/nyu_142/NYU142GHz_Method_Comparison.m` | PDPs in `data/raw/nyu_142/`; `140GHz_Outdoor_BaseStation.csv` next to the script; `HPLANE Pattern Data 261D-27.DAT` and `EPLANE Pattern Data 261D-27.DAT` in `matlab/patterns/` |
| NYU 6.75 GHz | `matlab/processing/nyu_7/NYU7GHz_Method_Comparison.m` | PDPs in `data/raw/nyu_7/`; `7GHz_Outdoor (1).csv`, `7_phi0_pd.mat`, and `7_phi90_pd.mat` next to the script |
| USC 145.5 GHz | `matlab/processing/usc_145/USC142GHz_Method_Comparison_Full.m` | PDPs in `data/raw/usc_145/LoS/` and `data/raw/usc_145/NLoS/`; `aziCut.mat` and `elevCut.mat` next to the script |
| USC 6.75 GHz | `matlab/processing/usc_7/USC7GHz_NewData_Processing.m` | PDPs in `data/raw/usc_7/LOS Study/` and `data/raw/usc_7/OLOS Study/`; `USC_Midband_Pattern.mat` next to the script |

`matlab/config/paths.m` holds every input and output location. With the
inputs in place, run

```matlab
cd matlab
run_all
```

The results are written to `matlab/processing/<dataset>/Results/`. The code
needs MATLAB R2021a or later with the Statistics and Machine Learning
Toolbox and the Signal Processing Toolbox.

## License

[MIT](./LICENSE)
