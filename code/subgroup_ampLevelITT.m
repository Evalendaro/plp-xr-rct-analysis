% Level of amputation
sb = 0;
hFig = figure('Position', [200, 200, 1500, 300]);
C = [175,141,195;127,191,123]/255;
subGroupLabels = {'Transmetacarpal', 'Transradial', 'Transhumeral', 'Transmetatarsal', 'Transtibial', 'Transfemoral'};
globalMinY = min(tableOutcomes.delPRI);
globalMaxY = max(tableOutcomes.delPRI);
padding = 0.1 * (globalMaxY - globalMinY);


% Loop through subgroups
for i = 6:length(subGroupLabels)
    hAx = subplot(1, 6, i);
    currentGroupData = tableOutcomes(tableOutcomes.ampLength == subGroupLabels{i},:);

    % Original boxplot
    hB = boxplot(hAx, currentGroupData.delPRI, currentGroupData.Treatment, ...
        'Notch', 'on', 'Colors', C, 'Symbol', '.', 'LabelVerbosity', 'minor');

    % Modify box appearance
    boxColors = C;  % Use the original colors for each group
    hBoxes = findall(gca, 'Tag', 'Box');
    for j = 1:length(hBoxes)
        patch(get(hBoxes(j), 'XData'), get(hBoxes(j), 'YData'), boxColors(j, :), 'FaceAlpha', 0.5, 'EdgeColor', boxColors(j, :));
    end



    % Set the XTickLabel property to an empty cell array
    set(gca, 'XTickLabel', {});

    % Remove tick marks
    hAx.XAxis.TickLength = [0 0];

    % Add labels
    title(subGroupLabels{i})
    if i == 1
        ylabel('Score')
    end

    % Set the x-axis limits
    xlim([0.5, 2.5]);

    % Set the y-axis limits to the global minimum and maximum values with padding
    ylim([globalMinY - padding, globalMaxY + padding]);
end

% Create an invisible axes that covers the entire figure
hLegendAx = axes('Position', [0, 0, 1, 1], 'Visible', 'off');

% Add the legend to the invisible axes
legend(hLegendAx, hBoxes([2, 1]), 'PME', 'PMI', 'Location', 'southoutside', 'Orientation', 'horizontal');
