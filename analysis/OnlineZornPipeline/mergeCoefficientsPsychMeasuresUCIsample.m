% Combine Choice Probability Coefficients and subjectIDs plus
% behavioral/psych surveys

clear all;
close all; 
%Paths updated 8-29-25

%load MRI study
mri_zorn = readtable("/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/model_fitting/MRI_Study/results_complete_for_logreg/participants_coefficients_table_standardized.csv");
mri_zorn.subjectID = string(mri_zorn.subjectID); 

%load web study 
web_zorn = readtable("/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/results_complete_for_logreg/participants_coefficients_table_standardized.csv");
web_zorn.subjectID = string(web_zorn.subjectID);

%load redcap data
%MRI study all
mri_data = readtable("/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/model_fitting/MRI_Study/RedCapData/AnhedoniaR01_DATA_2025-05-15_1507.csv"); 

%get age into same variable as above
mri_data.age =mri_data.multi_age;

web_data = readtable("/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/RedCapData/ZornBehavioralAnhedo_DATA_2025-10-21_1021.csv"); 
%merge all data by subject
web_data.subjectID = web_data.test_id; 

%calculate age for UCI web participants
dob = web_data.date_of_birth_mm_dd_yyyy; 

% Convert the DOB string to a datetime object
dob_datetime = datetime(dob, 'InputFormat', 'yyyy-MM-dd HH:mm');

% Get the current date and time
current_datetime = datetime('now');

% Calculate the age in years to the first decimal place
age_calc = years(current_datetime - dob_datetime);

% Round the age to one decimal place
age_web = round(age_calc, 1);

age_web_indices = find(~isnan(age_web)); 

age(age_web_indices) = age_web(age_web_indices); 

web_data.age = age'; 

%replacing negative values of age with NaN (participant refused to give
%age)
age(age < 0) = NaN;

web_merged = innerjoin(web_zorn, web_data, 'Keys', 'subjectID');

mri_data.subjectID = mri_data.record_id; 
mri_merged = innerjoin(mri_zorn, mri_data, 'Keys', 'subjectID');

% Perform outer join on subjectID, keeping all columns
merged_table = outerjoin(mri_merged, web_merged, 'Keys', 'subjectID', 'MergeKeys', true);

% Get a list of all variable names
varNames = merged_table.Properties.VariableNames;

% Find common base column names (excluding '_mri_merged' and '_web_merged' suffixes)
baseNames = unique(erase(varNames, {'_mri_merged', '_web_merged'}));

% Loop through each base name and align data without averaging
for i = 1:length(baseNames)
    baseName = baseNames{i};
    
    % Define the possible duplicate column names
    col1 = strcat(baseName, '_mri_merged');
    col2 = strcat(baseName, '_web_merged');
    
    if ismember(col1, varNames) && ismember(col2, varNames)
        % Check data type of both columns
        if isnumeric(merged_table.(col1)) && isnumeric(merged_table.(col2))
            % Numeric case: Fill missing values from col2
            merged_table.(baseName) = merged_table.(col1);
            nanIdx = isnan(merged_table.(baseName));
            merged_table.(baseName)(nanIdx) = merged_table.(col2)(nanIdx);
            
        elseif iscell(merged_table.(col1)) && iscell(merged_table.(col2))
            % Cell array case (likely text): Fill empty cells from col2
            merged_table.(baseName) = merged_table.(col1);
            emptyIdx = cellfun(@isempty, merged_table.(baseName));
            merged_table.(baseName)(emptyIdx) = merged_table.(col2)(emptyIdx);
        
        elseif iscell(merged_table.(col1)) && isnumeric(merged_table.(col2))
            % Convert numeric column to string to match cell type
            merged_table.(col2) = cellstr(string(merged_table.(col2)));
            merged_table.(baseName) = merged_table.(col1);
            emptyIdx = cellfun(@isempty, merged_table.(baseName));
            merged_table.(baseName)(emptyIdx) = merged_table.(col2)(emptyIdx);
        
        elseif isnumeric(merged_table.(col1)) && iscell(merged_table.(col2))
            % Convert numeric column to string to match cell type
            merged_table.(col1) = cellstr(string(merged_table.(col1)));
            merged_table.(baseName) = merged_table.(col1);
            emptyIdx = cellfun(@isempty, merged_table.(baseName));
            merged_table.(baseName)(emptyIdx) = merged_table.(col2)(emptyIdx);
        end

        % Remove original separate columns
        merged_table(:, {col1, col2}) = [];
    end
end

%get rid of empty columns with no data (most pertaining to MRI variables) 

% Identify columns that contain only NaN or empty values
emptyCols = false(1, width(merged_table));

for i = 1:width(merged_table)
    colData = merged_table{:, i};  % Extract column data
    
    if isnumeric(colData)
        emptyCols(i) = all(isnan(colData));  % True if all values are NaN
        
    elseif iscell(colData)
        emptyCols(i) = all(cellfun(@isempty, colData));  % True if all cells are empty
    end
end

% Remove the empty columns
merged_table(:, emptyCols) = [];

writetable(merged_table, '/Users/bianca/Mirror/GitHub/prey-foraging/WebZorn/data/ProlificParticipants/mergedMRIandWebStudyResults_011925_std.csv');

