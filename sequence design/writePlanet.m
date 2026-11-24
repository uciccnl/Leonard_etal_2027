function writePlanet(outFile, theseGames, maxDays, swapProb)
% function writePlanet(outFile, theseGames, [maxDays=5], [swapProb=0.5])
%
% Write one planet to the outfile
%

if nargin < 3;
	maxDays = 5;
end

if nargin < 4;
	swapProb = 0.5;
end

% #CSV sequence file. each line has two possible formats:
%    #Planet,game0_gain_chance,game0_gain_energy,game0_alien_chance,game1_gain_chance,game1_gain_energy,game1_alien_chance
%    #Trial,game#,swap

% A game is defined as a 4-tuple: [gainAmount, gainProbability, lossAmount, threatProbability]
% (lossProbability is implicit: 1-gainProbability-threatProbability)
fprintf(outFile, 'Planet,%d,%d,%d,%d,%d,%d\n', ceil(theseGames(1,2)*100), theseGames(1,1), ceil(theseGames(1,4)*100), ...
                                               ceil(theseGames(2,2)*100), theseGames(2,1), ceil(theseGames(2,4)*100));

numGames = size(theseGames, 1);

for dayNum = 1:maxDays;
	whichGame = rand(1)<=(1/numGames); % True random - may result in some planets with only one game.
	doSwap    = rand(1)<=swapProb;     % Put game on right instead of left.

	fprintf(outFile, 'Trial,%d,%d\n', whichGame, doSwap);
end

