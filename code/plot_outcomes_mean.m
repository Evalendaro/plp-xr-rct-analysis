function plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)

Y = zeros(2,nVisits);
E = zeros(2,nVisits);
for ii=1:nVisits
    Y(1,ii) = mean(dataPME(:,ii),'omitnan');
    E(1,ii) = std(dataPME(:,ii),'omitnan');
    Y(2,ii) = mean(dataPMI(:,ii),'omitnan');
    E(2,ii) = std(dataPMI(:,ii),'omitnan');
end
y_ax_max=max(max(Y+E))+max(max(Y+E))*0.05;
y_ax_min=min(min(Y-E))-min(min(Y-E))*0.05;
hFig = figure('Position',[200,200,800,500]);
%xlabels=['1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','fu1','fu3','fu6'];
hAx = axes('Parent',hFig);
set(hAx,'xlim',[0,nVisits-1],'xTick',0:nVisits-1,'ylim',[y_ax_min,y_ax_max],'Box','on','LineWidth',1,'FontSize',16);
set(hAx, 'Position', [0.13, 0.1, 0.775, 0.72]); % Adjust the second value to move the plot up or down

set(hAx, 'XTickLabel', {}); 
X = 0:(nVisits-1);
idx = [1:nVisits,nVisits:-1:1];
Eidx = [ones(1,nVisits)*-1,ones(1,nVisits)];
C = [175,141,195;127,191,123]/255;
x_rect = [((nVisits-3+nVisits-4)/2) ((nVisits-3+nVisits-4)/2) (nVisits) (nVisits)];
y_rect = [y_ax_min y_ax_max y_ax_max y_ax_min];
patch(hAx, x_rect, y_rect, [0.8 0.8 0.8], 'EdgeColor', 'none', 'FaceVertexAlphaData', [1 1 0.2 0.2]', 'FaceAlpha', 'interp');


%rectangle(hAx, 'Position', [((nVisits-3+nVisits-4)/2) y_ax_min 3 (y_ax_max - y_ax_min)], 'EdgeColor', 'none', 'FaceColor', [0.8 0.8 0.8 0.5]); 
hold(hAx,'on');
h1 = plot(hAx,X,Y(1,:),'r-','Color',C(1,:),'LineWidth',2);
h2 = plot(hAx,X,Y(2,:),'b-','Color',C(2,:),'LineWidth',2);
f1 = fill(hAx,X(idx),Y(1,idx)+E(1,idx).*Eidx,C(1,:),'EdgeColor','none','FaceAlpha',0.25);
f2 = fill(hAx,X(idx),Y(2,idx)+E(2,idx).*Eidx,C(2,:),'EdgeColor','none','FaceAlpha',0.25);
hold(hAx,'off');

hAx2 = axes('Position', get(hAx, 'Position'), 'Color', 'none', 'XAxisLocation', 'bottom', 'YAxisLocation', 'left', 'Box', 'off');
set(hAx2,'xlim',[0,nVisits-1],'ylim',[y_ax_min,y_ax_max],'LineWidth',1,'FontSize',16);
set(hAx2, 'XTick', 0:nVisits-1, 'XTickLabel', {'0','1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','+1m','+3m','+6m'}, 'YTickMode', 'auto');
ylabel(hAx2, 'Score [0-45]');

hAx3 = axes('Position', get(hAx, 'Position'), 'Color', 'none', 'XAxisLocation', 'top', 'YAxisLocation', 'right', 'Box', 'off');
set(hAx3,'xlim',[0,nVisits-1],'ylim',[y_ax_min,y_ax_max],'LineWidth',1,'FontSize',16);
set(hAx3, 'XTick', 0:nVisits-1, 'XTickLabel', {}, 'YTick', get(hAx2, 'YTick'), 'YTickLabel', {}); 
legend(hAx2, [h1, h2], {'PME','PMI'},'Box','off','Location','NorthEast');
xlabel(hAx2, 'Visit');


hTitle=title(hAx2, strcat(outcome));
set(hTitle, 'Units', 'normalized', 'Position', [0.5, 1.1, 0]);
ylim_data = get(hAx2, 'YLim');
title_position_norm =get(hTitle, 'Position');
title_position_data = [title_position_norm(1)*diff(xlim(hAx2))+min(xlim(hAx2)), title_position_norm(2)*diff(ylim_data)+min(ylim_data)];

subtitle_text = interv;
subtitle_position = [title_position_data(1), title_position_data(2) - 0.05*title_position_data(2)] ;

text(subtitle_position(1), subtitle_position(2), subtitle_text, 'FontSize', 11, 'Color', [0.5 0.5 0.5], 'HorizontalAlignment', 'center', 'Parent', hAx);


    
set(gca, 'color', 'none');
print(gcf, fullfile(Savefolder, strcat(outcome, interv)), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, strcat(outcome, interv)), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, strcat(outcome, interv)), '-dsvg');

exportgraphics(gcf,fullfile(Savefolder,strcat(outcome, interv,'.eps')),...   
    'ContentType','vector',...
    'BackgroundColor','none')

end