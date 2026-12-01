
sb=0;
% Subgroup Analysis
C = [175,141,195;127,191,123]/255;
%level of amputation
hFig = figure('Position',[200,200,1000,500]);
hAx = axes();
boxplot(hAx,[tableOutcomes.delPRI;NaN(2,1)],[tableOutcomes.ampLength,tableOutcomes.Treatment;categorical({'Transmetacarpal';'Transmetatarsal'}),categorical([0;1])],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor',...
    'GroupOrder',{'Transmetacarpal,0','Transmetacarpal,1','Transradial,0','Transradial,1','Transhumeral,0','Transhumeral,1',...
    'Transmetatarsal,0','Transmetatarsal,1','Transtibial,0','Transtibial,1','Transfemoral,0','Transfemoral,1'})
treat={'0','1'};
clear groups name_row minim maxim med interqr
groups= {'Transmetacarpal','Transradial','Transhumeral','Transmetatarsal','Transtibial','Transfemoral'};

for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        statement=tableOutcomes.delPRI(tableOutcomes.ampLength(logical(factorsFixed(:,3)))==groups{gg}& tableOutcomes.Treatment==treat{tt});
%         if ~isempty(tableOutcomes.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt}))
%             minim(sb) = min(tableOutcomes.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt}));
%             maxim(sb) = max(tableOutcomes.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt}));
%             median(sb) = median(tableOutcomes.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt}));
%             interqr(sb) = iqr(tableOutcomes.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt}));
%     end
        if ~isempty(statement)
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            minim(sb) = "nan";
            maxim(sb) = "nan";
            med(sb) = "nan";
            interqr(sb) = "nan";
        end
   
    end
end

subgroup_ampLength = table(name_row',med',interqr',minim',maxim',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max'});


%gender
sb=0;
hFig = figure('Position',[300,200,1000,500]);
hAx = axes();
boxplot(hAx,tableOutcomes.delPRI,[tableOutcomes.Gender,tableOutcomes.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor',...
    'GroupOrder',{'female,0','female,1','male,0','male,1'})

clear groups name_row minim maxim med interqr
groups= {'female','male'};

for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        
        statement=tableOutcomes.delPRI(tableOutcomes.Gender==groups{gg}& tableOutcomes.Treatment==treat{tt});
        
        
        if ~isempty(statement)
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            minim(sb) = "nan";
            maxim(sb) = "nan";
            med(sb) = "nan";
            interqr(sb) = "nan";
        end
    end
   
end
subgroup_Gender = table(name_row',med',interqr',minim',maxim',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max'});

%cause of amputation
sb=0;
hFig = figure('Position',[400,200,1000,500]);
hAx = axes();
boxplot(hAx,tableOutcomes.delPRI,[tableOutcomes.ampReason,tableOutcomes.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor',...
    'GroupOrder',{'Cancer,0','Cancer,1','Cardiovascular,0','Cardiovascular,1','Diabetes,0','Diabetes,1','Trauma,0','Trauma,1','Other,0','Other,1'})
clear groups name_row minim maxim med interqr
groups= {'Cancer','Cardiovascular','Diabetes','Trauma','Other'};


for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        
        statement= tableOutcomes.delPRI(tableOutcomes.ampReason==groups{gg}& tableOutcomes.Treatment==treat{tt});
         if ~isempty(statement)
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        else
            minim(sb) = "nan";
            maxim(sb) = "nan";
            med(sb) = "nan";
            interqr(sb) = "nan";
         end
    end
   
end

subgroup_ampReason = table(name_row',med',interqr',minim',maxim',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max'});

%center
sb=0;
hFig = figure('Position',[500,200,1000,500]);
hAx = axes();
boxplot(hAx,tableOutcomes.delPRI,[tableOutcomes.Center,tableOutcomes.Treatment],...
    'Notch','on','Colors',C,'Symbol','.','FactorGap',[5,0],'LabelVerbosity','minor')

clear groups name_row minim maxim med interqr
groups= {'NUI','OUH','RCS','SRA','SUH','UMG','UNB','URI'};

for tt=1:length(treat)
    sb=sb+1;
    if treat{tt}=='1'
        name_row(sb)=strcat(groups{gg}," ","PME");
    else
        name_row(sb)=strcat(groups{gg}," ","PMI");
    end

    statement = tableOutcomes.delPRI(tableOutcomes.Center==groups{gg}& tableOutcomes.Treatment==treat{tt});
    if ~isempty(statement)
        minim(sb) = min(statement);
        maxim(sb) = max(statement);
        med(sb) = nanmedian(statement);
        interqr(sb) = iqr(statement);
    else
        minim(sb) = "nan";
        maxim(sb) = "nan";
        med(sb) = "nan";
        interqr(sb) = "nan";
    end
end
subgroup_Center = table(name_row',med',interqr',minim',maxim',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max'});