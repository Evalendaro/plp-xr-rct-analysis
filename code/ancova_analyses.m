% ANCOVA

%sensitivity analysis
clear wt ii name_row_table diff_impr treat_effect p_val
clear SSQ LM_painLv ANCOVA_painLv LM_painLv_est LM_painLv_pVal ANCOVA_painLv_pVal bf10
for nn=1:nImputation
    LM_painLv{nn} = fitlm(tableOutcomesSI{nn},'delPRI ~ Treatment + ampLocation + NRSPLPv0 + PRIv0 ');
    ANCOVA_painLv{nn} = anova(LM_painLv{nn});
    LM_painLv_est(:,nn) = LM_painLv{nn}.Coefficients.Estimate;
    LM_painLv_pVal(:,nn) = LM_painLv{nn}.Coefficients.pValue;
    ANCOVA_painLv_pVal(:,nn) = double(ANCOVA_painLv{nn}.pValue);
    SSQ(:,nn)=ANCOVA_painLv{nn}.SumSq;
end



figure;
subplot(2,1,1);
histogram(LM_painLv_est(2,:),min(LM_painLv_est(2,:))-0.5:0.1:max(LM_painLv_est(2,:))+0.5);
title('PME/PMI improvement estimate')
subplot(2,1,2);
histogram(ANCOVA_painLv_pVal(1,:),0:0.025:1); %check this
title('PME/PMI improvement treatment p-value');
saveas(gcf,fullfile(Savefolder,'ANCOVA_sensitivity analysis'),'png')


for ii = 2:length(LM_painLv{1}.CoefficientNames)
    fprintf('Effect of %s: %f±%f (p = %f±%f)\n',LM_painLv{1}.CoefficientNames{ii},mean(LM_painLv_est(ii,:)),std(LM_painLv_est(ii,:)),mean(LM_painLv_pVal(ii,:)),std(LM_painLv_pVal(ii,:)))
    name_row_table(ii-1)=convertCharsToStrings(LM_painLv{1}.CoefficientNames{ii});
    diff_impr(ii-1)=strcat(num2str(round(mean(LM_painLv_est(ii,:)),2),'%05.2f'),"±",num2str(round(std(LM_painLv_est(ii,:)),2),'%05.2f'));
    p_val(ii-1)=strcat(num2str(round(mean(LM_painLv_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(LM_painLv_pVal(ii,:)),2),'%05.2f'));
end
ANCOVA_analyses1 = table(name_row_table',diff_impr',p_val',...
    'VariableNames',{'name_row_table','diff_impr','p_value'});

%%
clear wt ii name_row_table diff_impr treat_effect p_val

for ii = 1:length(LM_painLv{1}.PredictorNames)
    fprintf('Effect of %s:',LM_painLv{1}.PredictorNames{ii});
    etasquared= SSQ(ii,:)./sum(cat(1,[SSQ(ii,:);SSQ(end,:)]),1);
    fprintf('Partial eta squared %f±%f\n',mean(etasquared),std(etasquared));
    name_row_table(ii)=convertCharsToStrings(LM_painLv{1}.PredictorNames{ii});
    treat_effect(ii)=strcat(num2str(round(mean(etasquared),2),'%05.2f'),"±",num2str(round(std(etasquared),2),'%05.2f'));
    p_val(ii)=strcat(num2str(round(mean(ANCOVA_painLv_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_painLv_pVal(ii,:)),2),'%05.2f'));
end

ANCOVA_analyses2 = table(name_row_table',treat_effect',p_val',...
    'VariableNames',{'name_row_table','treat_effect','p-value'});
%clear wt ii name_row_table diff_impr treat_effect p_val




%%
% Second demographic model - time since amputation, time since onset of PLP
clear SSQ ANCOVA_time_est ANCOVA_time ANCOVA_time_pVal ANCOVA_test_pVal
for nn=1:nImputation
    ANCOVA_time{nn} = fitlm(tableOutcomesSI{nn},'delPRI ~ Treatment +PRIv0+  timePLP + Gender + ampReason ');
    ANCOVA_time_est(:,nn) = ANCOVA_time{nn}.Coefficients.Estimate;
    ANCOVA_time_pVal(:,nn) = ANCOVA_time{nn}.Coefficients.pValue;
    ANCOVA_test{nn} = anova(ANCOVA_time{nn});
    ANCOVA_test_pVal(:,nn) = double(ANCOVA_test{nn}.pValue);
    SSQ(:,nn)=ANCOVA_test{nn}.SumSq;
end

figure;
subplot(2,1,1);
histogram(ANCOVA_time_est(2,:),min(ANCOVA_time_est(2,:))-0.5:0.1:max(ANCOVA_time_est(2,:))+0.5);
title('PME/PMI improvement estimate')
subplot(2,1,2);
histogram(ANCOVA_test_pVal(1,:),0:0.025:1);
title('PME/PMI improvement p-value');
saveas(gcf,fullfile(Savefolder,'ANCOVA_demographic_model'),'png')

for ii = 2:length(ANCOVA_time{1}.CoefficientNames)
    fprintf('Effect of %s: %f±%f (p = %f±%f)\n',ANCOVA_time{1}.CoefficientNames{ii},mean(ANCOVA_time_est(ii,:)),std(ANCOVA_time_est(ii,:)),mean(ANCOVA_time_pVal(ii,:)),std(ANCOVA_time_pVal(ii,:)))
    name_row_table(ii-1)=convertCharsToStrings(ANCOVA_time{1}.CoefficientNames{ii});
    diff_impr(ii-1)=strcat(num2str(round(mean(ANCOVA_time_est(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_time_est(ii,:)),2),'%05.2f'));
    p_val(ii-1)=strcat(num2str(round(mean(ANCOVA_time_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_time_pVal(ii,:)),2),'%05.2f'));
end
ANCOVA_analyses3 = table(name_row_table',diff_impr',p_val',...
    'VariableNames',{'name_row_table','diff_impr','p_value'});
clear wt ii name_row_table diff_impr treat_effect p_val

for ii = 1:length(ANCOVA_time{1}.PredictorNames)
    fprintf('Effect of %s: %f±%f (p = %f±%f)\n',ANCOVA_time{1}.PredictorNames{ii},mean(ANCOVA_time_est(ii,:)),std(ANCOVA_time_est(ii,:)),mean(ANCOVA_time_pVal(ii,:)),std(ANCOVA_time_pVal(ii,:)))
    etasquared= SSQ(ii,:)./sum(cat(1,[SSQ(ii,:);SSQ(end,:)]),1);
    fprintf('Partial eta squared %f±%f\n',mean(etasquared),std(etasquared));
    name_row_table(ii)=convertCharsToStrings(ANCOVA_time{1}.PredictorNames{ii});
    treat_effect(ii)=strcat(num2str(round(mean(etasquared),2),'%05.2f'),"±",num2str(round(std(etasquared),2),'%05.2f'));
    p_val(ii)=strcat(num2str(round(mean(ANCOVA_test_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_test_pVal(ii,:)),2),'%05.2f'));
end

ANCOVA_analyses4= table(name_row_table',treat_effect',p_val',...
    'VariableNames',{'name_row_table','treat_effect','p-value'});
clear wt ii name_row_table diff_impr treat_effect p_val

%%
clear SSQ ANCOVA_time_est ANCOVA_time ANCOVA_time_pVal ANCOVA_test_pVal newtable 
clc
newtable = tableOutcomesSI;
% Third demographic model - time since amputation, time since onset of PLP,
for nn=1:nImputation
    EXPECTdelta=tableOutcomesSI{nn}.EXPECTv1mean-tableOutcomesSI{nn}.EXPECTv0mean;
    
    newtable{nn}.EXPECTdel=EXPECTdelta;

end
for nn=1:nImputation    
    ANCOVA_time{nn} = fitlm(newtable{nn},'delPRI ~ Treatment  + PRIv0 + Gender + PMv0 + ampLength +timePLP+ timeAmp+ ampReason + OATv15 + telescopingv0 + EXPECTdel');
    
    ANCOVA_time_est(:,nn) = ANCOVA_time{nn}.Coefficients.Estimate;
    ANCOVA_time_pVal(:,nn) = ANCOVA_time{nn}.Coefficients.pValue;
    ANCOVA_test{nn} = anova(ANCOVA_time{nn});
    ANCOVA_test_pVal(:,nn) = double(ANCOVA_test{nn}.pValue);
    SSQ(:,nn)=ANCOVA_test{nn}.SumSq;
end

figure;
subplot(2,1,1);
histogram(ANCOVA_time_est(2,:),min(ANCOVA_time_est(2,:))-0.5:0.1:max(ANCOVA_time_est(2,:))+0.5);
title('PME/PMI improvement estimate')
subplot(2,1,2);
histogram(ANCOVA_test_pVal(1,:),0:0.025:1);
title('PME/PMI improvement p-value');
saveas(gcf,fullfile(Savefolder,'ANCOVA_third_model'),'png')


for ii = 2:length(ANCOVA_time{1}.CoefficientNames)
    fprintf('Effect of %s: %f±%f (p = %f±%f)\n',ANCOVA_time{1}.CoefficientNames{ii},mean(ANCOVA_time_est(ii,:)),std(ANCOVA_time_est(ii,:)),mean(ANCOVA_time_pVal(ii,:)),std(ANCOVA_time_pVal(ii,:)))
    name_row_table(ii-1)=convertCharsToStrings(ANCOVA_time{1}.CoefficientNames{ii});
    diff_impr(ii-1)=strcat(num2str(round(mean(ANCOVA_time_est(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_time_est(ii,:)),2),'%05.2f'));
    p_val(ii-1)=strcat(num2str(round(mean(ANCOVA_time_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_time_pVal(ii,:)),2),'%05.2f'));
end
ANCOVA_analyses5 = table(name_row_table',diff_impr',p_val',...
    'VariableNames',{'name_row_table','diff_impr','p_value'});
clear wt ii name_row_table diff_impr treat_effect p_val

for ii = 1:length(ANCOVA_time{1}.PredictorNames)
    fprintf('Effect of %s',ANCOVA_time{1}.PredictorNames{ii});
    etasquared= SSQ(ii,:)./sum(cat(1,[SSQ(ii,:);SSQ(end,:)]),1);
    fprintf('Partial eta squared %f±%f\n',mean(etasquared),std(etasquared));
    name_row_table(ii)=convertCharsToStrings(ANCOVA_time{1}.PredictorNames{ii});
    treat_effect(ii)=strcat(num2str(round(mean(etasquared),2),'%05.2f'),"±",num2str(round(std(etasquared),2),'%05.2f'));
    p_val(ii)=strcat(num2str(round(mean(ANCOVA_test_pVal(ii,:)),2),'%05.2f'),"±",num2str(round(std(ANCOVA_test_pVal(ii,:)),2),'%05.2f'));
end


ANCOVA_analyses6 = table(name_row_table',treat_effect',p_val',...
    'VariableNames',{'name_row_table','treat_effect','p-value'});
clear wt ii name_row_table diff_impr treat_effect p_val