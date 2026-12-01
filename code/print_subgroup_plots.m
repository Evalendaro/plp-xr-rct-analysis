function print_subgroup_plots(tableOutcomes, tableOutcomesSI, current_table, Savefolder, fig_title,file_name)

subgroups = unique(current_table);
subgroups = subgroups(~isundefined(subgroups));

numSubgroups = length(subgroups);
hFig = figure('Position', [200, 200, 2000, 800]);
C = [127, 191, 123; 175, 141, 195] / 255;
maxY = -Inf;
minY = Inf;
temp_tableOutcomes=tableOutcomes;
mean_delPRI=zeros(height(temp_tableOutcomes),1);
for nn=1:width(tableOutcomesSI)
    mean_delPRI=mean_delPRI+tableOutcomesSI{nn}.delPRI;
end
mean_delPRI=mean_delPRI/width(tableOutcomesSI);
temp_tableOutcomes.delPRI=mean_delPRI;


hAxes = tight_subplot(1, numSubgroups, [0.04 0.001], [0.5 0.5], [0.1 0.1]);

ylabel(hAxes(1), 'PRI Improvements (V15 - V0) %');


for i =1:numSubgroups
    subgroupData = temp_tableOutcomes(current_table== subgroups(i), :);
    hAx = subplot(1, numSubgroups, i);
    %%hAx = hAxes(i);
    treatments = unique(subgroupData.Treatment);
    hB = boxplot(hAx, subgroupData.delPRI, subgroupData.Treatment, ...
        'Notch', 'on', 'Colors', C, 'Symbol', '.', 'LabelVerbosity', 'minor', 'Whisker', 2);
    %set(hB, {'LineWidth'}, {15});

    set(hB, {'linew'}, {2});
    set(hAx, 'XTickLabel', {});
    posi = get(hAx, 'Position');
    set(hAx, 'Position', [posi(1) posi(2)-0.04 posi(3) posi(4)]);

    if i ~= 1
        set(hAx, 'YTickLabel', {});
    end
    set(hAx,'fontsize',17,'FontWeight', 'normal')

    title(hAx, subgroups(i),'fontsize',17,'FontWeight', 'normal');
    maxY = max(maxY, hAx.YLim(2));
    minY = min(minY, hAx.YLim(1));
    hBoxes = findobj(hAx, 'Tag', 'Box');
    uniqueTreatments = unique(subgroupData.Treatment);
    numTreatments = length(uniqueTreatments);
    hMedians = findobj(hAx, 'Tag', 'Median');
    nTreatments = length(hBoxes);
    
    for j = 1:nTreatments
        if nTreatments == 1
            currentTreatment = str2num(char(treatments(j)));
            boxColor = C(1+currentTreatment,:);
            patch(get(hBoxes(j), 'XData'), get(hBoxes(j), 'YData'), boxColor, 'FaceAlpha', 0.7, 'LineWidth', 0.5, 'EdgeColor', 'none');
            set(hMedians(j), 'Color', boxColor,'LineWidth', 3);
            set(hB, {'Color'}, {boxColor});
        else
            patch(get(hBoxes(j), 'XData'), get(hBoxes(j), 'YData'), hBoxes(j).Color, 'FaceAlpha', 0.7, 'LineWidth', 0.5, 'EdgeColor', 'none');
            set(hMedians(j), 'Color', hBoxes(j).Color,'LineWidth', 3);
        end
    end
end
for i = 1:numSubgroups
    hAx = hFig.Children(numSubgroups - i + 1);
    hAx.YLim = [minY, maxY];
end


hL = legend(hFig.Children(end), 'PME', 'PMI');
set(hL, 'Box', 'off', 'Orientation', 'horizontal', 'Location', 'southoutside');
legPos = hL.Position;
legPos(1) = (1 - legPos(3)) / 2;
hL.Position = legPos;
legendPos = get(hL, 'Position');
set(hL, 'Position', [0.5 - legendPos(3)/2, 0.02, legendPos(3), legendPos(4)]);

hInvisibleAxes = axes('Position', [0, 0, 1, 1], 'Visible', 'off', 'Parent', hFig);
titlePos = [0.5, 0.98]; 
titleObj = text(hInvisibleAxes, titlePos(1), titlePos(2),fig_title , 'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontSize', 25, 'FontWeight', 'bold');
set(gcf, 'PaperOrientation', 'landscape');
print(gcf, fullfile(Savefolder, file_name), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dsvg');

end