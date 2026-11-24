clear all;
%%
% 1. Simulate N runs of both strategies on each planet.
% 2. Record for each planet the average (across simulations) summed (across trials) absolute difference between strategies
%
% Goal: Simulate sets of virtual agents on each of the pre-generated planets.
% Find planets that:
%	1. Maximally distinguish between the choices of each agent (so, maximize their absolute difference in p[Forage]).
% 	2. Maximize the survival chances of both strategies (so that it's not simply a question of correctness).
%
% Outcome: A list of simulated planet-temperature-run sets, with each day recorded.
%

%% Optimal policy:
% - if p_starve(Forage) < p_starve(Wait), choose Forag
% - else, choose Wait
%
% Free parameter: softmax temperature (\beta)
%

%% ``Hard'' avoidance strategy:
% - if threatProb = 0, Forage or Wait, depending on relative starvation probability
% - if threatProb > 0, then Wait unless Waiting would mean sure starvation
%
% Free parameter: softmax temperature (\beta) - only comes into play when threatProb == 0
% (This suggests we want to include some threatProb == 0 planets.)
% 

%% Soft avoidance strategy: (XXX unimp)
% - if threatProb = 0, Forage or Wait, depending on relative starvation probability
% - if threatProb > 0, then Wait unless Waiting would mean sure starvation, *or* if this is the lower-risk option.
%                      XXX: Should this also include some lookahead? (e.g. Wait unless this is the lower-risk option and/or E[starve|wait] > 0.5)
% 
% Free parameter: softmax temperature (\beta)
%

        
%%
% Load pre-generated planets and policy outcomes.
%
load('preyForage_planets_and_policies.mat');
rng('shuffle');

%%
% Define simulation variables
numSims          = 5000;                    % Adjust higher if variance of simulations is too great.
numSelectPlanets = 300;						% Choose the top N planets according to the selection criteria below.
numStrategies    = 3;                       % Right now just optimal policy + hard avoidance. Later: soft avoidance?
STRATEGY_OPTIMAL = 1;
STRATEGY_HAVOID  = 2;
STRATEGY_RANDOM  = 3;

% Use a variety of softmax temperature parameters for each strategy, see if results differ greatly.
% N.B. Arbitrary values for simulations - eventually, replace with mean from behavioral pilot (following Korn & Bach 2018; Supp Note 2)
softmaxTempVals = [0.1 0.5 1 2 5];

% numSims runs per planet. Record, for each strategy on each day: [which game, p_forage, simulated choice, outcome fuel level]
simulatedRuns        = NaN(length(planetDefs), length(softmaxTempVals), numSims, maxDays, numStrategies, 10);

summaryOutcomes      = NaN(length(planetDefs), length(softmaxTempVals), numStrategies);
summaryOutcomes_rate = NaN(length(planetDefs), length(softmaxTempVals));
summaryDiffs         = NaN(length(planetDefs), length(softmaxTempVals));

for planetIdx = 1:length(planetDefs); 
    %% Simulate runs at each softmax temperature.
    for tempIdx = 1:length(softmaxTempVals);
        thisBeta = softmaxTempVals(tempIdx);   % Select one of the simulation softmax temperatures   

	disp(['Simulating planet ' num2str(planetIdx) ', ' num2str(numSims) ' times...']);                

        % For each day, pick a game, compute p_forage, then flip a coin, and take the resulting fuel level to the next day.
        % Store, for each strategy: [1. which game, 2. p_forage, 3. simulated choice, 4. outcome fuel level, 5. vForage, 6. vWait, 7. ThreatProb, 8. WinLevel, 9. WinProb, 10. Loss Prob, 11. currentEnergy ]
        for simRun = 1:numSims;
            for dayNum = 1:maxDays;
                % Get the fuel level for this day.
                if (dayNum == 1)                                                             
                    % Set the starting fuel level.
                    inFuel_optimal   = startFuel;
                    inFuel_hardavoid = startFuel;
                    inFuel_random    = startFuel;
                else
                    % Get the fuel level from the previous day.
                    inFuel_optimal   = simulatedRuns(planetIdx, tempIdx, simRun, dayNum-1, STRATEGY_OPTIMAL, 4);
                    inFuel_hardavoid = simulatedRuns(planetIdx, tempIdx, simRun, dayNum-1, STRATEGY_HAVOID, 4);
                    inFuel_random    = simulatedRuns(planetIdx, tempIdx, simRun, dayNum-1, STRATEGY_RANDOM, 4);
                end

                % For the simulation, select a random card from the two available on this planet - use the same one for all strategies.
                gameNum = 1+(rand(1)>0.5);
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, :, 1) = gameNum;
                thisGameDef    = gameDef(planetDefs(planetIdx, gameNum), :);
                thisWinLevel   = thisGameDef(1);
                thisWinProb    = thisGameDef(2);
                thisLossLevel  = thisGameDef(3);                                                
                thisThreatProb = thisGameDef(4);
                thisLossProb   = 1-thisWinProb-thisThreatProb;

                %save ThreatProb for each game 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 7) = thisThreatProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 7) = thisThreatProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 7) = thisThreatProb; 
               
                %save winProb for each game 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 8) = thisWinLevel; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 8) = thisWinLevel; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 8) = thisWinLevel;              

                %save winProb for each game 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 9) = thisWinProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 9) = thisWinProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 9) = thisWinProb;              
               
                %save lossProb for each game 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 10) = thisLossProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 10) = thisLossProb; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 10) = thisLossProb; 
                
                %save currentEnergy for each game 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 11) = inFuel_optimal; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 11) = inFuel_hardavoid; 
                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 11) = inFuel_hardavoid; 

                % Strategy 1: Optimal.
                %
		if (inFuel_optimal > 0)
			% Expected chance of survival beginning at this day, with this fuel level, and facing this game.
	                vForage = 1-p_starve_optimal_byGame_forage(planetIdx, dayNum, inFuel_optimal, gameNum);
	                vWait   = 1-p_starve_optimal_byGame_wait(planetIdx, dayNum, inFuel_optimal, gameNum);
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 5) = vForage;
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 6) = vWait;
	                % Compute choice probability using softmax
	                cp = exp(thisBeta*vForage)/(exp(thisBeta*vForage) + exp(thisBeta*vWait));
	                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 2) = cp;

	                % Pick a choice: 1 = forage, 0 = wait
	                simChoice = rand(1)<cp;
	                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 3) = simChoice;

	                if (simChoice == 1)
	                    % If we foraged, pick an outcome fuel level based on card probabilities.
	                    outcomeProbability = rand(1);

	                    if (outcomeProbability <= thisLossProb)
                            % Loss
	                        outFuel_optimal = max(inFuel_optimal-thisLossLevel, 0);
	                    elseif ((outcomeProbability > thisLossProb) && (outcomeProbability<=(thisLossProb+thisWinProb)))
	                        % Win!
	                        outFuel_optimal = min(inFuel_optimal+thisWinLevel, maxFuelLevel);
			    else
	                        % Robbed.
	                        outFuel_optimal = 0;
			    end
	  		else
			   outFuel_optimal = max(inFuel_optimal - waitCost, 0);
			end

			% Save the output fuel level.
			simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_OPTIMAL, 4) = outFuel_optimal;
		end % if inFuel_optimal > 0

                %
                % Strategy 2: Hard avoid.
                %
		if (inFuel_hardavoid > 0)
			% Expected chance of survival beginning at this day, with this fuel level, and facing this game.
	                vForage = 1-p_starve_hardavoid_byGame_forage(planetIdx, dayNum, inFuel_hardavoid, gameNum);
	                vWait   = 1-p_starve_hardavoid_byGame_wait(planetIdx, dayNum, inFuel_hardavoid, gameNum);
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 5) = vForage;
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 6) = vWait;

			if ((thisThreatProb == 0) || (inFuel_hardavoid == 1))
				% If there's no threat, or if Waiting would mean certain death, we basically follow the optimal policy.
				% XXX: Could maybe also add 'loss avoidance' here, where if the loss amount would cause starvation then we also hard-avoid.

		                % Compute choice probability using softmax
		                cp = exp(thisBeta*vForage)/(exp(thisBeta*vForage) + exp(thisBeta*vWait));
		                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 2) = cp;

		                % Pick a choice: 1 = forage, 0 = wait
		                simChoice = rand(1)<cp;
		                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 3) = simChoice;

		                if (simChoice == 1)
		                    % If we foraged, pick an outcome fuel level based on card probabilities.
		                    outcomeProbability = rand(1);

		                    if (outcomeProbability <= thisLossProb)
					% Loss
		                        outFuel_hardavoid = max(inFuel_hardavoid-thisLossLevel, 0);
		                    elseif ((outcomeProbability > thisLossProb) && (outcomeProbability<=(thisLossProb+thisWinProb)))
		                        % Win!
		                        outFuel_hardavoid = min(inFuel_hardavoid+thisWinLevel, maxFuelLevel);
				    else
		                        % Robbed.
		                        outFuel_hardavoid = 0;
				    end
		  		else
				   outFuel_hardavoid = max(inFuel_hardavoid - waitCost, 0);
				end
			else
				% If there's a threat, we avoid it!
		                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 2) = 0;
		                simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 3) = 0;
				outFuel_hardavoid = inFuel_hardavoid - waitCost;
			end				

			% Save the output fuel level.
			simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_HAVOID, 4) = outFuel_hardavoid;
		end % if inFuel_hardavoid > 0


                %
                % Strategy 3: Random.
                %
                if (inFuel_random > 0)
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 2) = 0.5;
		                
                    simChoice = rand(1)<0.5;

                    % Pick a choice: 1 = forage, 0 = wait
                    simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 3) = simChoice;

                    if (simChoice == 1)
                        % If we foraged, pick an outcome fuel level based on card probabilities.
		                outcomeProbability = rand(1);

		                if (outcomeProbability <= thisLossProb)
                            % Loss
		                    outFuel_random = max(inFuel_random-thisLossLevel, 0);
		                elseif ((outcomeProbability > thisLossProb) && (outcomeProbability<=(thisLossProb+thisWinProb)))
		                        % Win!
		                        outFuel_random = min(inFuel_random+thisWinLevel, maxFuelLevel);
				else
		                        % Robbed.
		                        outFuel_random = 0;
				end
		  	else
				outFuel_random = max(inFuel_random - waitCost, 0);
			end

			% Save the output fuel level.
			simulatedRuns(planetIdx, tempIdx, simRun, dayNum, STRATEGY_RANDOM, 4) = outFuel_random;
		end % if inFuel_random < 0

            end % for dayNum
        end % for simRun

	% Summarize the outcomes (number of survivals) for each strategy at each temperature.
	outComes_optimal = squeeze(simulatedRuns(planetIdx,tempIdx,:,5,STRATEGY_OPTIMAL,4));
        summaryOutcomes(planetIdx, tempIdx, STRATEGY_OPTIMAL) = sum([~isnan(outComes_optimal) & (outComes_optimal ~= 0)]);

	outComes_hardavoid = squeeze(simulatedRuns(planetIdx,tempIdx,:,5,STRATEGY_HAVOID,4));
        summaryOutcomes(planetIdx, tempIdx, STRATEGY_HAVOID) = sum([~isnan(outComes_hardavoid) & (outComes_hardavoid ~= 0)]);

	outComes_random = squeeze(simulatedRuns(planetIdx,tempIdx,:,5,STRATEGY_RANDOM,4));
        summaryOutcomes(planetIdx, tempIdx, STRATEGY_RANDOM) = sum([~isnan(outComes_random) & (outComes_random ~= 0)]);

	% Total survival rate for both strategies (XXX: Going to do the separate strategies instead)
%	summaryOutcomes_rate(planetIdx, tempIdx) = [summaryOutcomes(planetIdx, tempIdx, STRATEGY_OPTIMAL) + ...
%						    summaryOutcomes(planetIdx, tempIdx, STRATEGY_HAVOID)]/(numSims*numStrategies);

	% Summarize the difference between pForage for each strategy at each temperature - difference within-day, sum across days, average across runs.
	pfs_optimal   = squeeze(simulatedRuns(planetIdx,tempIdx,:,:,STRATEGY_OPTIMAL,2));
	pfs_hardavoid = squeeze(simulatedRuns(planetIdx,tempIdx,:,:,STRATEGY_HAVOID,2));

	summaryDiffs(planetIdx, tempIdx) = nanmean(nansum(abs([pfs_optimal-pfs_hardavoid]')));

    end % for tempIdx

end % for planet

% Summarize the outcomes by strategy, across planets.
summaryOutcomes_optimal   = squeeze(summaryOutcomes(:, :, STRATEGY_OPTIMAL)/numSims);
summaryOutcomes_hardavoid = squeeze(summaryOutcomes(:, :, STRATEGY_HAVOID)/numSims);
summaryOutcomes_random    = squeeze(summaryOutcomes(:, :, STRATEGY_RANDOM)/numSims);

% Now make a list of planets according to our desired metrics, for each temperature.
sortedRates_optimal   = NaN(length(planetDefs), length(softmaxTempVals));
sortedRates_hardavoid = NaN(length(planetDefs), length(softmaxTempVals));
sortedRates_optimalIndex   = NaN(length(planetDefs), length(softmaxTempVals));
sortedRates_hardavoidIndex = NaN(length(planetDefs), length(softmaxTempVals));
sortedRates_random         = NaN(length(planetDefs), length(softmaxTempVals));
sortedRates_randomIndex    = NaN(length(planetDefs), length(softmaxTempVals));
sortedDiffs = NaN(length(planetDefs), length(softmaxTempVals));
sortedDiffsIndex = NaN(length(planetDefs), length(softmaxTempVals));

for tempIdx = 1:length(softmaxTempVals);
	[srhTemp srhiTemp] = sortrows(summaryOutcomes_optimal,tempIdx);
	sortedRates_optimal(:, tempIdx) = srhTemp(:, tempIdx);
        sortedRates_optimalIndex(:, tempIdx) = srhiTemp;

	[srhTemp srhiTemp] = sortrows(summaryOutcomes_hardavoid,tempIdx);
	sortedRates_hardavoid(:, tempIdx) = srhTemp(:, tempIdx);
        sortedRates_hardavoidIndex(:, tempIdx) = srhiTemp;

	[srrTemp srriTemp] = sortrows(summaryOutcomes_random,tempIdx);
	sortedRates_random(:, tempIdx) = srrTemp(:, tempIdx);
	sortedRates_randomIndex(:, tempIdx) = srriTemp;

	[sdTemp sdiTemp] = sortrows(summaryDiffs,tempIdx);
	sortedDiffs(:, tempIdx) = sdTemp(:, tempIdx);
        sortedDiffsIndex(:, tempIdx) = sdiTemp;
end

scoredPlanets      = NaN(length(planetDefs), length(softmaxTempVals));
sortedPlanetScores = NaN(length(planetDefs), length(softmaxTempVals));
planetRanks        = NaN(length(planetDefs), length(softmaxTempVals));
topPlanets         = NaN(numSelectPlanets,   length(softmaxTempVals));

for tempIdx = 1:length(softmaxTempVals);
	% Select the top planets according to their average rank in the joint criteria:
	%  survival rate in both strategies, average absolute difference in pForage between strategies,
	%  minus survival rate of random strategy
%						  -find(sortedRates_randomIndex(:, tempIdx)==x)), ...
	scoredPlanets(:, tempIdx) = arrayfun(@(x)(find(sortedRates_optimalIndex(:, tempIdx)==x)...
						  +find(sortedRates_hardavoidIndex(:, tempIdx)==x)...
						  +find(sortedDiffsIndex(:, tempIdx)==x)),...
						  [1:length(planetDefs)])';
	[sortedPlanetScores(:, tempIdx),planetRanks(:, tempIdx)]=sort(scoredPlanets(:, tempIdx),'descend');
	topPlanets(:, tempIdx)=arrayfun(@(x)(find(planetRanks(:, tempIdx)==x)),[1:numSelectPlanets])';
end

R = NaN(size(topPlanets, 1), 1);
p = NaN(size(topPlanets, 1), 1);
tps = topPlanets(:,3);
for tpi=1:length(tps);
	pfo=squeeze(simulatedRuns(tpi, 3, :, :, STRATEGY_OPTIMAL, 2));
	pfa=squeeze(simulatedRuns(tpi, 3, :, :, STRATEGY_HAVOID, 2));
	filterTrials = ~isnan(pfo(:)) & ~isnan(pfa(:));
	[R(tpi), p(tpi)]=corr(pfo(filterTrials),pfa(filterTrials));
end
%disp(['Average correlation between strategies: ' num2str(nanmean(R)) ', SEM ' num2str(sem(R))]);

save('preyForage_simulated_runs_allPlanets.mat','simulatedRuns', '-v7.3');
