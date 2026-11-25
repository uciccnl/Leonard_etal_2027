%Combine Prolific Demographic Data
%merge demographic files for international data collection 

% Set the folder path containing the CSV files
folderPath = '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/prolific_demos'; 

% Get list of CSV files
csvFiles = dir(fullfile(folderPath, '*.csv'));

% Initialize combined data
allData = table();

for i = 1:length(csvFiles)
    filePath = fullfile(folderPath, csvFiles(i).name);

    % Always read with headers
    data = readtable(filePath, 'TextType', 'string', 'VariableNamingRule', 'preserve');

    if i == 1
        allData = data;
    else
        % Find missing columns on both sides
        missingInData = setdiff(allData.Properties.VariableNames, data.Properties.VariableNames);
        missingInAllData = setdiff(data.Properties.VariableNames, allData.Properties.VariableNames);

        % Add missing columns (filled with <missing> of correct length)
        for c = missingInData
            data.(c{1}) = repmat(missing, height(data), 1);
        end
        for c = missingInAllData
            allData.(c{1}) = repmat(missing, height(allData), 1);
        end

        % Reorder to match allData’s columns
        data = data(:, allData.Properties.VariableNames);

        % Append
        allData = [allData; data];
    end
end


writetable(allData, fullfile(folderPath, 'combined_prolific_demographic_data.csv'));


%% add primary language column if it doesn't exist 