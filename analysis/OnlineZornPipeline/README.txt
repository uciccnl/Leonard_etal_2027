Package to analyze behavioral data from Online Zorn study 

Before running code, you will need to manually set up necessary data/folders - raw (downloaded from pavlovia), RedCapData (exported csv from RedCap with survey answers), prolific_demos (demographic data from prolific)

(Jupyter Notebook)
1. formatJspsychData.ipynb - changes data from jspsych format to study format
	a. Requirements: 
		i. data from pavlovia 
		ii. sequence.csv file for planet numbers (in Zorn task folders)
(Matlab)
2. analyze_zorn_behavior (select if Web or MRI study at the top, here Web) - contains following       functions
	a. clean_study_data.m
		i. subject level exclusions based on deterministic choices and trial level 			   exclusions based on rt, output to cleanedData
		ii. requires editing of study paths for where data is stored
	b. run_logreg_and_plot_effects.m
		i. Runs choice logistic regression analysis on cleaned data and generates plots, 	
		   saves coefficents for later plotting
	c. vDiff_and_threat_choice_distribution.m
		i. saves out to participants_coefficients table as choicePCT_vDiff or threat
		   in low, med, high terciles
	d. compute_planets_survived.m
		i. calculates the number of  planets that reach a count of 5 (Day 5) and then 			   checking that the final energy (current_energy(Day 5) - energy_change
		   (Day %) >0 
	e. negative_feedback_log_reg.m
		i. regression probing effect of negative prediction error of previous trials
	f. optimal_vs_hardavoid_betas.m
		i. fit 2 models, one optimal, one hard avoid to participant's behavior, save
		   for later testing of which was more similar to participant
3. combineProlificDemographics.m - concatenate demographic files downloaded from prolific projects to exclude non-US based participants 
	*will need to change folder path 
4. mergeCoefficientsPsychMeasuresUCIsample.m - pull together all UCI data (MRI and Zorn), integrate coefficients from above choice probability calculation 
	*will need to change folder path, and RedCap data paths as needed
(R)
5. UCIBehaviorAndPsych.Rmd - html markdown, filters US only participants, creates plots 
	*will need to change file path from steps above
