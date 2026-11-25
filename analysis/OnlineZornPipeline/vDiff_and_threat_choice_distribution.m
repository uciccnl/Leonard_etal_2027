function vDiff_and_threat_choice_distribution(outputDir)
% Adds %choice==1 per vDiff tercile to participants_coefficients_table_standardized.csv


    % Load existing summary table
    coef_file = fullfile(outputDir, 'participants_coefficients_table_standardized.csv');
    if ~isfile(coef_file)
        error('Coefficient summary file not found at: %s', coef_file);
    end
    T = readtable(coef_file);

    % Get list of all subject CSVs
    files = dir(fullfile(outputDir, 'results_complete_*.csv'));
    all_data = table();

    % Load and combine all results
    for i = 1:length(files)
        R = readtable(fullfile(files(i).folder, files(i).name));
        all_data = [all_data; R];
    end

    % Compute vDiff hresholds for terciles (across all subjects) - not
    % using absolute value here because sign will also influence if the
    % person waits or plays 
    vDiff_vals = all_data.vDiff;
    vDiff_mean = mean(all_data.vDiff);
    vDiff_sem = std(all_data.vDiff) / sqrt(length(all_data.vDiff));
    vDiff_tertiles = quantile(vDiff_vals, [1/3, 2/3]);

    alien_vals = all_data.alien_chance;
    alien_tertiles = quantile(alien_vals, [1/3, 2/3]);

    % Initialize arrays for choice percentages
    n = height(T);
    pct_low_vDiff  = nan(n, 1);
    pct_med_vDiff  = nan(n, 1);
    pct_high_vDiff = nan(n, 1);
       
    pct_low_alien  = nan(n, 1);
    pct_med_alien  = nan(n, 1);
    pct_high_alien = nan(n, 1);

    % Loop through each subject and compute choice rates
    for i = 1:n
        subj_id = T.subjectID(i);
        subj_id = string(subj_id);

        matches = string(all_data.subjectID) == subj_id;

        subj_data = all_data(matches, :);

        if isempty(subj_data)
            continue;  % Skip if no matching data
        end

        % Define terciles
        low_mask_vDiff  = subj_data.vDiff <= vDiff_tertiles(1);
        med_mask_vDiff  = subj_data.vDiff > vDiff_tertiles(1) & subj_data.vDiff <= vDiff_tertiles(2);
        high_mask_vDiff = subj_data.vDiff > vDiff_tertiles(2);

        low_mask_alien  = subj_data.alien_chance <= alien_tertiles(1);
        med_mask_alien  = subj_data.alien_chance > alien_tertiles(1) & subj_data.alien_chance <= alien_tertiles(2);
        high_mask_alien = subj_data.alien_chance > alien_tertiles(2);

        % Compute %choice==1
        pct_low_vDiff(i)  = mean(subj_data.choice(low_mask_vDiff) == 1, 'omitnan') * 100;
        pct_med_vDiff(i)  = mean(subj_data.choice(med_mask_vDiff) == 1, 'omitnan') * 100;
        pct_high_vDiff(i) = mean(subj_data.choice(high_mask_vDiff) == 1, 'omitnan') * 100;

        pct_low_alien(i)  = mean(subj_data.choice(low_mask_alien) == 1, 'omitnan') * 100;
        pct_med_alien(i)  = mean(subj_data.choice(med_mask_alien) == 1, 'omitnan') * 100;
        pct_high_alien(i) = mean(subj_data.choice(high_mask_alien) == 1, 'omitnan') * 100;
    end

    % Add new columns to the table
    T.choicePct_vDiff_low  = pct_low_vDiff;
    T.choicePct_vDiff_med  = pct_med_vDiff;
    T.choicePct_vDiff_high = pct_high_vDiff;

    T.choicePct_threat_low  = pct_low_alien;
    T.choicePct_threat_med  = pct_med_alien;
    T.choicePct_threat_high = pct_high_alien;

    % Save updated table back to the same file
    writetable(T, coef_file);

    fprintf('Appended choice %% in vDiff terciles to: %s\n', coef_file);
    fprintf('Appended choice %% by threat terciles to: %s\n', coef_file);

end
