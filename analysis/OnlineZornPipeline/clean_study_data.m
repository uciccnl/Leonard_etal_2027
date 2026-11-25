% function output_path = clean_study_data(study_type)
%     fprintf('Running cleaning for study type: %s\n', study_type);
% 
%     switch study_type
%         case 'WebZorn'
%             input_path = '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/Pilot2_August2025/studyData';
%             output_path = '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/Pilot2_August2025/cleanedData';
%             file_pattern = 'study-web*.csv';
%             key_press_conversion = true;
%             response_col = 'key_press';
%             rt_col = 'rt';
%             response_threshold = 0.8;
% 
%         case 'MRI_Study'
%             input_path = '/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/results';
%             output_path = '/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/model_fitting/MRI_Study/cleanedData';
%             file_pattern = 'study-mri*.csv';
%             key_press_conversion = false;
%             response_col = 'response';
%             rt_col = 'response_delay';
%             response_threshold = 0.7;
% 
%         otherwise
%             error('Unsupported study type.');
%     end
% 
%     addpath(input_path);
%     addpath(output_path);
%     results_files = dir(fullfile(input_path, file_pattern));
%     good_data = {};
%     all_good_data = [];
% 
%     for idx = 1:length(results_files)
%         data = readtable(fullfile(input_path, results_files(idx).name));
%         fName = results_files(idx).name;
% 
%         if key_press_conversion
%             responseNumeric = zeros(height(data), 1);
%             responseNumeric(strcmp(data.key_press, 'k')) = 1;
%             responseNumeric(strcmp(data.key_press, 'a')) = 0;
%             responseNumeric(cellfun(@isempty, data.key_press) | ismissing(data.key_press)) = -1;
%         else
%             responseNumeric = str2double(data.(response_col));
%         end
% 
%         totalRows = height(data);
%         validRows = sum(responseNumeric ~= -1);
%         threshold = response_threshold * totalRows;
% 
%         if validRows >= threshold
%             fprintf('"%s" valid: %.2f%%\n', fName, (validRows / totalRows) * 100);
%             good_data = [good_data; {fName}];
%             all_good_data = [all_good_data; data];
%         else
%             fprintf('"%s" excluded: %.2f%%\n', fName, (validRows / totalRows) * 100);
%         end
%     end
% 
%     rt = all_good_data.(rt_col);
%     rt(rt <= 0) = NaN;
%     log_rt = log(rt);
%     log_rt = log_rt(~isnan(log_rt));
% 
%     Q1 = quantile(log_rt, 0.25);
%     Q3 = quantile(log_rt, 0.75);
%     IQR = Q3 - Q1;
%     lower_bound = Q1 - 1.5 * IQR;
%     upper_bound = Q3 + 1.5 * IQR;
% 
%     if ~exist(output_path, 'dir')
%         mkdir(output_path);
%     end
% 
%     for idx = 1:length(good_data)
%         data = readtable(fullfile(input_path, good_data{idx}));
%         fName = good_data{idx};
% 
%         if key_press_conversion
%             responseNumeric = zeros(height(data), 1);
%             responseNumeric(strcmp(data.key_press, 'k')) = 1;
%             responseNumeric(strcmp(data.key_press, 'a')) = 0;
%             responseNumeric(cellfun(@isempty, data.key_press) | ismissing(data.key_press)) = -1;
%             data.response = responseNumeric;
%         else
%             responseNumeric = str2double(data.response);
%         end
% 
%         data.log_rt = log(data.(rt_col));
%         outliers = data.log_rt < lower_bound | data.log_rt > upper_bound;
% 
%         if key_press_conversion
%             empty_key_press = cellfun(@isempty, data.key_press);
%             outliers = outliers | empty_key_press;
%         else
%             noResponse = strcmp(data.response, '-1');
%             outliers = outliers | noResponse;
%         end
% 
%         data.outlier_trials = outliers;
%         disp(['Excluded trials in "', fName, '": ', num2str(sum(outliers))]);
% 
%         cleaned_file_name = fullfile(output_path, ['cleaned_' fName]);
%         writetable(data, cleaned_file_name);
%     end
% end
% 


function output_path = clean_study_data(study_type)
    fprintf('Running cleaning for study type: %s\n', study_type);

    switch study_type
        case 'WebZorn'
            input_path = '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/studyData';
            output_path = '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/cleanedData';
            file_pattern = 'study-web*.csv';
            key_press_conversion = true;
            response_col = 'key_press';
            rt_col = 'rt';
            response_threshold = 0.8;

        case 'MRI_Study'
            input_path = '/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/results';
            output_path = '/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/model_fitting/MRI_Study/cleanedData';
            file_pattern = 'study-mri*.csv';
            key_press_conversion = false;
            response_col = 'response';
            rt_col = 'response_delay';
            response_threshold = 0.7;

        otherwise
            error('Unsupported study type.');
    end

    addpath(input_path);
    addpath(output_path);
    results_files = dir(fullfile(input_path, file_pattern));

    all_data = [];
    raw_all_data = [];
    trials_matrix = []; 

    % First pass: load all data to compute global IQR bounds
    for idx = 1:length(results_files)
        data = readtable(fullfile(input_path, results_files(idx).name));

        rt = data.(rt_col); 
        data.rt = rt; 
        rt(rt <= 0) = NaN;
        log_rt = log(rt);
        all_data = [all_data; log_rt(~isnan(log_rt))];
        
        % %testing raw rt threshold
        % all_data = [all_data; rt(~isnan(rt))];
        % raw_all_data = [raw_all_data; rt(~isnan(rt))];
    end

    % Compute IQR on all data
    Q1 = quantile(all_data, 0.25);
    Q3 = quantile(all_data, 0.75);
    IQR = Q3 - Q1;
    lower_bound = Q1 - 1.5 * IQR;
    %lower_bound = 400; 
    upper_bound = Q3 + 1.5 * IQR;

    if ~exist(output_path, 'dir')
        mkdir(output_path);
    end

    good_data = {};

    % Second pass: clean each participant
    for idx = 1:length(results_files)
        data = readtable(fullfile(input_path, results_files(idx).name));
        fName = results_files(idx).name;

        % Convert responses if needed
        if key_press_conversion
            responseNumeric = zeros(height(data), 1);
            responseNumeric(strcmp(data.key_press, 'k')) = 1;
            responseNumeric(strcmp(data.key_press, 'a')) = 0;
            responseNumeric(cellfun(@isempty, data.key_press) | ismissing(data.key_press)) = -1;
            data.response = responseNumeric;
        else
            responseNumeric = str2double(data.(response_col));
            data.response = responseNumeric;
        end
  
        % --- Detect runs of >3 consecutive -1 responses ---
        resp = data.response;
        count_consec = 0;      % running counter
        num_runs = 0;          % how many runs detected

        for r = 1:length(resp)
            if resp(r) == -1
                count_consec = count_consec + 1;
            else
                if count_consec > 3
                    num_runs = num_runs + 1;
                end
                count_consec = 0;
            end
        end

        % Handle case if series ends with a run
        if count_consec > 3
            num_runs = num_runs + 1;
        end

        % --- Decide whether to skip participant ---
        if num_runs > 0
            fprintf('File %s: >1 run of >3 consecutive -1 responses. Skipping participant.\n', fName);
            continue; % move directly to next participant file
        else
            fprintf('File %s: %d run(s) of >3 consecutive -1 responses.\n', fName, num_runs);
        end


        %%% ---- continuing on only if participant doesn't time out for
        %%% more than 3 trials
        
        trial_nums = 1:height(data);
        data.trial_idx = trial_nums'; 

        % Exclude RT outliers
        data.log_rt = log(data.(rt_col));
        outliers = data.log_rt < lower_bound | data.log_rt > upper_bound;
        
        % %Testing raw RT 
        % % Exclude RT outliers
        % outliers = data.rt < lower_bound | data.rt > upper_bound;

        % Mark missing responses as outliers
        if key_press_conversion
            empty_key_press = cellfun(@isempty, data.key_press) | ismissing(data.key_press);
            outliers = outliers | empty_key_press;
        else
            noResponse = isnan(responseNumeric) | responseNumeric == -1;
            outliers = outliers | noResponse;
        end

        data.outlier_trials = outliers;
        data_cleaned = data(~outliers, :);

        % Now check response threshold after cleaning
        totalRows = height(data);
        validRows = sum(data_cleaned.response ~= -1);
        threshold = response_threshold * totalRows;
        trials_matrix = [trials_matrix; totalRows validRows]; 
 
        if validRows >= threshold
            fprintf('"%s" kept: %.2f%% valid responses\n', fName, (validRows / totalRows) * 100);
            good_data = [good_data; {fName}];

            cleaned_file_name = fullfile(output_path, ['cleaned_' fName]);
            writetable(data_cleaned, cleaned_file_name);
        else
            fprintf('"%s" excluded: only %.2f%% valid responses\n', fName, (validRows / totalRows) * 100);
        end
    end
end
 
% 
% % Calculate statistics
% data_mean   = mean(all_data);
% data_median = median(all_data);
% 
% % Quartiles and IQR
% Q1 = quantile(all_data, 0.25);
% Q3 = quantile(all_data, 0.75);
% IQR = Q3 - Q1;
% lower_bound = Q1 - 1.5 * IQR;
% upper_bound = Q3 + 1.5 * IQR;
% 
% % Plot histogram
% figure;
% histogram(all_data, 'Normalization', 'pdf');
% hold on;
% 
% % Get current y-axis limits
% y_limits = ylim;
% 
% % Mean
% line([data_mean data_mean], y_limits, 'Color', 'r', 'LineWidth', 2, ...
%      'LineStyle', '--', 'DisplayName', 'Mean');
% 
% % Median
% line([data_median data_median], y_limits, 'Color', 'g', 'LineWidth', 2, ...
%      'LineStyle', '--', 'DisplayName', 'Median');
% 
% % IQR bounds
% line([lower_bound lower_bound], y_limits, 'Color', 'b', 'LineWidth', 2, ...
%      'LineStyle', ':', 'DisplayName', 'Lower IQR Bound');
% line([upper_bound upper_bound], y_limits, 'Color', 'b', 'LineWidth', 2, ...
%      'LineStyle', ':', 'DisplayName', 'Upper IQR Bound');
% 
% % Add labels and legend
% xlabel('log(RT)');
% ylabel('Probability Density');
% title('RT Distribution and Quantile Cutoffs');
% legend show;
% 
% hold off;

% %%% --- raw response times --- %%% 
% 
% % Calculate statistics
% data_mean   = mean(raw_all_data);
% data_median = median(raw_all_data);
% 
% % Quartiles and IQR
% Q1 = quantile(raw_all_data, 0.25);
% Q3 = quantile(raw_all_data, 0.75);
% IQR = Q3 - Q1;
% lower_bound = Q1 - 1.5 * IQR;
% upper_bound = Q3 + 1.5 * IQR;
% 
% % Plot histogram (counts instead of probability density)
% figure;
% histogram(raw_all_data); % <-- counts by default
% hold on;
% 
% % Recompute y-axis limits AFTER plotting histogram
% y_limits = ylim;
% 
% % Mean
% line([data_mean data_mean], y_limits, 'Color', 'r', 'LineWidth', 2, ...
%      'LineStyle', '--', 'DisplayName', 'Mean');
% 
% % Median
% line([data_median data_median], y_limits, 'Color', 'g', 'LineWidth', 2, ...
%      'LineStyle', '--', 'DisplayName', 'Median');
% 
% % IQR bounds
% line([lower_bound lower_bound], y_limits, 'Color', 'b', 'LineWidth', 2, ...
%      'LineStyle', ':', 'DisplayName', 'Lower IQR Bound');
% line([upper_bound upper_bound], y_limits, 'Color', 'b', 'LineWidth', 2, ...
%      'LineStyle', ':', 'DisplayName', 'Upper IQR Bound');
% 
% % Add labels and legend
% xlabel('RT');
% ylabel('Count');   % counts instead of pdf
% title('RT Distribution and Quantile Cutoffs');
% legend show;
% 
% hold off;
% 
% %%% --- number of trials b/a thresholds --- %%%
% 
% % Columns: [total_trials, valid_trials]
% 
% total_trials = trials_matrix(:,1);
% valid_trials = trials_matrix(:,2);
% 
% % Compute excluded trials
% excluded_trials = total_trials - valid_trials;
% 
% % Create stacked bar plot
% figure;
% bar([valid_trials, excluded_trials], 'stacked');
% 
% % Labels and formatting
% xlabel('Participant', 'FontSize', 14);
% ylabel('Number of Trials', 'FontSize', 14);
% title('Total vs. Valid Trials per Participant using raw RT and IQR', 'FontSize', 16);
% legend('Valid Trials', 'Excluded Trials', 'FontSize', 12);
% 
% % Make axis tick labels bigger too
% set(gca, 'FontSize', 12);
% 
% 
% % Example: trials_matrix(:,2) = valid_trials
% valid_trials = trials_matrix(:,2);
% 
% % ---- PLOT ----
% figure;
% histogram(valid_trials, 'BinWidth', 20);  % adjust BinWidth as needed
% 
% % Labels and formatting
% xlabel('Number of Valid Trials', 'FontSize', 14);
% ylabel('Number of Participants', 'FontSize', 14);
% title('Distribution of Valid Trials Using >400ms and log(RT)', 'FontSize', 16);
% 
% set(gca, 'FontSize', 12);

