% plot outcomes
C = [175,141,195;127,191,123]/255;
hFig = figure('Position',[10,10,1800,1000]);
for ii=1:nOut
    hAx(ii) = slimsubplot(ceil(nOut/16),16,ii,hFig,[0,0,0.02,0.02],[0.01,0.01]);
    idx = ~isnan(table2array(tableOutcomes(:,outIdx(ii))));
    boxplot(hAx(ii),table2array(tableOutcomes(idx,outIdx(ii))),factorsFixed(idx,1),'Notch','on','Colors',C,'Symbol','.')
    if any(~idx)
        hold on
        X = cell(1,2);
        for jj=1:nImputation
            X{1} = [X{1};table2array(tableOutcomesSI{jj}(~idx,outIdx(ii)))];
            X{2} = [X{2};factorsFixed(~idx,1)];
        end
        boxplot(hAx(ii),X{1},X{2},'BoxStyle','filled','Colors',C,'Positions',[1.3,2.3],'Symbol','.')
    end
    set(hAx(ii),'XTick',[],'YTick',[],'XLim',[0.7,2.5],'YLim',outcomeRange(ii,:));
    title(varNames{ii+21});
end
