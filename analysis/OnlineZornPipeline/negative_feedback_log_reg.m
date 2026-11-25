function negative_feedback_log_reg(outputDir)
% Load in subject csv's, calculate the effect on previous negative (and
% surprising) feedback on future choice, does ELA result in more sensitive
% learning?

% Load existing summary table
coef_file = fullfile(outputDir, 'participants_coefficients_table_standardized.csv');
if ~isfile(coef_file)
    error('Coefficient summary file not found at: %s', coef_file);
end
T = readtable(coef_file);

% --- Load and combine all subject data ---%
files = dir(fullfile(outputDir, 'results_complete_*.csv'));

for i = 1:length(files)
    R = readtable(fullfile(files(i).folder, files(i).name));

    % Add 7 new columns based on previous planets' alien_chance
    numTrials = height(R);
    prevAlien = nan(numTrials, 7);  % preallocate
    R.alien_chance = (R.alien_chance/100);

    %narrowing down to trials where they were robbed 
    Q = R(R.current_energy == -R.energy_change, :); %find all trials where energy was depleted to 0 
    S = Q(Q.alien_chance ~= 0, :); %only trials when zorn aliens were involved
    P = S(S.choice == 1,:); %they chose to play 



    % Create logical index for rows that meet all three criteria
    idx = (R.current_energy == -R.energy_change) & ...
        (R.alien_chance ~= 0) & ...
        (R.choice == 1);
    
    %what if they actually lost 2 fuel points because they lost and not
    %because they were robbed? here we check how many times that happens
    %(has not occurred yet) 
    count_energy_change_2 = sum(idx & (R.energy_change == 2) & (R.loss_chance ~= 0));
    subject_id = R.subjectID(1);  % or use unique(R.subjectID)
    fprintf('Subject %s: %d Threat & loss outcomes in conflict \n', string(subject_id), count_energy_change_2);

    % Create new column: 1 if row meets criteria, 0 otherwise
    R.robbed = logical(idx);  % or logical(idx) if you want true/false

    % Loop through all trials
    for t = 1:numTrials
        currentPlanet = R.planet_results_complete(t);
        currentIdx = t;

        % Find all previous trials from previous planets
        allPlanets = R.planet_results_complete;
        planetList = unique(allPlanets, 'stable');  % preserve order of appearance
        currPlanetIdx = find(planetList == currentPlanet);

        for back = 1:7
            % if currPlanetIdx - back < 1
            if currPlanetIdx - back < 1
                continue;
            end

            % Find last trial of that previous planet
            prevPlanet = planetList(currPlanetIdx - back);
            idxPrevPlanetTrials = find(allPlanets == prevPlanet);

            if ~isempty(idxPrevPlanetTrials)
                lastTrialIdx = idxPrevPlanetTrials(end);

                % Outcome:robbed = 1, not = 0
                outcome = R.robbed(lastTrialIdx);
                p_alien = R.alien_chance(lastTrialIdx);

                % negative prediction error
                prevAlien(t, back) = outcome - p_alien;
            end
        end
    end
    

    % Now build the X matrix with the new derived columns
    X = [prevAlien];
    Y = R.choice;

    glm = fitglm(X, Y, 'Distribution', 'binomial');
    Coefficients = glm.Coefficients;

    % Standardize
    std_x = std(X, 'omitnan')';  % handle NaNs
    std_y = std(Y);
    coefficients = Coefficients.Estimate(2:end);
    std_factor = std_x ./ std_y;
    coefficients_std = coefficients .* std_factor;
    coefficients_std = [Coefficients.Estimate(1); coefficients_std];
    coeffNames = arrayfun(@(k) sprintf('NPE_lag_%d', k), 1:7, 'UniformOutput', false);
    coeffTable = array2table(coefficients_std(1:7)', 'VariableNames', coeffNames);
    coeffTable.subjectID = string(R.subjectID(1));  % assuming subjectID is a string or char

    % Store each subject's table in a cell array
    if i == 1
        allCoeffTables = coeffTable;
    else
        allCoeffTables = [allCoeffTables; coeffTable];
    end

    %filter results to include only the first trial of each planet 
    first_days = find(R.day == 1); 
    X_first = X(first_days,:); 
    Y_first = Y(first_days); 
    R_first = R(R.day ==1, :);
    glm = fitglm(X_first, Y_first, 'Distribution', 'binomial');
    Coefficients_first = glm.Coefficients;

    % Standardize
    std_x_first = std(X_first, 'omitnan')';  % handle NaNs
    std_y_first = std(Y_first);
    coefficients_first = Coefficients_first.Estimate(2:end);
    std_factor_first = std_x_first ./ std_y_first;
    coefficients_std_first = coefficients_first .* std_factor_first;
    coefficients_std_first = [Coefficients_first.Estimate(1); coefficients_std_first];
    coeffNames_first = arrayfun(@(k) sprintf('NPE_firstday_lag_%d', k), 1:7, 'UniformOutput', false);
    coeffTable_first = array2table(coefficients_std_first(1:7)', 'VariableNames', coeffNames_first);
    coeffTable_first.subjectID = string(R.subjectID(1));  % assuming subjectID is a string or char

    % Store each subject's table in a cell array
    if i == 1
        allCoeffTables_first = coeffTable_first;
    else
        allCoeffTables_first = [allCoeffTables_first; coeffTable_first];
    end

    %Early planet effects only 
    R.prevAlien = prevAlien;
    R_early = R(R.planet_results_complete <= 20, :); 

    X_early = [R_early.prevAlien];
    Y_early = R_early.choice;

    glm = fitglm(X_early, Y_early, 'Distribution', 'binomial');
    Coefficients = glm.Coefficients;

    % Standardize
    std_x_early = std(X_early, 'omitnan')';  % handle NaNs
    std_y_early = std(Y_early);
    coefficients_early = Coefficients.Estimate(2:end);
    std_factor_early = std_x_early ./ std_y_early;
    coefficients_std_early = coefficients_early .* std_factor_early;
    coefficients_std_early = [Coefficients.Estimate(1); coefficients_std_early];
    coeffNames_early = arrayfun(@(k) sprintf('NPE_20early_planets_lag_%d', k), 1:7, 'UniformOutput', false);
    coeffTable_early = array2table(coefficients_std_early(1:7)', 'VariableNames', coeffNames_early);
    coeffTable_early.subjectID = string(R_early.subjectID(1));  % assuming subjectID is a string or char


    % Store each subject's table in a cell array
    if i == 1
        allCoeffTables_early = coeffTable_early;
    else
        allCoeffTables_early = [allCoeffTables_early; coeffTable_early];
    end

end

combinedCoeffTable = outerjoin(allCoeffTables, allCoeffTables_first, ...
    'Keys', 'subjectID', ...
    'MergeKeys', true, ...
    'Type', 'left');

combinedCoeffTable2 = outerjoin(combinedCoeffTable, allCoeffTables_early, ...
    'Keys', 'subjectID', ...
    'MergeKeys', true, ...
    'Type', 'right');

combinedTable = outerjoin(T, combinedCoeffTable2, ...
    'Keys', 'subjectID', ...
    'MergeKeys', true, ...
    'Type', 'left');

% Save updated table back to the same file
writetable(combinedTable, coef_file);
fprintf('Appended planets survived %%  to: %s\n', coef_file);
end
