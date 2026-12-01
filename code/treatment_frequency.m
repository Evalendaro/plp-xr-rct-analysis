% PRI improvement for treatment frequency
fig_title='PRI improvement for treatment frequency';
file_name ='Subgroup_treatFreqITT';
%print_subgroup_plots_review( tableOutcomes,tableOutcomesSI,tableOutcomes.treatFreq,Savefolder,fig_title,file_name)
print_subgroup_box_review2( tableOutcomes,tableOutcomesSI,tableOutcomes.treatFreq,Savefolder,fig_title,file_name)


clear groups name_row minim maxim med interqr statement number
groups= {'once','twice','five'};

for gg= 1:length(groups)
    name_row(gg)=string(groups{gg});


    for nn=1:nImputation 
        stat=tableOutcomesSI{nn}.delPRI(tableOutcomes.treatFreq==groups{gg});
        if ~isempty(stat)
            statem(nn,:)=stat;
        else
            statem(nn,:)=NaN;
        end
    end
    statement = mean(statem,1);
    clear statem stat
  
    if isempty(statement)||sum(isnan(statement))~=0
        number(gg)=0;
        minim(gg) = NaN;
        maxim(gg) = NaN;
        med(gg) = NaN;
        interqr(gg) = NaN;

    else
        number(gg)=length(statement);
        minim(gg) = min(statement);
        maxim(gg) = max(statement);
        med(gg) = nanmedian(statement);
        interqr(gg) = iqr(statement);

    end
    clear statement
    
end

subgroup_treatFreq2 = table(name_row',med',interqr',minim',maxim',number',...
    'VariableNames',{'Subgroup','Median','IQR','Min','Max','# participants'});
