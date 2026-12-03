Released files
==============

Cross-Processed Urban Measurements for Multi-Environment Channel Modeling

These files hold the point-data table of the 88 links under the common
processing method, the fitted model parameters, the measured spatial lobes
and time clusters, and the held-out folds with per-link scores.
The calibrated directional measurements remain with the institutions.
Companion processing code is available at
https://github.com/Yingmingjun/unified-channel-analysis

Conventions
-----------
link_id      institution|frequency in GHz|group|transmitter|receiver
             The group is the LOS or NLOS class. For the USC links at 6.75 GHz
             it is the measurement route, McClintock (Avenue) or Downey (Way),
             because each route numbers its receivers from RX1.
band_ghz     142/145.5 (NYU at 142 GHz, USC at 145.5 GHz) or 6.75
los_class    LOS or NLOS, the class used by the model
Path loss is in dB, delays are in ns, and angles are in degrees.

point_data/point_data_common_processing.csv
                           point-data table of the 88 links under the common
                           processing method, one row for each link
  tx_position              physical transmitter position
  distance_m               transmitter-receiver distance
  link_type                LOS, NLOS, or OLOS (foliage-obstructed), as in the source campaign
  pl_sum_db, ds_sum_ns     path loss and RMS delay spread under SUM synthesis
  pl_pdm_db, ds_pdm_ns     the same under the common pDM synthesis; model inputs
  asa_deg, asd_deg         azimuth spreads of arrival and departure with the
                           10-dB spatial lobe threshold and lobe expansion; model inputs
  Delay spreads use the 900-ns window that starts at the first retained arrival.

point_data/point_data_6p75GHz.csv
                           the 35 links at 6.75 GHz with the additional fields
                           of the point-data example of the paper
  ds_mean_directional_ns   power-weighted mean delay spread of the directional PDPs
  *_mean_lobe_deg          power-weighted mean spread over the spatial lobes
  *_full_grid_deg          spread over all retained measured angles
  An empty cell marks a spread that one measured elevation cannot give.

model/marginal_fits.csv    path loss model and spread distributions
  links                    NYU, USC, or Pooled
  ple, sigma_db            close-in path loss exponent (1-m reference) and
                           standard deviation of the residual
  ple_low95, ple_high95    95% bootstrap interval of the exponent
  mean_log10, sd_log10     mean and standard deviation of log10 of the spread
                           (DS in ns, ASA and ASD in degrees)
  median, p90              median and 90th percentile of the fitted distribution
  n_below_2ns              number of DS values below the 2-ns floor

model/joint_lsp_parameters.csv   joint model of PL, DS, ASA, and ASD
  ple, sigma_sf_db         path loss exponent and shadow fading standard deviation
  p_resolved               probability that DS is at or above 2 ns
  mu_lg_ds, sigma_lg_ds    parameters of log10(DS / 1 s) on [2 ns, 450 ns]
  mu_lg_asa, sigma_lg_asa  mean and standard deviation of log10(ASA / 1 degree)
  mu_lg_asd, sigma_lg_asd  the same for ASD
  The Pooled rows are the model of the paper; the NYU and USC rows are the
  single-campaign fits.

model/joint_lsp_correlations.csv   correlation matrix of the joint model
  pair                     PL is the path loss residual in dB, positive for more
                           loss. The TR 38.901 SF is its negative, so the SF rows
                           of main Table IV carry the opposite sign.
  correlation              entry of the matrix R used for generation
  low95, high95            95% bootstrap interval

profiles/profiles.csv      one measured profile for each link
  n_lobes, n_clusters      numbers of spatial lobes and time clusters
  largest_cluster_delay_ns          largest mean excess delay of a cluster
  largest_cluster_power_fraction    largest power fraction of a cluster
  cluster_power_entropy             entropy of the cluster power fractions
  mean_ds_within_cluster_ns         mean RMS delay spread within a cluster
  pas_peak_power_fraction           power fraction of the strongest receiver azimuth
  cluster_power_in_strongest_lobe   mean power fraction of a cluster in its strongest lobe
profiles/lobes.csv         direction and power fraction of each spatial lobe
profiles/clusters.csv      excess delays and power fraction of each time cluster
profiles/cluster_lobe_power.csv    power fraction of each cluster in each lobe
  A time cluster groups occupied 1-ns delay bins less than 25 ns apart within
  900 ns of the first arrival. A spatial lobe groups receiver azimuths within
  10 dB of the peak that are at most 15 degrees apart (30 degrees at 6.75 GHz).
  Power fractions refer to the retained power of the link.

validation/folds.csv       distance block (0, 1, or 2) of each link
validation/scores_empirical.csv    per-link scores of the empirical models
  training_links           NYU, USC, or Pooled
  score                    squared path loss error in dB^2 for PL; CRPS in
                           log10 units for DS, ASA, and ASD
  pl_error_db              measured minus predicted path loss (PL rows only)
validation/scores_joint_model.csv  per-link energy score of each model,
                           averaged over the three sampling sequences
  Every score is computed on a link that the model did not use for fitting.
