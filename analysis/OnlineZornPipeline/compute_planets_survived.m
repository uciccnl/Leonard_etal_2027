function compute_planets_survived(outputDir)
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


filename = 'concatenated_all_data.csv'; 
fname = fullfile(outputDir, filename);
writetable(all_data, fname);
% Compute % planet survived

% Initialize arrays for choice percentages
n = height(T);
planets_survived  = nan(n, 1);

% Initialize survival tracker
unique_planets = 1:60;
% Loop through each subject and compute choice rates
for i = 1:n
    subj_id = T.subjectID(i);
    subj_id = string(subj_id);
    matches = string(all_data.subjectID) == subj_id;
    subj_data = all_data(matches, :);
    % subj_data = all_data(strcmp(all_data.subjectID, subj_id), :);
    survived = false(size(unique_planets));  % Logical array for 60 planets

    if isempty(subj_data)
        continue;  % Skip if no matching data
    end
    for planet_idx = 1:length(unique_planets)
        planet_rows = find(subj_data.planet_results_complete == planet_idx);
        
        if numel(planet_rows) >= 5
            fifth_index = planet_rows(5);
    
            % make sure they didn't die on the 5th day
            energy_sum = subj_data.current_energy(fifth_index) + subj_data.energy_change(fifth_index);
            if energy_sum > 0
                survived(planet_idx) = true;
            end
        end
    end 
    % Calculate percentage survived
    planets_survived(i) = (sum(survived) / numel(unique_planets)) * 100;
end
% Add new columns to the table
T.survived_planets_pct  = planets_survived;

% Save updated table back to the same file
writetable(T, coef_file);
fprintf('Appended planets survived %%  to: %s\n', coef_file);

end