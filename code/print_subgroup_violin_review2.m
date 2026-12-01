function print_subgroup_violin_review2(tableOutcomes, tableOutcomesSI, current_table, Savefolder, fig_title, file_name)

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
    [~, value] = ksdensity(subgroupData.delPRI);
    globalMinY = min(globalMinY, min(value));
    globalMaxY = max(globalMaxY, max(value));
end

for i = 1:numSubgroups
    subgroupData = tableOutcomes(current_table == subgroups(i), :);
    hAx = subplot(1, numSubgroups, i);
    hold on;

    % Calculate KDE for delPRI
    [density, value] = ksdensity(subgroupData.delPRI);
    density = density / max(density) * 0.4; % Adjust scaling factor as needed

    % Fill plot for the violin body
    fillHandle = fill([density, -fliplr(density)], [value, fliplr(value)], C(2,:), 'EdgeColor', 'none');

    % Overlay plot for the outline
    plot(density, value, 'Color', C(1,:), 'LineWidth', 1.5);
    plot(-density, value, 'Color', C(1,:), 'LineWidth', 1.5);

    % Calculate number of subjects and add a legend
    numSubjects = numel(subgroupData.delPRI);
    legend([fillHandle], ['n = ' num2str(numSubjects)], 'Location', 'bestoutside', 'EdgeColor', 'none', 'FontSize', 10);

    % Adjustments for axes, titles, etc.
    set(hAx, 'XTickLabel', {}, 'YTickLabelMode', 'auto', 'YTickMode', 'auto');
    if i == 1
        ylabel('delPRI');
    end
    set(hAx, 'fontsize', 17, 'FontWeight', 'normal');
    title(subgroups(i), 'fontsize', 17, 'FontWeight', 'normal');

    hold off;
end

% Adjust y-limits after all plots to be consistent
axChildren = findobj(hFig, 'Type', 'Axes');
for i = 1:length(axChildren)
    axChildren(i).YLim = [globalMinY, globalMaxY];
end

hInvisibleAxes = axes('Position', [0, 0, 1, 1], 'Visible', 'off', 'Parent', hFig);
text(hInvisibleAxes, 0.5, 0.98, fig_title, 'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontSize', 25, 'FontWeight', 'bold');

set(gcf, 'PaperOrientation', 'landscape');
print(gcf, fullfile(Savefolder, file_name), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dsvg');

end
