function rt_analysis(outputDir)


% Load existing summary table
coef_file = fullfile(outputDir, 'participants_coefficients_table_standardized.csv');
if ~isfile(coef_file)
    error('Coefficient summary file not found at: %s', coef_file);
end
T = readtable(coef_file);

% --- Load and combine all subject data ---%
files = dir(fullfile(outputDir, 'results_complete_*.csv'));


% Initialize arrays for group-level data
group_vDiff = [];
group_RTs = [];

for i = 1:length(files)
    R = readtable(fullfile(files(i).folder, files(i).name));
    

    group_vDiff = [group_vDiff; R.vDiff];
    group_RTs = [group_RTs; R.rt];
    
    %how much does vDiff affect response times? (saved to coefficients
    %table)



    %calculate rt coefficient for signed vDiff model   
    mdl_signed = fitlm(R, 'rt ~ vDiff + swap');
    coefTable_signed = mdl_signed.Coefficients;

    beta_vDiff   = coefTable_signed.Estimate('vDiff');    % regression coefficient for vDiff

    %calculate rt coefficient for unsigned vDiff model
    R.abs_vDiff = abs(R.vDiff);
    mdl_abs = fitlm(R, 'rt ~ abs_vDiff + swap');

    coefTable_abs = mdl_abs.Coefficients;

    beta_abs_vDiff   = coefTable_abs.Estimate('abs_vDiff');    % regression coefficient for vDiff


    coeffTable = table( ...
        R.subjectID(1), ...
        beta_vDiff, ...
        beta_abs_vDiff, ...
        'VariableNames', {'subjectID', 'RT_vDiff', 'RT_abs_vDiff'} ...
        );

    % Store each subject's table in a cell array
    if i == 1
        allCoeffTables = coeffTable;
    else
        allCoeffTables = [allCoeffTables; coeffTable];
    end

    %calculate mean response times at low/med/high abs(vDiff)
    min_vDiff = min(R.abs_vDiff);
    max_vDiff = max(R.abs_vDiff);
    collapsed_vDiff = min_vDiff:0.2:max_vDiff;
    mean_RTs = nan(size(collapsed_vDiff)-[0 1]); % length(edges)-1 bins

    % Bin data
    edges = collapsed_vDiff;
    for index = 1:length(edges)-1
        % Find trials in this bin
        idx = R.abs_vDiff >= edges(index) & R.abs_vDiff < edges(index+1);

        % Compute mean RT if trials exist
        if any(idx)
            mean_RTs(index) = mean(R.rt(idx)); 
        end
    end 
    % Assume mean_RTs is a 1x3 numeric vector
    % mean_RTs is assumed to be 1x3 numeric
    mean_RTs_list = {R.subjectID(1), mean_RTs(1), mean_RTs(2), mean_RTs(3)};

    if i == 1
        rt_table = mean_RTs_list;     % 1x4 cell row
    else
        rt_table = [rt_table; mean_RTs_list];  % append new 1x4 row
    end


    % % For plotting, take bin centers
    % binCenters = edges(1:end-1) + diff(edges)/2;

    % % Plot
    % figure;
    % plot(binCenters, mean_RTs, '-o');
    % xlabel('|vDiff| (binned)');
    % ylabel('Mean RT');
    % title('Mean RTs across abs(vDiff) bins');
end 

rt_bin_table = array2table(rt_table, ...
    'VariableNames', {'subjectID','RT_vDiff_low','RT_vDiff_med','RT_vDiff_high'});


combinedTable = outerjoin(T, allCoeffTables, ...
    'Keys', 'subjectID', ...
    'MergeKeys', true, ...
    'Type', 'left');

% Save updated table back to the same file
writetable(combinedTable, coef_file);
fprintf('Appended RT vDiff coefficients %%  to: %s\n', coef_file);

% Extract only numeric RT columns into a matrix
rt_data = cell2mat(rt_table(:, 2:4)); 

% Condition labels
conds = {'Low','Med','High'};

% Make boxplot (one box per column)
figure;
boxplot(rt_data, 'Labels', conds);
hold on;

% Jittered subject-level points for each condition
for c = 1:numel(conds)
    x_jitter = c + 0.1*randn(size(rt_data,1),1); % jitter around condition index
    scatter(x_jitter, rt_data(:,c), 40, 'filled', 'MarkerFaceAlpha',0.6);
end

ylabel('Reaction Time');
title('RTs across abs(vDiff)');

%% Group Effects as barplot 
% Calculate group point of indifference (where vDiff = 0 or from your T table)

group_point_of_indifference = mean(T.point_of_indifference, 'omitnan');
sem_point_of_indifference = std(T.point_of_indifference, 'omitnan') / sqrt(sum(~isnan(T.point_of_indifference)));

% Calculate the mean RTs and SEM for each 0.2 increment of vDiff
min_vDiff = min(group_vDiff);
max_vDiff = max(group_vDiff);
collapsed_vDiff = min_vDiff:0.2:max_vDiff;
mean_RTs = zeros(size(collapsed_vDiff));
sem_RTs = zeros(size(collapsed_vDiff));  % Standard error of the mean

for i = 1:length(collapsed_vDiff)
    % Get all RTs within this bin
    bin_RTs = group_RTs(abs(group_vDiff - collapsed_vDiff(i)) <= 0.1);
    
    % Calculate mean and SEM
    mean_RTs(i) = mean(bin_RTs);
    sem_RTs(i) = std(bin_RTs) / sqrt(length(bin_RTs));  % SEM = SD / sqrt(n)
end

% Calculate the width of each bar
bar_width = 0.7; % Adjust as needed

% Calculate the positions of the bars on the x-axis
bar_positions = collapsed_vDiff;

figure('Position', [100, 100, 600, 300]); % Set initial position and size

% Create a bar plot
b = bar(bar_positions, mean_RTs, bar_width, 'facecolor', 'b');

hold on; 

% Add error bars
errorbar(bar_positions, mean_RTs, sem_RTs, 'k.', 'LineWidth', 1.5, 'CapSize', 8);

xlabel('Difference between vForage and vWait', 'FontSize', 24); % Increased font size
ylabel('Mean Reaction Time (s)', 'FontSize', 24); % Increased font size
title('Group Trial-by-Trial RT Analysis', 'FontSize', 28); % Increased font size

% Increase tick label sizes
set(gca, 'FontSize', 18);  % This increases the axis tick numbers

% Adjust y-axis limits to add whitespace (accounting for error bars)
ylim([min(mean_RTs - sem_RTs) - 0.5, max(mean_RTs + sem_RTs) + 0.5]);

% Vertical line at point of indifference with shaded error region
y_limits = get(gca, 'YLim');

% Draw shaded error region (±SEM)
fill([group_point_of_indifference - sem_point_of_indifference, ...
      group_point_of_indifference + sem_point_of_indifference, ...
      group_point_of_indifference + sem_point_of_indifference, ...
      group_point_of_indifference - sem_point_of_indifference], ...
     [y_limits(1), y_limits(1), y_limits(2), y_limits(2)], ...
     'r', 'FaceAlpha', 0.2, 'EdgeColor', 'none');

% Main vertical line at point of indifference
plot([group_point_of_indifference, group_point_of_indifference], y_limits, 'r--', 'LineWidth', 2);

% Display "Point of Indifference" text within the plot's visible range
text(group_point_of_indifference + 0.1, y_limits(2) * 0.9, ...
    sprintf('Point of Indifference: %.4f ± %.4f', group_point_of_indifference, sem_point_of_indifference), ...
    'Color', 'red', 'FontSize', 16);

% Save as SVG
svgFilename = fullfile(outputDir, 'group_effects_vDiff_RTs_bar_collapsed.svg');
saveas(gcf, svgFilename);
fprintf('Saved bar plot to: %s\n', svgFilename);
end 

