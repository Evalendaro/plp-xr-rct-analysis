function print_subgroup_violin_review(tableOutcomes, tableOutcomesSI, current_table, Savefolder, fig_title, file_name)

subgroups = unique(current_table);
subgroups = subgroups(~isundefined(subgroups));

numSubgroups = length(subgroups);
hFig = figure('Position', [200, 200, 2000, 800]);
C = [0, 160/255, 150/255;  % Darker turquoise for outline
     0, 180/255, 170/255]; % Lighter dark turquoise for fill

maxY = -Inf;
minY = Inf;
temp_tableOutcomes = tableOutcomes;
mean_delPRI = zeros(height(temp_tableOutcomes), 1);
for nn = 1:width(tableOutcomesSI)
    mean_delPRI = mean_delPRI + tableOutcomesSI{nn}.delPRI;
end
mean_delPRI = mean_delPRI / width(tableOutcomesSI);
temp_tableOutcomes.delPRI = mean_delPRI;

% Pre-determine the minY for consistent text placement
for i = 1:numSubgroups
    subgroupData = temp_tableOutcomes(current_table == subgroups(i), :);
    [density, value] = ksdensity(subgroupData.delPRI);
    minY = min(minY, min(value));
    maxY = max(maxY, max(value));
end
textOffset = 0.1 * (maxY - minY); % Calculate offset for text placement

for i = 1:numSubgroups
    subgroupData = temp_tableOutcomes(current_table == subgroups(i), :);
    hAx = subplot(1, numSubgroups, i);
    hold(hAx, 'on');

    % Calculate KDE for delPRI
    [density, value] = ksdensity(subgroupData.delPRI);
    density = density / max(density) * 0.4; % Adjust scaling factor as needed

    % Fill plot for the violin body
    %fill([density, -fliplr(density)] + i, [value, fliplr(value)], C(2,:), 'EdgeColor', 'none');
    fillHandle = fill([density, -fliplr(density)] + i, [value, fliplr(value)], C(2,:), 'EdgeColor', 'none');

    % Overlay plot for the outline
    plot(density + i, value, 'Color', C(1,:), 'LineWidth', 1.5);
    plot(-density + i, value, 'Color', C(1,:), 'LineWidth', 1.5);

    % Adjustments for axes, titles, etc.
    set(hAx, 'XTickLabel', {}, 'XTick', [], 'YTickLabelMode', 'auto', 'YTickMode', 'auto');
    ylabel('delPRI');
    set(hAx, 'fontsize', 17, 'FontWeight', 'normal');
    title(subgroups(i), 'fontsize', 17, 'FontWeight', 'normal');
    
    hold(hAx, 'off');
    
% Calculate number of subjects and add a legend
    numSubjects = numel(subgroupData.delPRI);
    legendHandle = legend([fillHandle], ['n = ' num2str(numSubjects)], 'Location', 'bestoutside');
    set(legendHandle, 'EdgeColor', 'none', 'FontSize', 10);

    hold(hAx, 'off');

end

% Adjust y-limits after all plots to be the same for comparison
for i = 1:numSubgroups
    hAx = hFig.Children(i);
    hAx.YLim = [minY - 2*textOffset, maxY]; % Adjust based on text placement
end

hInvisibleAxes = axes('Position', [0, 0, 1, 1], 'Visible', 'off', 'Parent', hFig);
text(hInvisibleAxes, 0.5, 0.98, fig_title, 'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontSize', 25, 'FontWeight', 'bold');

set(gcf, 'PaperOrientation', 'landscape');
print(gcf, fullfile(Savefolder, file_name), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dsvg');

end
