function run_all(mode)
% run_all  Run the four processing scripts.
%
%   run_all            -- Process every dataset whose result file is missing.
%   run_all('rebuild') -- Process every dataset again.
%
% Each script reads the calibrated directional PDPs of one dataset and
% writes one row per link with PL, DS, ASA, and ASD under the NYU method
% and the USC method:
%   NYU 142 GHz    -> matlab/processing/nyu_142/Results/
%   NYU 6.75 GHz   -> matlab/processing/nyu_7/Results/
%   USC 145.5 GHz  -> matlab/processing/usc_145/Results/
%   USC 6.75 GHz   -> matlab/processing/usc_7/Results/
%
% A failure of one script does not stop the others. A summary of the four
% outcomes is printed at the end.

if nargin < 1
    mode = 'default';
end
mode = lower(string(mode));

this_dir = fileparts(mfilename('fullpath'));
addpath(fullfile(this_dir, 'config'));
addpath(fullfile(this_dir, 'processing', 'nyu_142'));
addpath(fullfile(this_dir, 'processing', 'nyu_7'));
addpath(fullfile(this_dir, 'processing', 'usc_145'));
addpath(fullfile(this_dir, 'processing', 'usc_7'));

P = paths();

steps = {
    % label,          script,                              result file,                                               results folder
    'NYU 142 GHz',    'NYU142GHz_Method_Comparison',       fullfile(P.results_nyu_142, 'all_comparison_results.mat'), P.results_nyu_142;
    'NYU 6.75 GHz',   'NYU7GHz_Method_Comparison',         fullfile(P.results_nyu_7,   'all_comparison_results.mat'), P.results_nyu_7;
    'USC 145.5 GHz',  'USC142GHz_Method_Comparison_Full',  fullfile(P.results_usc_145, 'USC145GHz_Full_Results.mat'), P.results_usc_145;
    'USC 6.75 GHz',   'USC7GHz_NewData_Processing',        fullfile(P.results_usc_7,   'USC7GHz_Full_Results.mat'),   P.results_usc_7;
};

status = strings(size(steps, 1), 1);
for i = 1:size(steps, 1)
    label  = steps{i, 1};
    script = steps{i, 2};
    marker = steps{i, 3};
    outdir = steps{i, 4};

    if ~exist(outdir, 'dir'), mkdir(outdir); end

    if mode ~= "rebuild" && exist(marker, 'file')
        fprintf('[%d] %s : skipped, found %s\n', i, label, marker);
        status(i) = "skipped";
        continue;
    end

    fprintf('\n----- [%d] %s : running %s.m -----\n', i, label, script);
    t0 = tic;
    try
        % Each processing script starts with "clear", so it runs in the
        % base workspace.
        evalin('base', sprintf('clear; %s;', script));
        status(i) = "ok";
        fprintf('[%d] %s : done (%.1f min)\n', i, label, toc(t0)/60);
    catch ME
        status(i) = "failed";
        fprintf(2, '[%d] %s : failed -- %s\n', i, label, ME.message);
    end
end

fprintf('\nSummary\n');
for i = 1:size(steps, 1)
    fprintf('  %-14s : %s\n', steps{i, 1}, status(i));
end
fprintf('Results are in %s\n', fullfile(P.repo_root, 'matlab', 'processing', '*', 'Results'));
end
