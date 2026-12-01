tableOutcomesPP=tableOutcomes(logical(factorsFixed(:,3)),:);

sb=0;
% Subgroup Analysis
C = [175,141,195;127,191,123]/255;
%level of amputation
hFig = figure('Position',[200,200,1000,500]);
hAx = axes();
boxplot(hAx,[tableOutcomesPP.delPRI],[tableOutcomesPP.ampLength,tableOutcomesPP.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor',...
    'GroupOrder',{'Transradial,0','Transradial,1','Transhumeral,0','Transhumeral,1',...
    'Transtibial,0','Transtibial,1','Transfemoral,0','Transfemoral,1'})
saveas(gcf,fullfile(Savefolder,'Subgroup_amptLengthPP'),'png')
legend(findobj(gca,'Tag','Box'),'PME','PMI')
treat={'0','1'};
clear groups name_row minim maxim med interqr number
groups= {'Transradial','Transhumeral','Transtibial','Transfemoral'};

for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        statement=tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt});
%         if ~isempty(tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt}))
%             minim(sb) = min(tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt}));
%             maxim(sb) = max(tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt}));
%             median(sb) = median(tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt}));
%             interqr(sb) = iqr(tableOutcomesPP.delPRI(tableOutcomesPP.ampLength==groups{gg}& tableOutcomesPP.Treatment==treat{tt}));
%     end
        
        if ~isempty(statement)
            number(sb)=length(statement);
            
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;
        end
   
    end
end

subgroup_ampLength = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});


%gender
sb=0;
hFig = figure('Position',[300,200,1000,500]);
hAx = axes();
boxplot(hAx,tableOutcomesPP.delPRI,[tableOutcomesPP.Gender,tableOutcomesPP.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor',...
    'GroupOrder',{'female,0','female,1','male,0','male,1'})
saveas(gcf,fullfile(Savefolder,'Subgroup_GenderPP'),'png')
legend(findobj(gca,'Tag','Box'),'PME','PMI')
clear groups name_row minim maxim med interqr number
groups= {'female','male'};

for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        
        statement=tableOutcomesPP.delPRI(tableOutcomesPP.Gender==groups{gg}& tableOutcomesPP.Treatment==treat{tt});
        
        
        if ~isempty(statement)
            number(sb)=length(statement);
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;
        end
    end
   
end
subgroup_Gender = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});
%%
%cause of amputation
sb=0;
hFig = figure('Position',[400,200,1000,500]);
hAx = axes();
tableOutcomesPP_temp =tableOutcomesPP;
tableOutcomesPP_temp.ampReason(find(tableOutcomesPP.ampReason=='Diabetes'))='Cardiovascular';
%'Labels',{'Cancer PMI','Cancer PME','Cardiovasc./Diabet. PMI','Cardiovasc./Diabet. PME','Trauma PMI','TraumaPME','OtherPMI','OtherPME'},
boxplot(hAx,tableOutcomesPP_temp.delPRI,[tableOutcomesPP_temp.ampReason,tableOutcomesPP_temp.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'Labels',{'Cancer PMI','Cancer PME','Cardiovasc./Diabet. PMI','Cardiovasc./Diabet. PME','Trauma PMI','TraumaPME','OtherPMI','OtherPME'},'LabelVerbosity','minor',...
    'GroupOrder',{'Cancer,0','Cancer,1','Cardiovascular,0','Cardiovascular,1','Trauma,0','Trauma,1','Other,0','Other,1'})
saveas(gcf,fullfile(Savefolder,'Subgroup_ampReasonPP'),'png')
legend(findobj(gca,'Tag','Box'),'PME','PMI')
clear groups name_row minim maxim med interqr number
groups= {'Cancer','Cardiovascular','Trauma','Other'};


for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        
        statement= tableOutcomesPP_temp.delPRI(tableOutcomesPP_temp.ampReason==groups{gg}& tableOutcomesPP_temp.Treatment==treat{tt});

                
        if ~isempty(statement)
            number(sb)=length(statement); 
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;
         end
    end
   
end

subgroup_ampReason = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});
%%
%center
sb=0;
hFig = figure('Position',[500,200,1000,500]);
hAx = axes();
boxplot(hAx,tableOutcomesPP.delPRI,[tableOutcomesPP.Center,tableOutcomesPP.Treatment],...   
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','major')

saveas(gcf,fullfile(Savefolder,'Subgroup_CenterPP'),'png')
legend(findobj(gca,'Tag','Box'),'PME','PMI')
clear groups name_row minim maxim med interqr number
groups= {'NUI','OUH','RCS','RUB','SRA','SUH','UMG','UNB','URI'};
for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end

        statement = tableOutcomesPP.delPRI(tableOutcomesPP.Center==groups{gg}& tableOutcomesPP.Treatment==treat{tt});
     
        
        if ~isempty(statement)
            number(sb)=length(statement);
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;
        end
    end
end
subgroup_Center = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});