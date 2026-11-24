clear all;

%%
% Generate all possible combinations of planets and optimal policies on each.
%
% Policy outcomes according to two idealized agents: One performing the optimal 5-day horizon policy, the other performing a strict 
% threat-avoidance-unless-absolutely-necessary policy
% 
% Potential future extensions:
%     - Add in EV heuristic from Korn & Bach 2018 - This will not change the simulation outcomes, though, since we're optimizing for optimal v hard-avoid
%

% Set constants
probUnit     = 0.25; % or 1/3
maxProbUnits = 3;    % or 2 (1/probUnit - 1) - so that we don't reach 100% probability of any outcome. (100% probability of loss or threat would make optimal and avoid strategies indistinguishable.)
maxDays      = 5;
maxFuelLevel = 5;
startFuel    = 3;    % Starting fuel level on each planet.
maxLossLevel = 2;    % Fixed at 2 (previously: maxFuelLevel-1;)
waitCost     = 1;
numGames     = 2;    % Number of possible games on each planet.

gainLevels  = [1:(maxFuelLevel-1)];
gainProbs   = [probUnit:probUnit:(maxProbUnits*probUnit)];
threatProbs = [0:probUnit:(maxProbUnits*probUnit)];		    % So that the hard-avoid policy can make _some_ forage choices.
lossLevels  = maxLossLevel; % [(waitCost):maxLossLevel]; 	% XXX: Should we instead start at waitCost+1? Keeping it in here so there are some "no-brainer" trials.

%% Planet-generating procedure
% 1. Loop through `planets': every possible pair of choice option combinations
% 2. For each planet, compute optimal policy for this planet, using backward induction with fixed horizon of 5 trials. Record p(forage) at each day according to optimal policy, and according to threat-avoidance strategy.
%

%% Generate every possible game combination
% A game is defined as a 4-tuple: [gainAmount, gainProbability, lossAmount, threatProbability] (lossProbability is implicit: 1-gainProbability-threatProbability)
disp(['Generating games...']);
gameDef = zeros(1,4);
thisGameIdx = 0;
for gpIdx = 1:length(gainProbs);
    for tpIdx = 1:length(threatProbs);
        if ((gainProbs(gpIdx) + threatProbs(tpIdx)) > 1)
            % Chance of winning + chance of being robbed sum to > 1: Impossible game.
            continue;
        end
        for gainIdx = 1:length(gainLevels);
            for lossIdx = 1:length(lossLevels);
                thisGameIdx = thisGameIdx + 1;

                gameDef(thisGameIdx,:) = [gainLevels(gainIdx) gainProbs(gpIdx) lossLevels(lossIdx) threatProbs(tpIdx)];
            end
        end
    end
end

%% Generate planet combinations as pairs of games
%
disp(['Generating planets...']);
planetDefs = combinator(thisGameIdx, 2, 'c'); % All combinations of pairs of numbers from 1:thisGameIdx, without repitition

%% Simulate each strategy on generated planets.
% 

disp(['Computing policies...']);
% Pre-allocate arrays used below.
p_starve_optimal_byGame_forage = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_optimal_byGame_wait   = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_optimal_byGame        = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_optimal_byFuel        = NaN(length(planetDefs), maxDays, maxFuelLevel);

p_starve_hardavoid_byGame_forage   = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_hardavoid_byGame_wait     = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_hardavoid_byGame          = NaN(length(planetDefs), maxDays, maxFuelLevel, numGames);
p_starve_hardavoid_byFuel          = NaN(length(planetDefs), maxDays, maxFuelLevel);

for planetIdx = 1:length(planetDefs);
    disp(['Planet ' num2str(planetIdx) '...']);

    % Calculate the optimal policy at each horizon for this planet.
        for dayNum = maxDays:-1:1;
            for fuelLevel = 1:maxFuelLevel;   % For each possible fuel level entering into this day.
                for gameIdx = 1:numGames;     % For each possible game available on this day.
                    thisGameDef    = gameDef(planetDefs(planetIdx, gameIdx), :);
                    thisWinLevel   = thisGameDef(1);
                    thisWinProb    = thisGameDef(2);
                    thisLossLevel  = thisGameDef(3); 
                    thisThreatProb = thisGameDef(4);
                    thisLossProb   = 1-thisWinProb-thisThreatProb;

                    if (dayNum == 5)
                        %% Optimal policy
                        % What are the odds I'm going to starve if I choose this game, rather than Waiting?
                        % = What are the odds I'm going to get robbed?
                        %   + What are the odds I'm going to starve if I choose this game, and lose enough to starve today?
                        p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx) = thisThreatProb + ...
												thisLossProb*((fuelLevel-thisLossLevel)<=0);


                        % What are the odds I'm going to starve if I choose to wait?
                        p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx) = ((fuelLevel-waitCost)<=0);

                        % p_starve is the minimum of these two probabilities. (XXX: Softmax? on-policy or off-...; Recording the above probabilities separately allows us to disentangle these)
                        p_starve_optimal_byGame(planetIdx, dayNum, fuelLevel, gameIdx) = min(p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx), ...
											     p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx));

                        %% Threat-avoidance policy: If my fuel level > 1, choose wait. Otherwise, forage. (For Day 5, this is equal to the optimal policy with softmax=1.)
                        p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, gameIdx) = min(p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx), ...
 											       p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx));

                    	p_starve_hardavoid_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx) = p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx);
                        p_starve_hardavoid_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx) = p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx);

                    else % Day<5
                        % What are the odds I'm going to starve if I choose to forage this game, rather than Waiting?
                        % = What are the odds I'm going to get robbed?
                        %   + What are the odds I'm going to starve if I choose this game, and lose? (either by starving today, or starving in the future)
                        %   + What are the odds I'm going to starve if I choose this game, and win? (fuel levels off at 5)
                        p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx) = thisThreatProb + ...
                                                                                     		((fuelLevel-thisLossLevel)<=0)*thisLossProb + ...
	                                                                                        ((fuelLevel-thisLossLevel)>0)*thisLossProb*p_starve_optimal_byFuel(planetIdx, dayNum+1, max(fuelLevel-thisLossLevel, 1)) + ...
	                                                                                        thisWinProb*p_starve_optimal_byFuel(planetIdx, dayNum+1, min(maxFuelLevel, fuelLevel+thisWinLevel));
 
                        % What are the odds I'm going to starve if I choose to wait? (either by starving immediately, or starving in the future)
                        p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx)  = max(((fuelLevel-waitCost)<=0), ... 
  												   ((fuelLevel-waitCost)>0)*p_starve_optimal_byFuel(planetIdx, dayNum+1, max(fuelLevel-waitCost, 1)));

                        % p_starve is the minimum of these two probabilities.
                        p_starve_optimal_byGame(planetIdx, dayNum, fuelLevel, gameIdx) = min(p_starve_optimal_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx), ...
										             p_starve_optimal_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx));

                        %% Threat-avoidance policy: If my fuel level > 1 and threatProb>0, choose wait. Otherwise, forage.
                        % What are the odds I'm going to starve if I choose to wait? 
                        % 	= (Either 0 or 1)
                        %	If 1, then same as forage, but with forward policy remaining to avoid at all costs.
                        %	If 0, then forward policy, with fuel level reduced by waitCost
                        %
                        % UNLESS thisThreatProb == 0, then we might choose to play (with probability temperature dependent).
                        %
                        if (thisThreatProb > 0)
                                        p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, gameIdx) = ((fuelLevel-waitCost)<=0)*[thisThreatProb + ...
                                                                                                                      ((fuelLevel-thisLossLevel)<=0)*thisLossProb + ...
                                                                                                                      ((fuelLevel-thisLossLevel)>0)*thisLossProb*p_starve_hardavoid_byFuel(planetIdx, dayNum+1, max(fuelLevel-thisLossLevel, 1)) + ...
                                                                                                                      thisWinProb*p_starve_hardavoid_byFuel(planetIdx, dayNum+1, min(maxFuelLevel, fuelLevel+thisWinLevel))] + ...
                                                                      ((fuelLevel-waitCost)>0)*[p_starve_hardavoid_byFuel(planetIdx, dayNum+1, max(fuelLevel-waitCost, 1))];

                                            % Dummies, to allow for later temperature fitting.
                                            p_starve_hardavoid_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx) = p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, gameIdx);
                                            p_starve_hardavoid_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx)   = p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, gameIdx);
                        else
                                        p_starve_hardavoid_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx) = [thisThreatProb + ...
                                                                                                                      ((fuelLevel-thisLossLevel)<=0)*thisLossProb + ...
                                                                                                                      ((fuelLevel-thisLossLevel)>0)*thisLossProb*p_starve_hardavoid_byFuel(planetIdx, dayNum+1, max(fuelLevel-thisLossLevel, 1)) + ...
                                                                                                                      thisWinProb*p_starve_hardavoid_byFuel(planetIdx, dayNum+1, min(maxFuelLevel, fuelLevel+thisWinLevel))];

                                        p_starve_hardavoid_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx) = max(((fuelLevel-waitCost)<=0), ...
                                                                                                                    ((fuelLevel-waitCost)>0)*p_starve_hardavoid_byFuel(planetIdx, dayNum+1, max(fuelLevel-waitCost, 1)));

                                        p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, gameIdx) = min(p_starve_hardavoid_byGame_forage(planetIdx, dayNum, fuelLevel, gameIdx), ...
                                                                                                               p_starve_hardavoid_byGame_wait(planetIdx, dayNum, fuelLevel, gameIdx));
                        end
                    end % if day == 5
                end % for gameIdx

                % Average the two possible games (since 50/50 chance of either)
                p_starve_optimal_byFuel(planetIdx, dayNum, fuelLevel)   = mean(p_starve_optimal_byGame(planetIdx, dayNum, fuelLevel, :));
                p_starve_hardavoid_byFuel(planetIdx, dayNum, fuelLevel) = mean(p_starve_hardavoid_byGame(planetIdx, dayNum, fuelLevel, :));

            end % for fuelLevel
        end % for day
end % for planet

%% Save generated planets and policies
save('preyForage_planets_and_policies.mat');
