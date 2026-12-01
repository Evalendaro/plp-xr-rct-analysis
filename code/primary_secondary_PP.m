% Complementary secondary outcome variables, Per Protocol (baseline-->end, baseline-->follow-ups)
%Per Protocol = non-imputed data
wt=1;

% Complementary primary analysis - Per Protocol
PME_v0 = tableOutcomes.PRIv0(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)));
PMI_v0 = tableOutcomes.PRIv0(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)));
PME_vX = tableOutcomes.PRIv15(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)));
PMI_vX = tableOutcomes.PRIv15(~logical(factorsFixed(:,1))& logical(factorsFixed(:,3)));
PME_del =tableOutcomes.delPRI(logical(factorsFixed(:,1))& logical(factorsFixed(:,3)));
PMI_del =tableOutcomes.delPRI(~logical(factorsFixed(:,1))& logical(factorsFixed(:,3)));
cohensD_PME = computeCohen_d(PME_v0,PME_vX,'paired');
cohensD_PMI = computeCohen_d(PMI_v0,PMI_vX,'paired');

mu_PP_PME = mean(tableOutcomes.delPRI(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)))); %PME improvement
mu_PP_PMI = mean(tableOutcomes.delPRI(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,3))));  %PMI improvement
SD_PP_PME = std(tableOutcomes.delPRI(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)))); %PME improvement
SD_PP_PMI = std(tableOutcomes.delPRI(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,3))));  %PMI improvement
cohensD_groups= computeCohen_d(PME_del,PMI_del, 'independent');


mu_PP = mu_PP_PME - mu_PP_PMI;

nPMEusersPP = sum(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)));
nPMIusersPP = sum(~logical(factorsFixed(:,1)) & logical(factorsFixed(:,3)));

mu_PP_perm = zeros(1,nIter);
hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
for ii=1:nIter
    P = randperm(nPMEusersPP + nPMIusersPP); %permute data
    
    %separate data into two groups of same size as samples
    D = tableOutcomes.delPRI(logical(factorsFixed(:,3)));
    
    mu_PP_perm(ii) = mean(D(P(1:nPMEusersPP)))...
        -mean(D(P((nPMEusersPP+1):end))); %difference between permuted groups
    if ~mod(ii,100)
        waitbar(ii/nIter,hWait);
    end
end
close(hWait)

    
fprintf('PME improvement: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',...
    mu_PP_PME,SD_PP_PME,mu_PP_PME/mean(PME_v0)*100, cohensD_PME);
fprintf('PMI improvement: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',...
    mu_PP_PMI,SD_PP_PMI,mu_PP_PMI/mean(PMI_v0)*100, cohensD_PMI);
fprintf('Difference in improvement (ΔPME - ΔPRI): %f\n',mu_PP);
mu_PP_normPDF = fitdist(mu_PP_perm','normal');
mu_PP_pval = cdf(mu_PP_normPDF,-mu_PP_normPDF.mu-abs(mu_PP-mu_PP_normPDF.mu))*2;
fprintf('Cohen''s d: %f\n\n',cohensD_groups );
fprintf('p-value: %f ± %f\n\n',mean(mu_PP_pval),std(mu_PP_pval));

name_row_table(wt)="PRI change v0-v15";
meanPME(wt)=strcat(num2str(round(mu_PP_PME,2),'%05.2f'),"±",num2str(round(SD_PP_PME,2),'%05.2f'));
changePME(wt)=strcat(num2str(round(mu_PP_PME/mean(PME_v0)*100,1),'%05.1f'),"%");
treat_effectPME(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f')));
meanPMI(wt)=strcat(num2str(round(mu_PP_PMI,2),'%05.2f'),"±",num2str(round(SD_PP_PMI,2),'%05.2f'));
changePMI(wt)=strcat(num2str(round(mu_PP_PMI/mean(PMI_v0)*100,1),'%05.1f'),"%");
treat_effectPMI(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f')));
diff_impr(wt)=strcat(convertCharsToStrings(num2str(round(mu_PP,2),'%05.2f')));
treat_effect(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f')));

%%

% nIter = 1E4;
wt=2;
% Patients' Global Impression of Changes at visit 15 (Mantel-Haenszel chi square test)

% Per protocol
mu_PP = mean(table2array(tableOutcomes(logical(factorsFixed(:,1)),'PGIC')),'omitnan')...
    - mean(table2array(tableOutcomes(~logical(factorsFixed(:,1)),'PGIC')),'omitnan'); %difference in improvement between PME and PMI
mu_PP_PME=mean(table2array(tableOutcomes(logical(factorsFixed(:,1)),'PGIC')),'omitnan');
mu_PP_PMI=mean(table2array(tableOutcomes(~logical(factorsFixed(:,1)),'PGIC')),'omitnan');
SD_PP_PME=std(table2array(tableOutcomes(logical(factorsFixed(:,1)),'PGIC')),'omitnan');
SD_PP_PMI=std(table2array(tableOutcomes(~logical(factorsFixed(:,1)),'PGIC')),'omitnan');

idxPP = and(presentData(:,find(matches(varNames,'PGIC'))-1), tableOutcomes.PP =='1');
nn = [sum(idxPP & factorsFixed(:,1)),sum(idxPP & ~factorsFixed(:,1))];
[mu_PP_pval,Q] = chi2mh([double(table2array(tableOutcomes(idxPP,'Treatment'))),table2array(tableOutcomes(idxPP,'PGIC'))]);

V = sqrt(Q/(nUsers*(2-1)));

fprintf('Difference in PGIC (PME - PRI): %f\n',mu_PP);
fprintf('Cramér''s V: %f\n',V);
fprintf('p-value: %f\n\n',mu_PP_pval);
name_row_table(wt)="PGIC change v15";
meanPME(wt)=strcat(num2str(mu_PP_PME,'%05.2f'),"±",num2str(SD_PP_PME,'%05.2f'));
meanPMI(wt)=strcat(num2str(mu_PP_PMI,'%05.2f'),"±",num2str(SD_PP_PMI,'%05.2f'));
changePME(wt)="nan";
changePMI(wt)="nan";
treat_effectPME(wt)="nan";
treat_effectPMI(wt)="nan";

diff_impr(wt)=convertCharsToStrings(num2str(mu_PP,'%05.2f'));
treat_effect(wt)=num2str(V,'%05.2f');

%%

%PRI change between baseline and follow-up timepoints (1,3,6 months)
conds = {'PRIFU1','PRIFU3','PRIFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_PP_perm = zeros(1,nIter);
    
    idPP = presentData(:,find(matches(varNames,conds{cc}))-1) & presentData(:,find(matches(varNames,'PRIv0'))-1);
    idxPP = and(idPP, tableOutcomes.PP =='1');
    nn = [sum(idxPP & factorsFixed(:,1)),sum(idxPP & ~factorsFixed(:,1))];
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    % Per protocol
    PME_v0 = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'PRIv0'));
    PMI_v0 = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'PRIv0'));
    PME_vX = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    PMI_vX = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    cohensD_PME = computeCohen_d(PME_v0,PME_vX,'paired');
    cohensD_PMI = computeCohen_d(PMI_v0,PMI_vX,'paired');
    PME_del = PME_v0 - PME_vX;
    PMI_del = PMI_v0 - PMI_vX;
    cohensD_groups= computeCohen_d(PME_del,PMI_del, 'independent');
    mu_v0_PME  = mean(table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'PRIv0')));
    mu_v0_PMI  = mean(table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'PRIv0')));
    mu_PP_PME = mean(PME_del); %PME improvement
    mu_PP_PMI = mean(PMI_del);  %PMI improvement
    SD_PP_PME = std(PME_del); %PME improvement
    SD_PP_PMI = std(PMI_del);  %PMI improvement
    
    mu_PP = mu_PP_PME - mu_PP_PMI;

    for jj=1:nIter
        P = find(idxPP);
        P = P(randperm(nn(1) + nn(2))); %permute data

        %separate data into two groups of same size as samples
        permPME = tableOutcomes.(conds{cc})(P(1:nn(1)))-tableOutcomes.PRIv0(P(1:nn(1)));
        permPMI = tableOutcomes.(conds{cc})(P((nn(1)+1):end))-tableOutcomes.PRIv0(P((nn(1)+1):end));

        mu_PP_perm(jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
        if ~mod(jj,100)
            waitbar(jj/nIter,hWait);
        end
    end

    %fit data to normal distribution
    mu_PP_normPDF = fitdist(mu_PP_perm','normal');
    mu_PP_pval = cdf(mu_PP_normPDF,mu_PP_normPDF.mu-abs(mu_PP-mu_PP_normPDF.mu))*2;

    close(hWait)

    fprintf('ΔPME %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PME,SD_PP_PME,mu_PP_PME/mean(PME_v0)*100,cohensD_PME);
    fprintf('ΔPMI %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PMI,SD_PP_PMI,mu_PP_PMI/mean(PMI_v0)*100,cohensD_PMI);
    fprintf('Difference in %s (PME - PRI): %f\n',conds{cc},mu_PP);
    fprintf('Cohen''s d: %f\n',cohensD_groups);
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f \n',conds{cc},mu_PP_normPDF.mu,mu_PP_normPDF.sigma);
    fprintf('p-value: %f\n\n',mu_PP_pval);
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");

    meanPME(wt)=strcat(num2str(round(mu_PP_PME,2),'%05.2f'),"±",num2str(round(SD_PP_PME,2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mu_PP_PME/mean(PME_v0)*100,1),'%05.1f'),"%");
    treat_effectPME(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f')));
    meanPMI(wt)=strcat(num2str(round(mu_PP_PMI,2),'%05.2f'),"±",num2str(round(SD_PP_PMI,2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mu_PP_PMI/mean(PMI_v0)*100,1),'%05.1f'),"%");
    treat_effectPMI(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f')));
    diff_impr(wt)=strcat(convertCharsToStrings(num2str(round(mu_PP,2),'%05.2f')));
    treat_effect(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f')));

end
%%
%QPLP: Weighted Pain Distribution Index
conds = {'QPLPv15','QPLPFU1','QPLPFU3','QPLPFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_PP_perm = zeros(1,nIter);
    idPP = presentData(:,find(matches(varNames,conds{cc}))-1) & presentData(:,find(matches(varNames,'QPLPv0'))-1);
    idxPP = and(idPP, tableOutcomes.PP =='1');
    
    nn = [sum(idxPP & factorsFixed(:,1)),sum(idxPP & ~factorsFixed(:,1))];
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    % Per protocol
    PME_v0 = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'QPLPv0'));
    PMI_v0 = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'QPLPv0'));
    PME_vX = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    PMI_vX = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    cohensD_PME = computeCohen_d(PME_v0,PME_vX,'paired');
    cohensD_PMI = computeCohen_d(PMI_v0,PMI_vX,'paired');
    PME_del = PME_v0 - PME_vX;
    PMI_del = PMI_v0 - PMI_vX;
    cohensD_groups= computeCohen_d(PME_del,PMI_del, 'independent');
    
    mu_v0_PME  = mean(table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'QPLPv0')));
    mu_v0_PMI  = mean(table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'QPLPv0')));
    mu_PP_PME = mean(PME_del);
    mu_PP_PMI = mean(PMI_del);
    SD_PP_PME = std(PME_del);
    SD_PP_PMI = std(PMI_del);

    mu_PP = mu_PP_PME - mu_PP_PMI;

    for jj=1:nIter
        P = find(idxPP);
        P = P(randperm(nn(1) + nn(2))); %permute data

        %separate data into two groups of same size as samples
        permPME = tableOutcomes.(conds{cc})(P(1:nn(1)))-tableOutcomes.PRIv0(P(1:nn(1)));
        permPMI = tableOutcomes.(conds{cc})(P((nn(1)+1):end))-tableOutcomes.PRIv0(P((nn(1)+1):end));

        mu_PP_perm(jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
        if ~mod(jj,100)
            waitbar(jj/nIter,hWait);
        end
    end

    %fit data to normal distribution
    mu_PP_normPDF = fitdist(mu_PP_perm','normal');
    mu_PP_pval = cdf(mu_PP_normPDF,mu_PP_normPDF.mu-abs(mu_PP-mu_PP_normPDF.mu))*2;

    close(hWait)

    fprintf('ΔPME %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PME,SD_PP_PME,mu_PP_PME/mean(PME_v0)*100,cohensD_PME);
    fprintf('ΔPMI %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PMI,SD_PP_PMI,mu_PP_PMI/mean(PMI_v0)*100,cohensD_PMI);
    fprintf('Difference in %s (PME - PRI): %f\n',conds{cc},mu_PP);
    fprintf('Cohen''s d: %f\n',cohensD_groups);
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f \n',conds{cc},mu_PP_normPDF.mu,mu_PP_normPDF.sigma);
    fprintf('p-value: %f\n\n',mu_PP_pval);
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    
    meanPME(wt)=strcat(num2str(round(mu_PP_PME,2),'%05.2f'),"±",num2str(round(SD_PP_PME,2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mu_PP_PME/mean(PME_v0)*100,1),'%05.1f'),"%");
    treat_effectPME(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f')));
    meanPMI(wt)=strcat(num2str(round(mu_PP_PMI,2),'%05.2f'),"±",num2str(round(SD_PP_PMI,2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mu_PP_PMI/mean(PMI_v0)*100,1),'%05.1f'),"%");
    treat_effectPMI(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f')));
    diff_impr(wt)=strcat(convertCharsToStrings(num2str(round(mu_PP,2),'%05.2f')));
    treat_effect(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f')));
end


%%
%QPLP: PLP NRS
conds = {'NRSPLPv15','NRSPLPFU1','NRSPLPFU3','NRSPLPFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_PP_perm = zeros(1,nIter);
    idPP = presentData(:,find(matches(varNames,conds{cc}))-1) & presentData(:,find(matches(varNames,'NRSPLPv0'))-1);
    idxPP = and(idPP, tableOutcomes.PP =='1');
    nn = [sum(idxPP & factorsFixed(:,1)),sum(idxPP & ~factorsFixed(:,1))];
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    % Per protocol
    PME_v0 = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'NRSPLPv0'));
    PMI_v0 = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'NRSPLPv0'));
    PME_vX = table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    PMI_vX = table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,conds{cc}));
    cohensD_PME = computeCohen_d(PME_v0,PME_vX,'paired');
    cohensD_PMI = computeCohen_d(PMI_v0,PMI_vX,'paired');
    PME_del = PME_v0 - PME_vX;
    PMI_del = PMI_v0 - PMI_vX;
    cohensD_groups= computeCohen_d(PME_del,PMI_del, 'independent');
    
    
    mu_v0_PME  = mean(table2array(tableOutcomes(logical(factorsFixed(:,1)) & idxPP,'NRSPLPv0')));
    mu_v0_PMI  = mean(table2array(tableOutcomes(~logical(factorsFixed(:,1)) & idxPP,'NRSPLPv0')));
    mu_PP_PME = mean(PME_del);
    mu_PP_PMI = mean(PMI_del);
    SD_PP_PME = std(PME_del);
    SD_PP_PMI = std(PMI_del);
    
    mu_PP = mu_PP_PME - mu_PP_PMI;

    for jj=1:nIter
        P = find(idxPP);
        P = P(randperm(nn(1) + nn(2))); %permute data

        %separate data into two groups of same size as samples
        permPME = tableOutcomes.(conds{cc})(P(1:nn(1)))-tableOutcomes.PRIv0(P(1:nn(1)));
        permPMI = tableOutcomes.(conds{cc})(P((nn(1)+1):end))-tableOutcomes.PRIv0(P((nn(1)+1):end));

        mu_PP_perm(jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
        if ~mod(jj,100)
            waitbar(jj/nIter,hWait);
        end
    end

    %fit data to normal distribution
    mu_PP_normPDF = fitdist(mu_PP_perm','normal');
    mu_PP_pval = cdf(mu_PP_normPDF,mu_PP_normPDF.mu-abs(mu_PP-mu_PP_normPDF.mu))*2;

    close(hWait)

    fprintf('ΔPME %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PME,SD_PP_PME,mu_PP_PME/mean(PME_v0)*100,cohensD_PME);
    fprintf('ΔPMI %s: %f ± %f \t %f %% (percent improvemnt)\t %f (Cohen''s d)\n',conds{cc},mu_PP_PMI,SD_PP_PMI,mu_PP_PMI/mean(PMI_v0)*100,cohensD_PMI);
    fprintf('Difference in %s (PME - PRI): %f\n',conds{cc},mu_PP);
    fprintf('Cohen''s d: %f\n',cohensD_groups);
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f \n',conds{cc},mu_PP_normPDF.mu,mu_PP_normPDF.sigma);
    fprintf('p-value: %f\n\n',mu_PP_pval);
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(round(mu_PP_PME,2),'%05.2f'),"±",num2str(round(SD_PP_PME,2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mu_PP_PME/mean(PME_v0)*100,1),'%05.1f'),"%");
    treat_effectPME(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PME,2),'%05.2f')));
    meanPMI(wt)=strcat(num2str(round(mu_PP_PMI,2),'%05.2f'),"±",num2str(round(SD_PP_PMI,2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mu_PP_PMI/mean(PMI_v0)*100,1),'%05.1f'),"%");
    treat_effectPMI(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_PMI,2),'%05.2f')));
    diff_impr(wt)=strcat(convertCharsToStrings(num2str(round(mu_PP,2),'%05.2f')));
    treat_effect(wt)=strcat(convertCharsToStrings(num2str(round(cohensD_groups,2),'%05.2f')));
end
%%
PP_Prim_Sec = table(name_row_table',meanPME',changePME',treat_effectPME',meanPMI',changePMI',treat_effectPMI',diff_impr',treat_effect',...
    'VariableNames',{'name_row_table','meanPME','changePME','treat_effectPME','meanPMI','changePMI', 'treat_effectPMI','diff_impr','treat_effect'});



