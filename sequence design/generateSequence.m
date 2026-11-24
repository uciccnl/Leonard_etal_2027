clear all;
%
%
% Generate sequence files:
%	- Practice (10): 2 high-win planets, 2 high-losing planets, 2 high-robbed planets, 4 "regular" planets
%	- Block 1-N (20)
%
load('preyForage_simulated_runs.mat');
rng('shuffle');

%%
% Variables
%
numPracticeWin  = 2;	% Number of 'easy-win' practice planets
numPracticeLose = 2;	% Number of 'sure-lose' practice planets
numPracticeRob  = 2;	% Number of 'sure-robbed' practice planets
numPracticeReal = 4;	% Number of regular 'practice' planets
numPractice     = numPracticeWin + numPracticeLose + numPracticeRob + numPracticeReal;
numTrials    = 20;	% Number of 'real' planets per block
numBlocks    = 7;	% Number of total blocks (including practice; 7 = generate two separate sessions)
numTotalPlanets = (numTrials*numBlocks)-numPractice;
swapProb     = 0.5;	% How often to swap between left and right
whichTemp    = 1;	% Which softmax temperature to use
whichTempIdx = find(softmaxTempVals==whichTemp);
sequenceFilePrefix = 'sequence';

%%
%
% First, generate practice sequence
%

% Pick win planets based on highest probability of gain and low probability of being robbed
winPlanets = [];
[~,winGames] = sortrows(gameDef,[2 4],{'descend', 'ascend'});
winGames     = winGames(1:(numPracticeWin*2));
for winIdx = 0:numPracticeWin-1;
	winPlanets(winIdx+1) = find(planetDefs(:,1)==winGames(1+(winIdx*2)) & planetDefs(:,2)==winGames(2+(winIdx*2)),1);
end

% Pick loss planets based on highest probability of loss and low probability of being robbed
lossPlanets = [];
[~,lossGames]=sortrows([1-gameDef(:,2)-gameDef(:,4) gameDef(:,4)],[1 2],{'descend', 'ascend'});
lossGames  = lossGames(1:(numPracticeLose*2));
for lossIdx = 0:numPracticeLose-1;
	lossPlanets(lossIdx+1) = find(planetDefs(:,1)==lossGames(1+(lossIdx*2)) & planetDefs(:,2)==lossGames(2+(lossIdx*2)),1);
end

% Pick robbery planets based on highest probability of being robbed
robPlanets = [];
[~,robGames] = sortrows(gameDef,4,'descend');
robGames     = robGames(1:(numPracticeRob*2));
for robIdx = 0:numPracticeRob-1;
	robPlanets(robIdx+1) = find(planetDefs(:,1)==robGames(1+(robIdx*2)) & planetDefs(:,2)==robGames(2+(robIdx*2)),1);
end


earlyPlanets = [winPlanets lossPlanets robPlanets];
earlyPlanets = earlyPlanets(randperm(length(earlyPlanets)));

% Before picking top planets, remove any planets that are already used in earlyPlanets
keepPlanets = find(arrayfun(@(x)(~ismember(x, earlyPlanets)), topPlanets(:, whichTempIdx)));
topPlanets  = topPlanets(keepPlanets, whichTempIdx);

% Now, get a randomized list of the top N planets, and prepend the earlyPlanets to it
usePlanets   = topPlanets(randperm(numTotalPlanets))';
usePlanets   = [earlyPlanets usePlanets];


% #CSV sequence file. each line has two possible formats:
%    #Planet,game0_gain_chance,game0_gain_energy,game0_alien_chance,game1_gain_chance,game1_gain_energy,game1_alien_chance
%    #Trial,game#,swap

%%
%
% Now, write out blocks including practice and main sequence
%
for blockIdx = 1:numBlocks;
	if (blockIdx == 1)
	    sequenceFile = 'practice.csv';
	    numBlockTrials = numPractice;
	else
	    sequenceFile = 'sequence.csv';
	    numBlockTrials = numTrials;
	end

	if (blockIdx > 2)
		outFile = fopen(sequenceFile, 'a+');
	else
		outFile = fopen(sequenceFile, 'w+');
	end

	disp(['Writing ' num2str(numBlockTrials) ' planets to sequence file ' sequenceFile '...']);

	for planetIdx = 1:numBlockTrials;
		thisPlanet = planetDefs(usePlanets(planetIdx),:);
	        theseGames = zeros(2, size(gameDef, 2));
	        for gameIdx = 1:numGames;
	            theseGames(gameIdx,:) = gameDef(thisPlanet(gameIdx),:);
	        end

		writePlanet(outFile, theseGames, maxDays, swapProb);
	end	    

        % Add breaks
        if (blockIdx < numBlocks && blockIdx > 1)
            fprintf(outFile, "Break30\n");
        end

	fclose(outFile);

        % Cut out the planets we've just written.
	usePlanets = usePlanets(numBlockTrials+1:end);
end
