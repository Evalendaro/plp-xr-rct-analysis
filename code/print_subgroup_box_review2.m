function print_subgroup_box_review2(tableOutcomes, tableOutcomesSI, current_table, Savefolder, fig_title, file_name)


subgroups = unique(current_table);
subgroups = subgroups(~isundefined(subgroups));

numSubgroups = length(subgroups);
hFig = figure('Position', [200, 200, 2000, 800]);
C = [0, 160/255, 150/255;  % Darker turquoise for outline
     0, 180/255, 170/255]; % Lighter dark turquoise for fill

% Initialize variables to determine global min and max Y-values.
globalMinY = Inf;
globalMaxY = -Inf;

% Compute global minY and maxY for consistent axis limits
for i = 1:numSubgroups
    subgroupData = tableOutcomes(current_table == subgroups(i), :);
    globalMinY = min(globalMinY, min(subgroupData.delPRI));
    globalMaxY = max(globalMaxY, max(subgroupData.delPRI));
end

% Preparing data for boxplot
groupedData = []; % Data vector
groupLabels = []; % Group labels vector

for i = 1:numSubgroups
    subgroupData = tableOutcomes(current_table == subgroups(i), :);
    groupedData = [groupedData; subgroupData.delPRI];
    groupLabels = [groupLabels; repmat(subgroups(i), size(subgroupData, 1), 1)];
    
    % Adjust minY and maxY for consistent axis limits
    globalMinY = min(globalMinY, min(subgroupData.delPRI));
    globalMaxY = max(globalMaxY, max(subgroupData.delPRI));
end

% Plotting all boxplots together for consistent Y-axis
hAx = boxplot(groupedData, groupLabels, 'Colors', C(1,:), 'Notch', 'on', 'Whisker', 1.5);
ylabel('delPRI');
set(gca, 'fontsize', 17, 'FontWeight', 'normal');
title(fig_title, 'fontsize', 25, 'FontWeight', 'bold');

% Adjusting YLim based on global min and max
ylim([globalMinY+0.1*globalMinY, globalMaxY+0.1*globalMaxY]);
% Increase line thickness
boxLines = findobj(hAx, 'Type', 'line');
set(boxLines, 'LineWidth', 3); % Set to desired thickness
% Adding number of subjects in each subgroup as text
for i = 1:numSubgroups
    subgroupSize = sum(current_table == subgroups(i));
    text(i, globalMinY - 0.1* (globalMaxY - globalMinY), ['n = ' num2str(subgroupSize)], ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 10);
end

set(gcf, 'PaperOrientation', 'landscape');
print(gcf, fullfile(Savefolder, file_name), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dsvg');

end