function P = paths()
% paths  Locations of the input files and of the output folders.
%
%   P = paths() returns a struct of absolute paths. Every path is derived
%   from the repository root, two levels above this file. Edit this file if
%   your input files have other names or locations.

this_dir  = fileparts(mfilename('fullpath'));
repo_root = fileparts(fileparts(this_dir));

P.repo_root = repo_root;

% -- Calibrated directional PDPs (not included) -------------------------------
P.raw_nyu_142 = fullfile(repo_root, 'data', 'raw', 'nyu_142');
P.raw_nyu_7   = fullfile(repo_root, 'data', 'raw', 'nyu_7');
P.raw_usc_145 = fullfile(repo_root, 'data', 'raw', 'usc_145');
P.raw_usc_7   = fullfile(repo_root, 'data', 'raw', 'usc_7');

P.raw_usc_145_LOS  = fullfile(P.raw_usc_145, 'LoS');
P.raw_usc_145_NLOS = fullfile(P.raw_usc_145, 'NLoS');

P.raw_usc_7_LOS    = fullfile(P.raw_usc_7, 'LOS Study');
P.raw_usc_7_NLOS   = fullfile(P.raw_usc_7, 'OLOS Study');

% -- Antenna patterns and TX-power logs (not included) ------------------------
P.nyu_142_tx_power_csv = fullfile(repo_root, 'matlab', 'processing', 'nyu_142', '140GHz_Outdoor_BaseStation.csv');
P.nyu_142_pattern_dir  = fullfile(repo_root, 'matlab', 'patterns');

P.nyu_7_tx_power_csv   = fullfile(repo_root, 'matlab', 'processing', 'nyu_7', '7GHz_Outdoor (1).csv');
P.nyu_7_phi0           = fullfile(repo_root, 'matlab', 'processing', 'nyu_7', '7_phi0_pd.mat');
P.nyu_7_phi90          = fullfile(repo_root, 'matlab', 'processing', 'nyu_7', '7_phi90_pd.mat');

P.usc_145_pattern_dir  = fullfile(repo_root, 'matlab', 'processing', 'usc_145');
P.usc_7_pattern_dir    = fullfile(repo_root, 'matlab', 'processing', 'usc_7');

% -- Output folders, written by the processing scripts ------------------------
P.results_nyu_142 = fullfile(repo_root, 'matlab', 'processing', 'nyu_142', 'Results');
P.results_nyu_7   = fullfile(repo_root, 'matlab', 'processing', 'nyu_7',   'Results');
P.results_usc_145 = fullfile(repo_root, 'matlab', 'processing', 'usc_145', 'Results');
P.results_usc_7   = fullfile(repo_root, 'matlab', 'processing', 'usc_7',   'Results');

P.figures_nyu_142 = fullfile(repo_root, 'matlab', 'processing', 'nyu_142', 'Figures');
P.figures_nyu_7   = fullfile(repo_root, 'matlab', 'processing', 'nyu_7',   'Figures');
P.figures_usc_145 = fullfile(repo_root, 'matlab', 'processing', 'usc_145', 'Figures');
P.figures_usc_7   = fullfile(repo_root, 'matlab', 'processing', 'usc_7',   'Figures');
end
