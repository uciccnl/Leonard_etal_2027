%Zorn Behavioral Data Analysis pipeline for web and lab-acquired (MRI)
%datasets

%May 2025, Bianca Leonard
clear all; close all; 
% --- select study type ---%
study_type = select_study();
disp(['User selected: ', study_type]);

% --- clean data ---%
%Remove participants with <70% trial responses, and RTs outside 1.5*Q1 or
%1.5*Q3
clean_data_path = clean_study_data(study_type);
%uialert(uifigure, [study_type ' data cleaning complete.'], 'Done');

% --- get action values & choice probability log reg ---%

%Define paths for action values choice probability coefficient calculation 
sequencePath = '/Users/bianca/Mirror/GitHub/prey-foraging/prey-foraging-psychopy/sequence.csv';
%go up one folder to create log_reg folder 
outputDir = [fileparts(clean_data_path) '/results_complete_for_logreg'];
resultsDir = clean_data_path; 

if ~exist(outputDir, 'dir')
    mkdir(outputDir);
end

run_logreg_and_plot_effects(study_type, sequencePath, resultsDir, outputDir);

% --- percent Forage by vDiff tercile ---%
%saves out to participants_coefficients table as choicePCT_vDiff or threat
%in low, med, high terciles
vDiff_and_threat_choice_distribution(outputDir)


% --- percent planets survived  ---%
%calculates the number of  planets that reach a count of 5 (Day 5) and then
%checking that the final energy (current_energy(Day 5) - energy_change
%(Day %) >0 
compute_planets_survived(outputDir)

%final subject-level results saved above to
%participants_coefficients_table_standardized.csv

% --- Negative feedback learning calculation: choice logistic --- %
%regression probing effect of negative prediction error of previous planets
%on all trials, then separately on first trials

negative_feedback_log_reg(outputDir)

% --- optimal vs hard avoid strategy weights --- %
%fit 2 models, one optimal, one hard avoid to participant's behavior, save
%for later testing of which was more similar to participant

optimal_vs_hardavoid_betas(outputDir)

% ---rt analysis --- %
rt_analysis(outputDir)

