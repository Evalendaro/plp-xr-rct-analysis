
wt=1;
mu_ITT_perm = zeros(nImputation,nIter);

hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
for nn=1:nImputation
    
    
    %Intent to Treat
    PME_v0  = tableOutcomesSI{nn}.PRIv0(logical(factorsFixed(:,1)));
    PMI_v0  = tableOutcomesSI{nn}.PRIv0(~logical(factorsFixed(:,1)));
    PME_v15 = tableOutcomesSI{nn}.PRIv15(logical(factorsFixed(:,1)));
    PMI_v15 = tableOutcomesSI{nn}.PRIv15(~logical(factorsFixed(:,1)));
    cohensD_PME(nn) = computeCohen_d(PME_v0,PME_v15,'paired');
    cohensD_PMI(nn) = computeCohen_d(PMI_v0,PMI_v15,'paired');
    mu_v0_PME(nn)  = mean(PME_v0);
    mu_v0_PMI(nn)  = mean(PMI_v0);
    mu_PME(nn) = mean(tableOutcomesSI{nn}.delPRI(logical(factorsFixed(:,1)))); %PME improvement
    mu_PMI(nn) = mean(tableOutcomesSI{nn}.delPRI(~logical(factorsFixed(:,1))));  %PMI improvement
    SD_PME(nn) = std(tableOutcomesSI{nn}.delPRI(logical(factorsFixed(:,1)))); %PME improvement
    SD_PMI(nn) = std(tableOutcomesSI{nn}.delPRI(~logical(factorsFixed(:,1))));  %PMI improvement
    cohensD_groups(nn)= computeCohen_d(tableOutcomesSI{nn}.delPRI(logical(factorsFixed(:,1))),tableOutcomesSI{nn}.delPRI(~logical(factorsFixed(:,1))), 'independent');
    mu_ITT(nn) = mu_PME(nn) - mu_PMI(nn); %difference in improvement

    for ii=1:nIter
        P = randperm(nPMEusers + nPMIusers); %permute data

        %separate data into two groups of same size as samples, calculate difference between permuted groups
        mu_ITT_perm(nn,ii) = mean(tableOutcomesSI{nn}.delPRI(P(1:nPMEusers)))... %PME improvement
        - mean(tableOutcomesSI{nn}.delPRI(P((nPMEusers+1):end))); %PMI improvement

        if ~mod(ii,100)
            waitbar((nn-1)/nImputation + ii/(nIter*nImputation),hWait);
        end
    end

    %fit data to normal distribution
    mu_ITT_normPDF(nn) = fitdist(mu_ITT_perm(nn,:)','normal');
    mu_ITT_pval(nn) = cdf(mu_ITT_normPDF(nn),mu_ITT_normPDF(nn).mu-abs(mu_ITT(nn)-mu_ITT_normPDF(nn).mu))*2;

end
close(hWait)

mean_cohensD_PME = mean(cohensD_PME);
mean_cohensD_PMI = mean(cohensD_PMI);
mean_cohensD_groups= mean(cohensD_groups);
SD_cohensD_PME = std(cohensD_PME);
SD_cohensD_PMI = std(cohensD_PMI);
SD_cohensD_groups = std(cohensD_groups);

fprintf('Primary analysis PRI improvement v0-v15');
fprintf('PME improvement: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',...
    mean(mu_PME),std(mu_PME),mean(SD_PME),std(SD_PME),mean(mu_PME)/mean(mu_v0_PME)*100, mean_cohensD_PME,SD_cohensD_PME);
fprintf('PMI improvement: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',...
    mean(mu_PMI),std(mu_PMI),mean(SD_PMI),std(SD_PMI),mean(mu_PMI)/mean(mu_v0_PMI)*100,mean_cohensD_PMI,SD_cohensD_PMI);
fprintf('Difference in improvement (ΔPME - ΔPRI): %f ± %f\n',mean(mu_ITT),std(mu_ITT));
fprintf('Cohen''s d: %f ± %f\n',mean_cohensD_groups,SD_cohensD_groups);
fprintf('Difference in permuted improvement (ΔPME - ΔPRI):%f ± %f (mean), %f ± %f (SD)\n',mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));

name_row_table(wt)="PRI change v0-v15";
meanPME(wt)=strcat(num2str(round(mean(mu_PME),2),'%05.2f'),"±",num2str(round(std(mu_PME),2),'%05.2f'));
changePME(wt)=strcat(num2str(round(mean(mu_PME)/mean(mu_v0_PME)*100,1),'%05.1f'),"%");
meansdPME(wt)=strcat(num2str(round(mean(SD_PME),2),'%05.2f'),"±",num2str(round(std(SD_PME),2),'%05.2f'));
treat_effectPME(wt)=strcat(num2str(round(mean_cohensD_PME,2),'%05.2f'),"±",num2str(round(SD_cohensD_PME,2),'%05.2f'));
meanPMI(wt)=strcat(num2str(round(mean(mu_PMI),2),'%05.2f'),"±",num2str(round(std(mu_PMI),2),'%05.2f'));
changePMI(wt)=strcat(num2str(round(mean(mu_PMI)/mean(mu_v0_PMI)*100,1),'%05.1f'),"%");
meansdPMI(wt)=strcat(num2str(round(mean(SD_PMI),2),'%05.2f'),"±",num2str(round(std(SD_PMI),2),'%05.2f'));
treat_effectPMI(wt)=strcat(num2str(round(mean_cohensD_PMI,2),'%05.2f'),"±",num2str(round(SD_cohensD_PMI,2),'%05.2f'));
diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
treat_effect(wt)=strcat(num2str(round(mean_cohensD_groups,2),'%05.2f'),"±",num2str(round(SD_cohensD_groups,2),'%05.2f'));
p_val(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
%%
% Secondary outcome variables (baseline-->end, baseline-->follow-ups)
% nIter = 1E4;
wt=2;
% Patients' Global Impression of Changes at visit 15 (Mantel-Haenszel chi square test)
mu_ITT_perm = zeros(nImputation,nIter);
hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
for ii=1:nImputation
    %Intent to Treat

    mu_ITT_PME(ii)=mean(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PGIC')));
    mu_ITT_PMI(ii)=mean(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PGIC')));
    SD_ITT_PME(ii)=std(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PGIC')));
    SD_ITT_PMI(ii)=std(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PGIC')));
    mu_ITT(ii) = mean(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PGIC')))...
        - mean(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PGIC'))); % difference in improvement between PME and PMI
%     mu_ITT_pval(ii) = chi2mh(X);
    [mu_ITT_pval(ii),Q(ii)] = chi2mh([double(table2array(tableOutcomesSI{ii}(:,'Treatment'))),table2array(tableOutcomesSI{ii}(:,'PGIC'))]);
end
close(hWait)
V = sqrt(Q/(nUsers*(2-1)));
fprintf('Secondary analysis PGIC v15');
fprintf('Difference in PGIC (PME - PRI): %f ± %f\n',mean(mu_ITT),std(mu_ITT));
fprintf('Cramér''s V: %f ± %f\n',mean(V),std(V));
fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
name_row_table(wt)="PGIC change v15";

meanPME(wt)=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
changePME(wt)="nan";
meansdPME(wt)=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
treat_effectPME(wt)="nan";
meanPMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
changePMI(wt)="nan";
meansdPMI(wt)=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
treat_effectPMI(wt)="nan";
diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
treat_effect(wt)=strcat(num2str(round(mean(V),2),'%05.2f'),"±",num2str(round(std(V),2),'%05.2f'));
p_val(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));

%%
%PRI change between baseline and follow-up timepoints (1,3,6 months)
wt=2;
conds = {'PRIFU1','PRIFU3','PRIFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    
    for ii=1:nImputation
        %Intent to Treat
        PME_v0  = tableOutcomesSI{ii}.PRIv0(logical(factorsFixed(:,1)));
        PMI_v0  = tableOutcomesSI{ii}.PRIv0(~logical(factorsFixed(:,1)));
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        PME_del = PME_v0-PME_vX;
        PMI_del = PMI_v0-PMI_vX;
        cohensD_PME(ii) = computeCohen_d(PME_v0,PME_vX,'paired');
        cohensD_PMI(ii) = computeCohen_d(PMI_v0,PMI_vX,'paired');
        cohensD_groups(ii)  = computeCohen_d(PME_del,PMI_del, 'independent');
        mu_v0_PME(ii)  = mean(PME_v0);
        mu_v0_PMI(ii)  = mean(PMI_v0);
        SD_v0_PME(ii)  = std(PME_v0);
        SD_v0_PMI(ii)  = std(PMI_v0);
        
        mu_ITT_PME(ii)= mean(PME_del);
        mu_ITT_PMI(ii) = mean(PMI_del);
        SD_ITT_PME(ii) = std(PME_del);
        SD_ITT_PMI(ii) = std(PMI_del);


        mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PRIv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PRIv0(P((nPMEusers+1):end));

            mu_ITT_perm(ii,jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
            if ~mod(jj,100)
                waitbar((ii-1)/nImputation + jj/(nIter*nImputation),hWait);
            end
        end

        %fit data to normal distribution
        mu_ITT_normPDF(ii) = fitdist(mu_ITT_perm(ii,:)','normal');
        mu_ITT_pval(ii) = cdf(mu_ITT_normPDF(ii),mu_ITT_normPDF(ii).mu-abs(mu_ITT(ii)-mu_ITT_normPDF(ii).mu))*2;

    end
    close(hWait)


    fprintf('ΔPME %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME),mean(mu_ITT_PME)/mean(mu_v0_PME)*100, mean(cohensD_PME),std(cohensD_PME));
    fprintf('ΔPMI %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI),mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100, mean(cohensD_PMI),std(cohensD_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',conds{cc},mean(mu_ITT),std(mu_ITT));
    fprintf('Cohen''s d: %f ± %f\n',mean(cohensD_groups),std(cohensD_groups));
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f (mean), %f ± %f (SD)\n',conds{cc},mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));

    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mean(mu_ITT_PME)/mean(mu_v0_PME)*100,1),'%05.1f'),"%");
    meansdPME(wt)=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
    treat_effectPME(wt)=strcat(num2str(round(mean(cohensD_PME),2),'%05.2f'),"±",num2str(round(std(cohensD_PME),2),'%05.2f'));
    meanPMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100,1),'%05.1f'),"%");
    meansdPMI(wt)=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
    treat_effectPMI(wt)=strcat(num2str(round(mean(cohensD_PMI),2),'%05.2f'),"±",num2str(round(std(cohensD_PMI),2),'%05.2f'));
    diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
    treat_effect(wt)=strcat(num2str(round(mean(cohensD_groups),2),'%05.2f'),"±",num2str(round(std(cohensD_groups),2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
    
    
    

    
    
    
    
    
    
    
    
    
end
%%
%QPLP: Weighted Pain Distribution Index
wt=5;
conds = {'QPLPv15','QPLPFU1','QPLPFU3','QPLPFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        
        PME_v0  = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'QPLPv0'));
        PMI_v0  = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'QPLPv0'));
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));  
        PME_del=PME_v0-PME_vX;
        PMI_del=PMI_v0-PMI_vX;
        
        cohensD_groups(ii)= computeCohen_d(PME_del,PMI_del, 'independent');
        cohensD_PME(ii) = computeCohen_d(PME_v0,PME_vX,'paired');
        cohensD_PMI(ii) = computeCohen_d(PMI_v0,PMI_vX,'paired');
        mu_v0_PME(ii)  = mean(PME_v0);
        mu_v0_PMI(ii)  = mean(PMI_v0);
        SD_v0_PME(ii)  = std(PME_v0);
        SD_v0_PMI(ii)  = std(PMI_v0);
        mu_ITT_PME(ii)= mean(PME_del);
        mu_ITT_PMI(ii) = mean(PMI_del);
        SD_ITT_PME(ii) = std(PME_del);
        SD_ITT_PMI(ii) = std(PMI_del);
        
        mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.QPLPv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.QPLPv0(P((nPMEusers+1):end));

            mu_ITT_perm(ii,jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
            if ~mod(jj,100)
                waitbar((ii-1)/nImputation + jj/(nIter*nImputation),hWait);
            end
        end

        %fit data to normal distribution
        mu_ITT_normPDF(ii) = fitdist(mu_ITT_perm(ii,:)','normal');
        mu_ITT_pval(ii) = cdf(mu_ITT_normPDF(ii),mu_ITT_normPDF(ii).mu-abs(mu_ITT(ii)-mu_ITT_normPDF(ii).mu))*2;

    end
    close(hWait)
    

    fprintf('ΔPME %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME),mean(mu_ITT_PME)/mean(mu_v0_PME)*100, mean(cohensD_PME),std(cohensD_PME));
    fprintf('ΔPMI %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI),mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100, mean(cohensD_PMI),std(cohensD_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',conds{cc},mean(mu_ITT),std(mu_ITT));
    fprintf('Cohen''s d: %f ± %f\n',mean(cohensD_groups),std(cohensD_groups));
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f (mean), %f ± %f (SD)\n',conds{cc},mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mean(mu_ITT_PME)/mean(mu_v0_PME)*100,1),'%05.1f'),"%");
    meansdPME(wt)=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
    treat_effectPME(wt)=strcat(num2str(round(mean(cohensD_PME),2),'%05.2f'),"±",num2str(round(std(cohensD_PME),2),'%05.2f'));
    meanPMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100,1),'%05.1f'),"%");
    meansdPMI(wt)=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
    treat_effectPMI(wt)=strcat(num2str(round(mean(cohensD_PMI),2),'%05.2f'),"±",num2str(round(std(cohensD_PMI),2),'%05.2f'));
    diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
    treat_effect(wt)=strcat(num2str(round(mean(cohensD_groups),2),'%05.2f'),"±",num2str(round(std(cohensD_groups),2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
end

%%
%QPLP: PLP NRS
wt=9;
conds = {'NRSPLPv15','NRSPLPFU1','NRSPLPFU3','NRSPLPFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'NRSPLPv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'NRSPLPv0'));
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        PME_del = PME_v0-PME_vX;
        PMI_del = PMI_v0-PMI_vX;
        cohensD_groups(ii)= computeCohen_d(PME_del,PMI_del, 'independent');
        cohensD_PME(ii) = computeCohen_d(PME_v0,PME_vX,'paired');
        cohensD_PMI(ii) = computeCohen_d(PMI_v0,PMI_vX,'paired');
        mu_v0_PME(ii)  = mean(PME_v0);
        mu_v0_PMI(ii)  = mean(PMI_v0);
        SD_v0_PME(ii)  = std(PME_v0);
        SD_v0_PMI(ii)  = std(PMI_v0);
        
        mu_ITT_PME(ii) =  mean(PME_del);
        mu_ITT_PMI(ii) =  mean(PMI_del);
        SD_ITT_PME(ii) =  std(PME_del);
        SD_ITT_PMI(ii) =  std(PMI_del);
        mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.NRSPLPv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.NRSPLPv0(P((nPMEusers+1):end));

            mu_ITT_perm(ii,jj) = mean(permPME)-mean(permPMI); %difference between permuted groups
            if ~mod(jj,100)
                waitbar((ii-1)/nImputation + jj/(nIter*nImputation),hWait);
            end
        end

        %fit data to normal distribution
        mu_ITT_normPDF(ii) = fitdist(mu_ITT_perm(ii,:)','normal');
        mu_ITT_pval(ii) = cdf(mu_ITT_normPDF(ii),mu_ITT_normPDF(ii).mu-abs(mu_ITT(ii)-mu_ITT_normPDF(ii).mu))*2;

    end
    close(hWait)

    fprintf('ΔPME %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME),mean(mu_ITT_PME)/mean(mu_v0_PME)*100, mean(cohensD_PME),std(cohensD_PME));
    fprintf('ΔPMI %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds{cc},...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI),mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100, mean(cohensD_PMI),std(cohensD_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',conds{cc},mean(mu_ITT),std(mu_ITT));
    fprintf('Cohen''s d: %f ± %f\n',mean(cohensD_groups),std(cohensD_groups));
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f (mean), %f ± %f (SD)\n',conds{cc},mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
    changePME(wt)=strcat(num2str(round(mean(mu_ITT_PME)/mean(mu_v0_PME)*100,1),'%05.1f'),"%");
    meansdPME(wt)=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
    treat_effectPME(wt)=strcat(num2str(round(mean(cohensD_PME),2),'%05.2f'),"±",num2str(round(std(cohensD_PME),2),'%05.2f'));
    meanPMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
    changePMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100,1),'%05.1f'),"%");
    meansdPMI(wt)=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
    treat_effectPMI(wt)=strcat(num2str(round(mean(cohensD_PMI),2),'%05.2f'),"±",num2str(round(std(cohensD_PMI),2),'%05.2f'));
    diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
    treat_effect(wt)=strcat(num2str(round(mean(cohensD_groups),2),'%05.2f'),"±",num2str(round(std(cohensD_groups),2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
end

% Writing table


ITT_Prim_Sec = table(name_row_table',meanPME',changePME',meansdPME',treat_effectPME',meanPMI',changePMI', meansdPMI',treat_effectPMI',diff_impr',treat_effect',p_val',...
    'VariableNames',{'name_row_table','meanPME','changePME','meansdPME','treat_effectPME','meanPMI','changePMI', 'meansdPMI','treat_effectPMI','diff_impr','treat_effect','p-value'});
clear wt name_row_table meanPME changePME meansdPME treat_effectPME meanPMI changePMI meansdPMI treat_effectPMI diff_impr treat_effect p_val

F = findall(0,'type','figure','tag','TMWWaitbar');
delete(F)