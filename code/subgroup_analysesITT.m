%% PRI improvement for amputation level


fig_title='PRI improvement for amputation level';
file_name ='Subgroup_amptLengthITT';
print_subgroup_plots( tableOutcomes,tableOutcomesSI,tableOutcomes.ampLength,Savefolder,fig_title,file_name)

sb=0;
treat={'0','1'};
clear groups name_row minim maxim med interqr statement number
groups= {'Transmetacarpal','Transradial','Transhumeral','Transmetatarsal','Transtibial','Transfemoral'};

for gg= 1:length(groups)
    for tt=1:length(treat)
        sb=sb+1;
        if treat{tt}=='1'
            name_row(sb)=strcat(groups{gg}," ","PME");
        else
            name_row(sb)=strcat(groups{gg}," ","PMI");
        end
        for nn=1:nImputation 
            stat=tableOutcomesSI{nn}.delPRI(tableOutcomes.ampLength==groups{gg}& tableOutcomes.Treatment==treat{tt});
            if ~isempty(stat)
                statem(nn,:)=stat;
            else
                statem(nn,:)=NaN;
            end
        end
        statement = mean(statem,1);
        clear statem stat
      
        if isempty(statement)||sum(isnan(statement))~=0
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;

        else
            number(sb)=length(statement);
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);

        end
        clear statement
    end
end

subgroup_ampLength = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});

%

% gender
sb = 0;
fig_title='PRI improvement for gender';
file_name ='Subgroup_genderITT';
print_subgroup_plots(tableOutcomes,tableOutcomesSI,tableOutcomes.Gender,Savefolder,fig_title,file_name)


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
        for nn=1:nImputation
            stat=tableOutcomesSI{nn}.delPRI(tableOutcomes.Gender==groups{gg}& tableOutcomes.Treatment==treat{tt});
            if ~isempty(stat)
                statem(nn,:)=stat;
            else
                statem(nn,:)=NaN;
            end
        end
        
        statement = mean(statem,1);
        clear statem stat       
        number(sb)=length(statement);
        
        if isempty(statement)||sum(isnan(statement))~=0
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;

        else
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        
        end
        clear statement
    end
   
end
subgroup_Gender  =table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});
% cause of amputation

sb = 0;
treat={'0','1'};

tableOutcomes_temp =tableOutcomes;
tableOutcomes_temp.ampReason(16)='Other';
tableOutcomes_temp.ampReason(find(tableOutcomes.ampReason=='Diabetes'))='Cardiovascular';

fig_title='PRI improvement for cause of amputation';
file_name ='Subgroup_ampReasonITT';
print_subgroup_plots(tableOutcomes_temp,tableOutcomesSI,tableOutcomes_temp.ampReason,Savefolder,fig_title,file_name)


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
        for nn=1:nImputation
            stat=tableOutcomesSI{nn}.delPRI(tableOutcomes_temp.ampReason==groups{gg}& tableOutcomes_temp.Treatment==treat{tt});
            if ~isempty(stat)
                statem(nn,:)=stat;
            else
                statem(nn,:)=NaN;
            end
        end
        statement = mean(statem,1);
        clear statem stat
        number(sb)=length(statement);
       
        if isempty(statement)||sum(isnan(statement))~=0
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;

        else
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        
        end
         clear statement
    end
   
end

subgroup_ampReason =table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});
% center

sb = 0;
fig_title='PRI improvement for center';
file_name ='Subgroup_centerITT';
print_subgroup_plots(tableOutcomes,tableOutcomesSI,tableOutcomes.Center,Savefolder,fig_title,file_name)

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
        for nn=1:nImputation
            stat=tableOutcomesSI{nn}.delPRI(tableOutcomes.Center==groups{gg}& tableOutcomes.Treatment==treat{tt});
            if ~isempty(stat)
                statem(nn,:)=stat;
            else
                statem(nn,:)=NaN;
            end
        end
        statement = mean(statem,1);
        clear statem stat
        number(sb)=length(statement);

        if isempty(statement)||sum(isnan(statement))~=0
            number(sb)=0;
            minim(sb) = NaN;
            maxim(sb) = NaN;
            med(sb) = NaN;
            interqr(sb) = NaN;

        else
            minim(sb) = min(statement);
            maxim(sb) = max(statement);
            med(sb) = nanmedian(statement);
            interqr(sb) = iqr(statement);
        
        end
        clear statement
    end
end
subgroup_Center =table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});