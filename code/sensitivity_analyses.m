clear wt name_row_table meanPME changePME meansdPME treat_effectPME meanPMI changePMI meansdPMI treat_effectPMI diff_impr treat_effect p_val
wt=1;
% Sensitivity analysis - LOCF imputation
PRIidx = [find(strcmp(varNames,'PRIv0')),find(strcmp(varNames,'PRIv15'))];
%Last Observation Carried Forward imputation
tableOutcomesLOCF = tableOutcomes(:,1:(PRIidx(2)+5));

for ii=1:size(tableOutcomesLOCF,1) %LOCF
    idx = find(isnan(table2array(tableOutcomesLOCF(ii,PRIidx(1):PRIidx(2)))),1,'first');
    if ~isempty(idx)
        tableOutcomesLOCF(ii,(PRIidx(1)+idx-1):PRIidx(2)) = tableOutcomesLOCF(ii,PRIidx(1)+idx-2);
    end
end

%total PRI improvement from baseline to final session
tableOutcomesLOCF.delPRI = tableOutcomesLOCF.PRIv0 - tableOutcomesLOCF.PRIv15;
tableOutcomesLOCF.sigPRI = tableOutcomesLOCF.delPRI >= tableOutcomesLOCF.PRIv0*sigImprove;

%Intent to Treat
mu_ITT_LOCF_PME = mean(tableOutcomesLOCF.delPRI(logical(factorsFixed(:,1)))); %PME improvement
mu_ITT_LOCF_PMI = mean(tableOutcomesLOCF.delPRI(~logical(factorsFixed(:,1))));  %PMI improvement
SD_ITT_LOCF_PME = std(tableOutcomesLOCF.delPRI(logical(factorsFixed(:,1)))); %PME improvement
SD_ITT_LOCF_PMI = std(tableOutcomesLOCF.delPRI(~logical(factorsFixed(:,1))));  %PMI improvement
mu_ITT_LOCF = mu_ITT_LOCF_PME - mu_ITT_LOCF_PMI;
PME_v0  = tableOutcomesLOCF.PRIv0(logical(factorsFixed(:,1)));
PMI_v0  = tableOutcomesLOCF.PRIv0(~logical(factorsFixed(:,1)));
mu_v0_PME=mean(PME_v0);
mu_v0_PMI=mean(PMI_v0);
PME_v15 = tableOutcomesLOCF.PRIv15(logical(factorsFixed(:,1)));
PMI_v15 = tableOutcomesLOCF.PRIv15(~logical(factorsFixed(:,1)));
cohensD_PME = computeCohen_d(PME_v0,PME_v15,'paired');
cohensD_PMI = computeCohen_d(PMI_v0,PMI_v15,'paired');
cohensD_groups= computeCohen_d(tableOutcomesLOCF.delPRI(logical(factorsFixed(:,1))),tableOutcomesLOCF.delPRI(~logical(factorsFixed(:,1))), 'independent');


for ii=1:nIter
    P = randperm(nPMEusers + nPMIusers); %permute data

    %separate data into two groups of same size as samples, calculate difference between permuted groups
    mu_ITT_LOCF_perm(ii) = mean(tableOutcomesLOCF.delPRI(P(1:nPMEusers)))... %PME improvement
        - mean(tableOutcomesLOCF.delPRI(P((nPMEusers+1):end))); %PMI improvement
end

fprintf('PME improvement: %f ± %f\t %f (Cohen''s d)\n',...
    mu_ITT_LOCF_PME,SD_ITT_LOCF_PME,cohensD_PME);
fprintf('PMI improvement: %f ± %f\t %f (Cohen''s d)\n',...
    mu_ITT_LOCF_PMI,SD_ITT_LOCF_PMI,cohensD_PMI);
fprintf('Difference in improvement (ΔPME - ΔPRI): %f\n',mu_ITT_LOCF);

%fit data to normal distribution
mu_ITT_LOCF_normPDF = fitdist(mu_ITT_LOCF_perm','normal');
% mu_ITT_LOCF_CI = [mu_ITT_LOCF-mu_ITT_LOCF_normPDF.sigma/sqrt(nUsers)*z,mu_ITT_LOCF+mu_ITT_LOCF_normPDF.sigma/sqrt(nUsers)*z]
mu_ITT_LOCF_pval = cdf(mu_ITT_LOCF_normPDF,mu_ITT_LOCF_normPDF.mu-abs(mu_ITT_LOCF-mu_ITT_LOCF_normPDF.mu))*2;
fprintf('Cohen''s d: %f\n\n',cohensD_groups);

hFig = figure('Position',[200,20,800,600]);
hAx = axes('Parent',hFig);
hHist = histogram(hAx,mu_ITT_LOCF_perm,-10:0.5:10);
hLine = line(hAx,[mu_ITT_LOCF,mu_ITT_LOCF],[-nIter,nIter],'Color','k','LineWidth',2);
set(hAx,'XLim',[-10,10],'YLim',[0,1.05*max(hHist.BinCounts)],'YTick',[]);
title(sprintf('PRI Improvement (ITT group): p=%0.3f',mu_ITT_LOCF_pval));
xlabel('\Delta score')

name_row_table(wt)="LOCF v0-v15 change";
meanPME(wt)=strcat(num2str(round(mu_ITT_LOCF_PME,2),'%05.2f'),"±",num2str(round(SD_ITT_LOCF_PME,2),'%05.2f'));
meanPMI(wt)=strcat(num2str(round(mu_ITT_LOCF_PMI,2),'%05.2f'),"±",num2str(round(SD_ITT_LOCF_PMI,2),'%05.2f'));
changePME(wt)=strcat(num2str(round(mu_ITT_LOCF_PME/mu_v0_PME*100,1),'%05.1f'),"%");
changePMI(wt)=strcat(num2str(round(mu_ITT_LOCF_PMI/mu_v0_PMI*100,1),'%05.1f'),"%");
treat_effectPME(wt)=convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f'));
treat_effectPMI(wt)=convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f'));
diff_impr(wt)=convertCharsToStrings(num2str(mu_ITT_LOCF,'%05.2f'));
treat_effect(wt)=convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f'));
p_val(wt)=convertCharsToStrings(num2str(round(mu_ITT_LOCF_pval,2),'%05.2f'));
%%
% Sensitivity analysis - Full Analysis Set
%FAS
wt=2;
mu_FAS_PME = mean(tableOutcomes.delPRI(logical(factorsFixed(:,1)) & logical(factorsFixed(:,2)))); %PME improvement
mu_FAS_PMI = mean(tableOutcomes.delPRI(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,2))));  %PMI improvement
SD_FAS_PME = std(tableOutcomes.delPRI(logical(factorsFixed(:,1)) & logical(factorsFixed(:,2)))); %PME improvement
SD_FAS_PMI = std(tableOutcomes.delPRI(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,2))));  %PMI improvement
mu_FAS = mu_FAS_PME - mu_FAS_PMI;

mu_v0_PME =mean(tableOutcomes.PRIv0(logical(factorsFixed(:,2))& logical(factorsFixed(:,2))));
mu_v0_PMI =mean(tableOutcomes.PRIv0(~logical(factorsFixed(:,2))& logical(factorsFixed(:,2))));
PME_v0  = tableOutcomes.PRIv0(logical(factorsFixed(:,1))& logical(factorsFixed(:,2)));
PMI_v0  = tableOutcomes.PRIv0(~logical(factorsFixed(:,1))& logical(factorsFixed(:,2)));

mu_v0_PME=mean(PME_v0);
mu_v0_PMI=mean(PMI_v0);
PME_v15 = tableOutcomes.PRIv15(logical(factorsFixed(:,1))& logical(factorsFixed(:,2)));
PMI_v15 = tableOutcomes.PRIv15(~logical(factorsFixed(:,1))& logical(factorsFixed(:,2)));
cohensD_PME = computeCohen_d(PME_v0,PME_v15,'paired');
cohensD_PMI = computeCohen_d(PMI_v0,PMI_v15,'paired');
cohensD_groups= computeCohen_d(tableOutcomes.delPRI(logical(factorsFixed(:,1))& logical(factorsFixed(:,2))),tableOutcomes.delPRI(~logical(factorsFixed(:,1))& logical(factorsFixed(:,2))), 'independent');
nPMEusersFAS = sum(logical(factorsFixed(:,1)) & logical(factorsFixed(:,2)));
nPMIusersFAS = sum(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,2)));

mu_FAS_perm = zeros(1,nIter);
hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
for ii=1:nIter
    P = randperm(nPMEusersFAS + nPMIusersFAS); %permute data
    
    %separate data into two groups of same size as samples
    D = tableOutcomes.delPRI(logical(factorsFixed(:,2)));
    
    mu_FAS_perm(ii) = mean(D(P(1:nPMEusersFAS)))...
        -mean(D(P((nPMEusersFAS+1):end))); %difference between permuted groups
    if ~mod(ii,100)
        waitbar(ii/nIter,hWait);
    end
end
close(hWait)

fprintf('PME improvement: %f ± %f\t %f (Cohen''s d)\n',...
    mu_FAS_PME,SD_FAS_PME,cohensD_PME);
fprintf('PMI improvement: %f ± %f\t %f (Cohen''s d)\n',...
    mu_FAS_PMI,SD_FAS_PMI,cohensD_PMI);
fprintf('Difference in improvement (ΔPME - ΔPRI): %f\n',mu_FAS);

mu_FAS_normPDF = fitdist(mu_FAS_perm','normal');
mu_FAS_pval = cdf(mu_FAS_normPDF,-mu_FAS_normPDF.mu-abs(mu_FAS-mu_FAS_normPDF.mu))*2;
fprintf('Cohen''s d: %f\n\n',cohensD_groups);

%plot results
hFig = figure('Position',[200,20,800,600]);
hAx = axes('Parent',hFig);
hHist = histogram(hAx,mu_FAS_perm,-10:0.5:10);
hLine = line(hAx,[mu_FAS,mu_FAS],[-nIter,nIter],'Color','k','LineWidth',2);
set(hAx,'XLim',[-10,10],'YLim',[0,1.05*max(hHist.BinCounts)],'YTick',[]);
title(sprintf('PRI Improvement (FAS group): p=%0.3f',mu_FAS_pval));
xlabel('\Delta score')

name_row_table(wt)="FAS v0-v15 change";
meanPME(wt)=strcat(num2str(round(mu_FAS_PME,2),'%05.2f'),"±",num2str(round(SD_FAS_PME,2),'%05.2f'));
meanPMI(wt)=strcat(num2str(round(mu_FAS_PMI,2),'%05.2f'),"±",num2str(round(SD_FAS_PMI,2),'%05.2f'));
changePME(wt)=strcat(num2str(round(mu_FAS_PME/mu_v0_PME*100,1),'%05.1f'),"%");
changePMI(wt)=strcat(num2str(round(mu_FAS_PMI/mu_v0_PMI*100,1),'%05.1f'),"%");
treat_effectPME(wt)=convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f'));
treat_effectPMI(wt)=convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f'));
diff_impr(wt)=convertCharsToStrings(num2str(round(mu_FAS,2),'%05.2f'));
treat_effect(wt)=convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f'));
p_val(wt)=convertCharsToStrings(num2str(round(mu_FAS_pval,2),'%05.2f'));
clear wt
sens_analyses = table(name_row_table',meanPME',changePME',treat_effectPME',meanPMI',changePMI',treat_effectPMI',diff_impr',treat_effect',p_val',...
    'VariableNames',{'name_row_table','meanPME','changePME','treat_effectPME','meanPMI','changePMI','treat_effectPMI','diff_impr','treat_effect','p-value'});

clear wt name_row_table meanPME changePME meansdPME treat_effectPME meanPMI changePMI meansdPMI treat_effectPMI diff_impr treat_effect p_val
F = findall(0,'type','figure','tag','TMWWaitbar');
delete(F)