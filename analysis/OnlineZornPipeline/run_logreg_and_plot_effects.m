function run_logreg_and_plot_effects(study_type, sequencePath, resultsDir, outputDir)
% run_logreg_and_plot_effects
% Runs choice logistic regression analysis on cleaned data and generates plots
%
% Inputs:
%   - sequencePath: full path to 'sequence.csv'
%   - resultsDir: directory containing cleaned result files
%   - outputDir: directory to write regression results and figures
%
% This function performs:
%   - Matching trial results to sequence definitions
%   - Calculating vForage/vWait/hardavoid policies
%   - Fitting logistic regression per subject
%   - Saving coefficients and plotting effects


% Load pre-generated policies and constants
load('/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/model_fitting/preyForage_planets_and_policies.mat');
rng('shuffle');

% Load and clean sequence
sequence = readtable(sequencePath, 'NumHeaderLines', 0);
sequence_complete = rmmissing(sequence);
numPlanets = height(sequence_complete);

% Preallocate containers
rsquared = [];
group_effect = [];
group_effect_HA = [];
results_all = [];
subjectID = [];

results_files = dir(fullfile(resultsDir, 'cleaned_study*.csv'));
numFiles = length(results_files);

for idx = 1:numFiles
    filePath = fullfile(results_files(idx).folder, results_files(idx).name);
    results = readtable(filePath);
   % results = standardizeMissing(results, -1);

    if string(study_type) == "MRI_Study"
        % Adjust planet numbers to account for MRI breaks:
        % - If >20 and <42, subtract 1
        % - If >42, subtract 2
        adjusted_planet = results.planet;

        adjusted_planet(adjusted_planet > 20 & adjusted_planet < 42) = ...
            adjusted_planet(adjusted_planet > 20 & adjusted_planet < 42) - 1;

        adjusted_planet(adjusted_planet > 42) = ...
            adjusted_planet(adjusted_planet > 42) - 2;

        results.planet = adjusted_planet;
    else
      % fprintf('Study is %s: No adjustment to planet numbers\n', study_type);

    end

    if ismember('rt', results.Properties.VariableNames)
        results.response_delay = results.rt;
    elseif ismember('response_delay', results.Properties.VariableNames)
        results.response_delay = results.response_delay;
    end

    if ismember('choice', results.Properties.VariableNames)
        results.move = categorical(results.choice, {'wait', 'play'}, 'Ordinal', false);
    elseif ismember('response', results.Properties.VariableNames)
        results.day = transpose(repmat (1:maxDays, 1, numPlanets));%add column denoting day on planet for MRI study
        results.move = categorical(results.response, {'wait', 'play'}, 'Ordinal', false);
    end

    % %remove missing rows (trials where participant timed out or died)
    idx_missing = find(isundefined(results.move));
    results(idx_missing,:) = [];
    results.choice = double(results.move) - 1;
    results.loss_chance = 100 - (results.gain_chance + results.alien_chance);

    results_complete = results;
    results_complete.gameNum = NaN(height(results_complete), 1);

    % Match games to sequence
    for row = 1:height(results_complete)
        planet_num = results_complete.planet(row);
        thisPlanet = sequence_complete(planet_num, :);
        this_practice_game = [results_complete.gain_chance(row), results_complete.gain_energy(row), results_complete.alien_chance(row)];
        this_seq_game_1 = table2array(thisPlanet(1,2:4));
        this_seq_game_2 = table2array(thisPlanet(1,5:7));

        if isequal(this_practice_game, this_seq_game_1)
            results_complete.gameNum(row) = 1;
        elseif isequal(this_practice_game, this_seq_game_2)
            results_complete.gameNum(row) = 2;
        else
            fprintf('Row %d: No game match for trial config\n', row);
        end
    end

    % Find combo numbers for planets
    planet_search = [];
    for plnt = 1:numPlanets
        columnNames = ["Planet", "game0_gain_chance", "game0_gain_energy", "game0_alien_chance", ...
                       "game1_gain_chance", "game1_gain_energy", "game1_alien_chance"];
        sequence_complete.Properties.VariableNames = columnNames;

        this_game1 = [sequence_complete.game0_gain_energy(plnt), ...
                      sequence_complete.game0_gain_chance(plnt)/100, ...
                      sequence_complete.game0_alien_chance(plnt)/100];
        this_game2 = [sequence_complete.game1_gain_energy(plnt), ...
                      sequence_complete.game1_gain_chance(plnt)/100, ...
                      sequence_complete.game1_alien_chance(plnt)/100];

        gameCheck1 = all(gameDef(:, [1,2,4]) == this_game1, 2);
        gameCheck2 = all(gameDef(:, [1,2,4]) == this_game2, 2);
        gameIndex_1 = find(gameCheck1);
        gameIndex_2 = find(gameCheck2);

        planet_seek = find(planetDefs(:,1)==gameIndex_1 & planetDefs(:,2)==gameIndex_2);
        if isempty(planet_seek)
            planet_seek = find(planetDefs(:,2)==gameIndex_1 & planetDefs(:,1)==gameIndex_2);
        end
        planet_search(plnt,:) = [plnt planet_seek];
    end

    planet_search_tbl = table(planet_search(:,1), planet_search(:,2), 'VariableNames', {'planet', 'comboNum'});
    results_complete = outerjoin(results_complete, planet_search_tbl, 'Keys',"planet");

    % Calculate vForage/vWait for each trial
    configData = struct('gameDef', gameDef, 'planetDefs', planetDefs, ...
        'p_starve_optimal_byGame_forage', p_starve_optimal_byGame_forage, ...
        'p_starve_optimal_byGame_wait', p_starve_optimal_byGame_wait, ...
        'p_starve_hardavoid_byGame_forage', p_starve_hardavoid_byGame_forage, ...
        'p_starve_hardavoid_byGame_wait', p_starve_hardavoid_byGame_wait);

    for i = 1:height(results_complete)
        thisFuel = results_complete.current_energy(i);
        gameNum = results_complete.gameNum(i);
        planetIdx = results_complete.comboNum(i);
        dayNum = results_complete.day(i);

        %skip if this planet was not played
        if isnan(gameNum)
            continue;
        end
        
        %calculate action values for both optimal and hard avoid strategies
        %on each trial 
        thisGameDef = configData.gameDef(configData.planetDefs(planetIdx, gameNum), :);
        results_complete.vForage_optimal(i) = 1 - configData.p_starve_optimal_byGame_forage(planetIdx, dayNum, thisFuel, gameNum);
        results_complete.vWait_optimal(i) = 1 - configData.p_starve_optimal_byGame_wait(planetIdx, dayNum, thisFuel, gameNum);
        
        results_complete.vForage_hardavoid(i) = 1 - configData.p_starve_hardavoid_byGame_forage(planetIdx, dayNum, thisFuel, gameNum);
        results_complete.vWait_hardavoid(i) = 1 - configData.p_starve_hardavoid_byGame_wait(planetIdx, dayNum, thisFuel, gameNum);

        results_complete.vDiff(i) = results_complete.vForage_optimal(i) - results_complete.vWait_optimal(i);
        results_complete.vDiff_optimal(i) = results_complete.vForage_optimal(i) - results_complete.vWait_optimal(i);
        results_complete.vDiff_hardavoid(i) = results_complete.vForage_hardavoid(i) - results_complete.vWait_hardavoid(i);
    end

    %remove incomplete planet rows 
    results_complete(isnan(results_complete.planet_results_complete), :) = [];

    % Write per-subject results to CSV
    identifier = regexp(results_files(idx).name, '(?<=study-[^.]+\.)[^.]+(?=\.result-all)', 'match', 'once');
    results_complete.subjectID = repmat(string(identifier), height(results_complete), 1);
    results_complete = movevars(results_complete, 'subjectID', 'Before', 1);

    filename = fullfile(outputDir, ['results_complete_' identifier '.csv']);
    writetable(results_complete, filename);

    % Remove outlier trials
    results_complete(results_complete.outlier_trials == 1, :) = [];
    results_all = [results_all; results_complete];

    % Logistic Regression - OPTIMAL vDiff
    alien_chance_results = (results_complete.alien_chance); 
    X = [results_complete.vDiff results_complete.alien_chance];
    Y = results_complete.choice;
    glm = fitglm(X, Y, 'Distribution','binomial');
    Coefficients = glm.Coefficients;
    std_x = std(X)';
    std_y = std(Y);
    coefficients = Coefficients.Estimate(2:end);
    std_factor = std_x ./ std_y;
    coefficients_std = coefficients .* std_factor;
    coefficients_std = [Coefficients.Estimate(1); coefficients_std]; %Standardized coefficients!

    vOptimal_difference = results_complete.vForage_optimal - results_complete.vWait_optimal;
    point_of_indifference = sum(results_complete.response_delay .* vOptimal_difference) / sum(results_complete.response_delay);
    group_effect = [group_effect; vOptimal_difference results_complete.response_delay];

    coefficients_std(4,1) = point_of_indifference;
    store_coefficients(:,:,idx) = coefficients_std;
    subjectID = [subjectID; string(identifier)];

   % Logistic Regression - HARD AVOID vDiff
    alien_chance_results_HA = (results_complete.alien_chance); 
    X_HA = [results_complete.vDiff_hardavoid results_complete.alien_chance];
    Y_HA = results_complete.choice;
    glm_HA = fitglm(X_HA, Y_HA, 'Distribution','binomial');
    Coefficients_HA = glm_HA.Coefficients;
    std_x_HA = std(X_HA)';
    std_y_HA = std(Y_HA);
    coefficients_HA = Coefficients_HA.Estimate(2:end);
    std_factor_HA = std_x_HA ./ std_y_HA;
    coefficients_std_HA = coefficients_HA .* std_factor_HA;
    coefficients_std_HA = [Coefficients_HA.Estimate(1); coefficients_std_HA]; %Standardized coefficients!

    vDiff_hardavoid_difference = results_complete.vDiff_hardavoid - results_complete.vDiff_hardavoid;
    point_of_indifference_HA = sum(results_complete.response_delay .* vDiff_hardavoid_difference) / sum(results_complete.response_delay);
    group_effect_HA = [group_effect_HA; vDiff_hardavoid_difference results_complete.response_delay];

    coefficients_std_HA(4,1) = point_of_indifference_HA;
    store_coefficients_HA(:,:,idx) = coefficients_std_HA;


   % Early planets logistic regression 
   results_early = results_complete(results_complete.planet_results_complete <= 20, :); 

    X = [results_early.vDiff results_early.alien_chance];
    Y = results_early.choice;
    glm = fitglm(X, Y, 'Distribution','binomial');
    Coefficients = glm.Coefficients;
    std_x = std(X)';
    std_y = std(Y);
    coefficients_early = Coefficients.Estimate(2:end);
    std_factor = std_x ./ std_y;
    coefficients_std_early = coefficients_early .* std_factor;
    coefficients_std_early = [Coefficients.Estimate(1); coefficients_std_early]; %Standardized coefficients!

    vOptimal_difference_early = results_early.vForage_optimal - results_early.vWait_optimal;
    point_of_indifference = sum(results_early.response_delay .* vOptimal_difference_early) / sum(results_early.response_delay);
    group_effect = [group_effect; vOptimal_difference_early results_early.response_delay];

    coefficients_std_early(4,1) = point_of_indifference;
    store_coefficients_early(:,:,idx) = coefficients_std_early;


   % Middle planets logistic regression 
   results_mid = results_complete(results_complete.planet_results_complete >= 20 & results_complete.planet_results_complete <= 40, :); 

    X = [results_mid.vDiff results_mid.alien_chance];
    Y = results_mid.choice;
    glm = fitglm(X, Y, 'Distribution','binomial');
    Coefficients = glm.Coefficients;
    std_x = std(X)';
    std_y = std(Y);
    coefficients_mid = Coefficients.Estimate(2:end);
    std_factor = std_x ./ std_y;
    coefficients_std_mid = coefficients_mid .* std_factor;
    coefficients_std_mid = [Coefficients.Estimate(1); coefficients_std_mid]; %Standardized coefficients!

    vOptimal_difference_mid = results_mid.vForage_optimal - results_mid.vWait_optimal;
    point_of_indifference = sum(results_mid.response_delay .* vOptimal_difference_mid) / sum(results_mid.response_delay);
    group_effect = [group_effect; vOptimal_difference_mid results_mid.response_delay];

    coefficients_std_mid(4,1) = point_of_indifference;
    store_coefficients_mid(:,:,idx) = coefficients_std_mid;

   % Late planets logistic regression 
   results_late = results_complete(results_complete.planet_results_complete >= 40, :); 

    X = [results_late.vDiff results_late.alien_chance];
    Y = results_late.choice;
    glm = fitglm(X, Y, 'Distribution','binomial');
    Coefficients = glm.Coefficients;
    std_x = std(X)';
    std_y = std(Y);
    coefficients_late = Coefficients.Estimate(2:end);
    std_factor = std_x ./ std_y;
    coefficients_std_late = coefficients_late .* std_factor;
    coefficients_std_late = [Coefficients.Estimate(1); coefficients_std_late]; %Standardized coefficients!

    vOptimal_difference_late = results_late.vForage_optimal - results_late.vWait_optimal;
    point_of_indifference = sum(results_late.response_delay .* vOptimal_difference_late) / sum(results_late.response_delay);
    group_effect = [group_effect; vOptimal_difference_late results_late.response_delay];

    coefficients_std_late(4,1) = point_of_indifference;
    store_coefficients_late(:,:,idx) = coefficients_std_late;

end

% Write group coefficients
bias_param = squeeze(store_coefficients(1,1,:));
vDiff_coef = squeeze(store_coefficients(2,1,:));
alien_chance_coef = squeeze(store_coefficients(3,1,:));
point_of_indifference = squeeze(store_coefficients(4,1,:));

bias_param_HA = squeeze(store_coefficients_HA(1,1,:));
vDiff_coef_HA = squeeze(store_coefficients_HA(2,1,:));
alien_chance_coef_HA = squeeze(store_coefficients_HA(3,1,:));
point_of_indifference_HA = squeeze(store_coefficients_HA(4,1,:));

%saving threat effect for early, mid, and late planets 
alien_chance_coef_early = squeeze(store_coefficients_early(3,1,:));
alien_chance_coef_mid = squeeze(store_coefficients_mid(3,1,:));
alien_chance_coef_late = squeeze(store_coefficients_late(3,1,:));

%saving vDiff effect for early, mid, and late planets 
vDiff_coef_early = squeeze(store_coefficients_early(2,1,:));
vDiff_coef_mid = squeeze(store_coefficients_mid(2,1,:));
vDiff_coef_late = squeeze(store_coefficients_late(2,1,:));


T = table(subjectID, vDiff_coef, alien_chance_coef, bias_param, point_of_indifference, vDiff_coef_HA, alien_chance_coef_HA, bias_param_HA, point_of_indifference_HA, alien_chance_coef_early, alien_chance_coef_mid, alien_chance_coef_late, vDiff_coef_early, vDiff_coef_mid, vDiff_coef_late);
writetable(T, fullfile(outputDir, 'participants_coefficients_table_standardized.csv'));

% Create boxplot of coefficients
figure;
data = [vDiff_coef, alien_chance_coef, bias_param];
boxplot(data, 'Labels', {'vDiff', 'Threat Probability', 'Bias'});
hold on;
for i = 1:size(data,2)
    scatter(ones(size(data(:,i)))*i + 0.1*randn(size(data(:,i))), data(:,i), 'k', 'filled', 'MarkerFaceAlpha', 0.5);
end
xlabel('Parameters');
ylabel('Coefficient Values');
title('Logistic Regression Coefficients');
saveas(gcf, fullfile(outputDir, 'logreg_coefficients_boxplot.png'));



% Optionally return data for plotting externally
fprintf('Logistic regression and plotting completed for %d subjects.\n', numFiles);

end
