function optimal_vs_hardavoid_betas(outputDir)
%Calculate participant's adherence to optimal strategy vs hard avoid
%strategy

% --- Load existing summary table --- %
coef_file = fullfile(outputDir, 'participants_coefficients_table_standardized.csv');
if ~isfile(coef_file)
    error('Coefficient summary file not found at: %s', coef_file);
end
T = readtable(coef_file);

% --- Load subject data --- %
files = dir(fullfile(outputDir, 'results_complete_*.csv'));

b0_vals = linspace(-10, 50, 100);

T.optimal_beta = NaN(height(T),1); 
T.avoid_beta = NaN(height(T),1); 


T.optimal_fval = NaN(height(T),1); 
T.avoid_fval = NaN(height(T),1); 


for i = 1:length(files)
    this_table = readtable(fullfile(files(i).folder, files(i).name));
    n_trials = height(this_table);

    % decision matrix
    decision_matrix = NaN(n_trials, 4);

    for trial = 1:n_trials
        this_trial = this_table(trial, :);

        decision_matrix(trial, 1) = this_trial.vDiff_optimal;
        decision_matrix(trial, 2) = this_trial.vDiff_hardavoid;
        decision_matrix(trial, 3) = this_trial.choice;
        decision_matrix(trial, 4) = i; %store index of subjectID rather than subjectID itself due to data type issues

    end

    decision_table = array2table(decision_matrix, 'VariableNames',{'optimal','hardavoid','choice', 'subjectID'});
    choice_y = decision_table.choice;
    opt_x = decision_table.optimal;
    avoid_x = decision_table.hardavoid;

    %% OPTIMIZATION %%

    for b0_idx = 1:length(b0_vals)
        b0 = b0_vals(b0_idx);
        [optimal_beta, optimal_fval] = runnested(opt_x, choice_y, b0);
        optimal_final_beta(b0_idx) = optimal_beta;
        optimal_final_fvals(b0_idx) = optimal_fval;

        [avoid_beta, avoid_fval] = runnested(avoid_x, choice_y, b0);
        avoid_final_beta(b0_idx) = avoid_beta;
        avoid_final_fvals(b0_idx) = avoid_fval;

    end


 % find betas with low est NLL 

[min_optimal_fvals, min_idx_optimal] = min(optimal_final_fvals, [], 2); % gets the minimum NLL from the fvals

[min_avoid_fvals, min_idx_avoid] = min(avoid_final_fvals, [], 2); % gets the minimum NLL from the fvals

%store beta
T.optimal_beta(i) = optimal_final_beta(min_idx_optimal);
T.avoid_beta(i) = avoid_final_beta (min_idx_avoid);

%store NLL - smallest has better fit to data
T.optimal_fval(i) = min_optimal_fvals; 
T.avoid_fval(i) = min_avoid_fvals;

end 

% should end with one beta value per person... save that out to participant
% coefficient table 

% Save updated table back to the same file
writetable(T, coef_file);
fprintf('Appended optimal & hard avoid betas & fvals (NLL) %%  to: %s\n', coef_file);
end 