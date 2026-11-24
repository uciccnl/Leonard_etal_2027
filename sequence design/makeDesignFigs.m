clear all;

load('preyForage_simulated_runs.mat');

numPlanets = 120;
usePlanets = topPlanets(1:numPlanets);

%
% Fig: Compare pSurvive for each strategy on each planet of interest
%
haOuts = summaryOutcomes_hardavoid(usePlanets);
opOuts = summaryOutcomes_optimal(usePlanets);

aaron_newfig;
set(gca, 'FontSize', 32);
hold on;
bar([mean(haOuts) mean(opOuts)]);
% errorbar([mean(haOuts) mean(opOuts)], [sem(haOuts) sem(opOuts)], 'ko', 'CapSize', 12);
plot(repmat(1, [1 length(haOuts)]), haOuts, 'ko');  
plot(repmat(2, [1 length(opOuts)]), opOuts, 'ko');
for kIdx = 1:length(haOuts);
	plot([1 2], [haOuts(kIdx) opOuts(kIdx)], 'k-', 'LineWidth', 2);
end

set(gca, 'XTick', [1 2])
set(gca, 'XTickLabel', {'Reward-driven', 'Threat-avoidant'});
xlabel('Strategy');
ylabel(['P(Survive)']);

%
% Fig: Measure 'conflict' for each planet
%
aaron_newfig;
set(gca, 'FontSize', 32);
hold on;
yyaxis left;
set(gca, 'FontSize', 32);
hold on;
% plot([1:length(usePlanets)], repmat(nanmean(summaryDiffs(usePlanets,3)), [1 length(usePlanets)]), 'b-', 'LineWidth', 4);
plot(summaryDiffs(usePlanets,3), 'b--', 'LineWidth', 1);
plot(summaryDiffs(usePlanets,3), 'bo', 'LineWidth', 4);
xlabel('Planet');
% ylabel('Conflict (|pForage_{rwd} - pForage_{threat}|)');
ylabel('Mean conflict between strategies');
leftLims=ylim;

%
% Fig: Correlation between strategies on each planet
%
R = NaN(size(topPlanets, 1), 1);
p = NaN(size(topPlanets, 1), 1);
for tpi=1:length(usePlanets);
        pfo=squeeze(simulatedRuns(usePlanets(tpi), 3, :, :, STRATEGY_OPTIMAL, 2));
        pfa=squeeze(simulatedRuns(usePlanets(tpi), 3, :, :, STRATEGY_HAVOID, 2));
        filterTrials = ~isnan(pfo(:)) & ~isnan(pfa(:));
        [R(tpi), p(tpi)]=corr(pfo(filterTrials),pfa(filterTrials));
end
R=R(1:length(usePlanets));
disp(['Average correlation between strategies: ' num2str(nanmean(R)) ', SEM ' num2str(sem(R))]);
yyaxis right;
set(gca, 'FontSize', 32);
hold on;
% plot([1:length(usePlanets)], repmat(nanmean(R), [1 length(R)]), 'r-', 'LineWidth', 4);
% plot([1:length(usePlanets)], repmat(nanmean(R)+sem(R), [1 length(R)]), 'r--', 'LineWidth', 2);
% plot([1:length(usePlanets)], repmat(nanmean(R)-sem(R), [1 length(R)]), 'r--', 'LineWidth', 2);
plot(R, 'r--', 'LineWidth', 1);
plot(R, 'ro', 'LineWidth', 4);
ylabel('Correlation between strategy choices');
set(get(gca, 'ylabel'), 'rotation', 270, 'VerticalAlignment','bottom', 'HorizontalAlignment','center');
ylim([leftLims(1) leftLims(2)]);


%
% Fig: As above, but histograms
% 
aaron_newfig;
yyaxis left;
set(gca, 'FontSize', 32);
hold on;
histogram(R);
ylabel('Correlation between strategies');
leftLims=ylim;
yyaxis right;
set(gca, 'FontSize', 32);
hold on;
histogram(summaryDiffs(usePlanets, 3));
ylabel('Conflict between strategies');
set(get(gca, 'ylabel'), 'rotation', 270, 'VerticalAlignment','bottom', 'HorizontalAlignment','center');
ylim([leftLims(1) leftLims(2)]);

%
% Fig: As above, but surface plot across softmax temps
% 
