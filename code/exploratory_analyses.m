%% Exploratory outcomes
%permutation test - continuous variables
%exact test - dichotomous variables
%Mantel-Haenszel chi square test - ordered categorical
%Pearson chi square - non-ordered categorical
wt=0;
%EuroQoL-5D-5L total score
conds = {'EuroQoLv15','EuroQoLFU1','EuroQoLFU3','EuroQoLFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'EuroQoLv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'EuroQoLv0'));
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);
        
        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.EuroQoLv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.EuroQoLv0(P((nPMEusers+1):end));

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
    
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);


    
end

%Pain Catastrophizing Scale Short Form total score
conds = {'PCSv15','PCSFU1','PCSFU3','PCSFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PCSv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PCSv0'));
              
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PCSv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PCSv0(P((nPMEusers+1):end));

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

    
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
    

    
end

%Pain Disability Index
conds = {'PDIv15','PDIFU1','PDIFU3','PDIFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation        
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PDIv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PDIv0'));
              
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
      

        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);


        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PDIv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PDIv0(P((nPMEusers+1):end));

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
    
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
    
end

%Patient Health Questionnaire total score
conds = {'PHQv15','PHQFU1','PHQFU3','PHQFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PHQv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PHQv0'));
              
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PHQv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PHQv0(P((nPMEusers+1):end));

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
    
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
    
end

%Pain Self-Efficacy Qustionnaire total score
conds = {'PSEQv15','PSEQFU1','PSEQFU3','PSEQFU6'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
       
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PSEQv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PSEQv0'));
                      
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);
        
        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PSEQv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PSEQv0(P((nPMEusers+1):end));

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
    fprintf('percent improvement PRI PME: %f \n',mean(mu_ITT_PME)/mean(mu_v0_PME)*100);
    fprintf('percent improvement PRI PMI: %f \n',mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100);

    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end

%HCCQ total score
conds = {'HCCQv15'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'HCCQv1'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'HCCQv1'));
                      
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.HCCQv1(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.HCCQv1(P((nPMEusers+1):end));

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

    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);

end

%EXPECT-SF mean score
conds = {'EXPECTv1mean'};
for cc=1:length(conds)
    wt=wt+1;
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'EXPECTv0mean'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'EXPECTv0mean'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);


        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.EXPECTv0mean(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.EXPECTv0mean(P((nPMEusers+1):end));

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
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end
%%
%EXPECT-SF Individual Questions - separately analyze v0, v1, and v1-v0
conds = {'EXPECTv#Q1','EXPECTv#Q2','EXPECTv#Q3','EXPECTv#Q4'};
for cc=1:length(conds)
    
     %Intent to Treat, v0
     for ii=1:nImputation
         %Intent to Treat
         mu_ITT_PME(ii) = mean(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','0'))));
         mu_ITT_PMI(ii) = mean(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','0'))));
         SD_ITT_PME(ii) = std(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','0'))));
         SD_ITT_PMI(ii) = std(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','0'))));

         mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI

        [mu_ITT_pval(ii),Q(ii)] = chi2mh([double(table2array(tableOutcomesSI{ii}(:,'Treatment'))),table2array(tableOutcomesSI{ii}(:,strrep(conds{cc},'#','0')))]);
    end

    V = sqrt(Q/(nUsers*(2-1)));
    wt=wt+1;

    fprintf('PME %s: %f ± %f (mean)\t %f ± %f (SD)\n',strrep(conds{cc},'#','0'),...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME));
    fprintf('PMI %s: %f ± %f (mean)\t %f ± %f (SD)\n',strrep(conds{cc},'#','0'),...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',strrep(conds{cc},'#','0'),mean(mu_ITT),std(mu_ITT));
    fprintf('Cramér''s V: %f ± %f\n',mean(V),std(V));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
    
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(mean(mu_ITT_PME),'%05.2f'),"±",num2str(std(mu_ITT_PME),'%05.2f'));
    changePME(wt)="nan";
    meansdPME(wt)=strcat(num2str(mean(SD_ITT_PME),'%05.2f'),"±",num2str(std(SD_ITT_PME),'%05.2f'));
    treat_effectPME(wt)="nan";
    meanPMI(wt)=strcat(num2str(mean(mu_ITT_PMI),'%05.2f'),"±",num2str(std(mu_ITT_PMI),'%05.2f'));
    changePMI(wt)="nan";
    meansdPMI(wt)=strcat(num2str(mean(SD_ITT_PMI),'%05.2f'),"±",num2str(std(SD_ITT_PMI),'%05.2f'));
    treat_effectPMI(wt)="nan";
    diff_impr(wt)=strcat(num2str(mean(mu_ITT),'%05.2f'),"±",num2str(std(mu_ITT),'%05.2f'));
    treat_effect(wt)=strcat(num2str(mean(V),'%05.2f'),"±",num2str(std(V),'%05.2f'));
    p_value_test(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
    

    %Intent to Treat, v1
    for ii=1:nImputation
        %Intent to Treat
        mu_ITT_PME(ii) = mean(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','1'))));
        mu_ITT_PMI(ii) = mean(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','1'))));
        SD_ITT_PME(ii) = std(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','1'))));
        SD_ITT_PMI(ii) = std(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','1'))));

        mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI

        [mu_ITT_pval(ii),Q(ii)] = chi2mh([double(table2array(tableOutcomesSI{ii}(:,'Treatment'))),table2array(tableOutcomesSI{ii}(:,strrep(conds{cc},'#','1')))]);
    end

    V = sqrt(Q/(nUsers*(2-1)));
    wt=wt+1;

    fprintf('PME %s: %f ± %f (mean)\t %f ± %f (SD)\n',strrep(conds{cc},'#','1'),...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME));
    fprintf('PMI %s: %f ± %f (mean)\t %f ± %f (SD)\n',strrep(conds{cc},'#','1'),...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',strrep(conds{cc},'#','1'),mean(mu_ITT),std(mu_ITT));
    fprintf('Cramér''s V: %f ± %f\n',mean(V),std(V));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
    
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(mean(mu_ITT_PME),'%05.2f'),"±",num2str(std(mu_ITT_PME),'%05.2f'));
    changePME(wt)="nan";
    meansdPME(wt)=strcat(num2str(mean(SD_ITT_PME),'%05.2f'),"±",num2str(std(SD_ITT_PME),'%05.2f'));
    treat_effectPME(wt)="nan";
    meanPMI(wt)=strcat(num2str(mean(mu_ITT_PMI),'%05.2f'),"±",num2str(std(mu_ITT_PMI),'%05.2f'));
    changePMI(wt)="nan";
    meansdPMI(wt)=strcat(num2str(mean(SD_ITT_PMI),'%05.2f'),"±",num2str(std(SD_ITT_PMI),'%05.2f'));
    treat_effectPMI(wt)="nan";
    diff_impr(wt)=strcat(num2str(mean(mu_ITT),'%05.2f'),"±",num2str(std(mu_ITT),'%05.2f'));
    treat_effect(wt)=strcat(num2str(mean(V),'%05.2f'),"±",num2str(std(V),'%05.2f'));
    p_value_test(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));


    %Intent to Treat, v1-v0
    mu_ITT_perm = zeros(nImputation,nIter);
    for ii=1:nImputation
        %Intent to Treat
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','0')));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','0')));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),strrep(conds{cc},'#','1')));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),strrep(conds{cc},'#','1')));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = table2array(tableOutcomesSI{ii}(P(1:nPMEusers),strrep(conds{cc},'#','1'))) - table2array(tableOutcomesSI{ii}(P(1:nPMEusers),strrep(conds{cc},'#','0')));
            permPMI = table2array(tableOutcomesSI{ii}(P((nPMEusers+1):end),strrep(conds{cc},'#','1'))) - table2array(tableOutcomesSI{ii}(P((nPMEusers+1):end),strrep(conds{cc},'#','0')));

            mu_ITT_perm(ii,jj) = mean(permPME)-mean(permPMI); %difference between permuted groups

        end

        %fit data to normal distribution
        mu_ITT_normPDF(ii) = fitdist(mu_ITT_perm(ii,:)','normal');
        mu_ITT_pval(ii) = cdf(mu_ITT_normPDF(ii),mu_ITT_normPDF(ii).mu-abs(mu_ITT(ii)-mu_ITT_normPDF(ii).mu))*2;
    end
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);

end
%%
%OAT total score
conds = {'OATv15'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        mu_ITT_PME(ii) = mean(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc})));
        mu_ITT_PMI(ii) = mean(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc})));
        SD_ITT_PME(ii) = std(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc})));
        SD_ITT_PMI(ii) = std(table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc})));

        mu_ITT(ii) = mu_ITT_PME(ii) - mu_ITT_PMI(ii); %difference in improvement between PME and PMI
        cohensD_groups(ii) = computeCohen_d(table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc})),table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc})), 'independent');

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end));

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
    wt=wt+1;

    fprintf('PME %s: %f ± %f (mean)\t %f ± %f (SD)\n',conds{cc},...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME));
    fprintf('PMI %s: %f ± %f (mean)\t %f ± %f (SD)\n',conds{cc},...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',conds{cc},mean(mu_ITT),std(mu_ITT));
    fprintf('Cohen''s d: %f ± %f\n',mean(cohensD_groups),std(cohensD_groups));
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f (mean), %f ± %f (SD)\n',conds{cc},mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
    
    name_row_table(wt)=strcat(convertCharsToStrings(conds{cc})," change");
    meanPME(wt)=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
    changePME(wt)="nan";
    meansdPME(wt)=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
    treat_effectPME(wt)="nan";
    meanPMI(wt)=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
    changePMI(wt)="nan";
    meansdPMI(wt)=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
    treat_effectPMI(wt)="nan";
    diff_impr(wt)=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
    treat_effect(wt)=strcat(num2str(round(mean(cohensD_groups),2),'%05.2f'),"±",num2str(round(std(cohensD_groups),2),'%05.2f'));
    p_value_test(wt)=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
    
end
%%
%QPLP: PPI scale
conds = {'PPIPLPv15','PPIPLPFU1','PPIPLPFU3','PPIPLPFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
        
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PPIPLPv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PPIPLPv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PPIPLPv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PPIPLPv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end


%QPLP: stump pain NRS
conds = {'stumpPainv15','stumpPainFU1','stumpPainFU3','stumpPainFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat

        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'stumpPainv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'stumpPainv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.stumpPainv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.stumpPainv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end


%%
%QPLP: pain interference with work NRS
conds = {'painWorkv15','painWorkFU1','painWorkFU3','painWorkFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
 
        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'painWorkv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'painWorkv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.painWorkv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.painWorkv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end
%%
%QPLP: pain interference with daily life activities NRS
conds = {'painADLv15','painADLFU1','painADLFU3','painADLFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat

        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'painADLv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'painADLv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);
        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.painADLv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.painADLv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end

%QPLP: pain interference with sleep NRS
conds = {'painSleepv15','painSleepFU1','painSleepFU3','painSleepFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat

        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'painSleepv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'painSleepv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);

        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.painSleepv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.painSleepv0(P((nPMEusers+1):end));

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
    
    wt=wt+1;
    
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end

%QPLP: NRS phantom motor ability
conds = {'PMv15','PMFU1','PMFU3','PMFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat

        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PMv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PMv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);
        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PMv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PMv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end

%QPLP: NRS phantom sensations
conds = {'PLSv15','PLSFU1','PLSFU3','PLSFU6'};
for cc=1:length(conds)
    mu_ITT_perm = zeros(nImputation,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nImputation
        %Intent to Treat
       

        PME_v0 = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'PLSv0'));
        PMI_v0 = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'PLSv0'));     
        
        PME_vX = table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),conds{cc}));
        PMI_vX = table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),conds{cc}));
        
        [PME_del,PMI_del,mu_ITT_PME(ii), mu_ITT_PMI(ii), SD_ITT_PME(ii), SD_ITT_PMI(ii),...
            mu_v0_PME(ii), mu_v0_PMI(ii),SD_v0_PME(ii),SD_v0_PMI(ii),cohensD_PME(ii),...
            cohensD_PMI(ii),mu_ITT(ii), cohensD_groups(ii)] = calculate_change_ITT(PME_v0, ...
            PMI_v0,PME_vX, PMI_vX);
        for jj=1:nIter
            P = randperm(nPMEusers + nPMIusers); %permute data

            %separate data into two groups of same size as samples
            permPME = tableOutcomesSI{ii}.(conds{cc})(P(1:nPMEusers))-tableOutcomesSI{ii}.PLSv0(P(1:nPMEusers));
            permPMI = tableOutcomesSI{ii}.(conds{cc})(P((nPMEusers+1):end))-tableOutcomesSI{ii}.PLSv0(P((nPMEusers+1):end));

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
    wt=wt+1;
    print_to_screen(conds{cc},PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,...
            mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,...
            cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF);

   
    [meanPME(wt),changePME(wt),meansdPME(wt),treat_effectPME(wt),meanPMI(wt),...
        changePMI(wt),meansdPMI(wt),treat_effectPMI(wt),diff_impr(wt),...
        treat_effect(wt), name_row_table(wt),p_value_test(wt)]=save_table_entries(conds{cc},...
        mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,...
        cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval);
end

%%
explorat_analyses = table(name_row_table',meanPME',changePME',meansdPME',treat_effectPME',meanPMI',changePMI', meansdPMI',treat_effectPMI',diff_impr',treat_effect',p_value_test',...
    'VariableNames',{'name_row_table','meanPME','changePME','meansdPME','treat_effectPME','meanPMI','changePMI', 'meansdPMI','treat_effectPMI','diff_impr','treat_effect', 'p-value'});

F = findall(0,'type','figure','tag','TMWWaitbar');
delete(F)