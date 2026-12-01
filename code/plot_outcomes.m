function plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)


Y = zeros(2,nVisits);
E = zeros(2,nVisits);
for ii=1:nVisits
    Y(1,ii) = median(dataPME(:,ii),'omitnan');
    E(1,ii) = iqr(dataPME(:,ii));
    Y(2,ii) = median(dataPMI(:,ii),'omitnan');
    E(2,ii) = iqr(dataPMI(:,ii));
end

hFig = figure('Position',[200,200,800,400]);
hAx = axes('Parent',hFig);
set(hAx,'xlim',[0,nVisits-1],'xTick',0:nVisits-1,'ylim',[0,max(max([dataPME;dataPMI]))+1],'Box','on','LineWidth',1,'FontSize',16);

X = 0:(nVisits-1);
idx = [1:nVisits,nVisits:-1:1];
Eidx = [ones(1,nVisits)*-1,ones(1,nVisits)];
C = [175,141,195;127,191,123]/255;

%plot
hold(hAx,'on');
plot(hAx,X,Y(1,:),'r-','Color',C(1,:),'LineWidth',2);
plot(hAx,X,Y(2,:),'b-','Color',C(2,:),'LineWidth',2);
fill(hAx,X(idx),Y(1,idx)+E(1,idx).*Eidx,C(1,:),'EdgeColor','none','FaceAlpha',0.25);
fill(hAx,X(idx),Y(2,idx)+E(2,idx).*Eidx,C(2,:),'EdgeColor','none','FaceAlpha',0.25);
hold(hAx,'off');
legend({'PME','PMI'},'Box','off','Location','NorthEast');
xlabel('Visit');
ylabel(outcome);
title(strcat(outcome, " during ", interv))
saveas(gcf,fullfile(Savefolder,strcat(outcome, interv,'.png')))


end