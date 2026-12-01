%check if baseline caracteristics are normally distributed
%check for differences at baseline between the two groups

variables = [tableOutcomes.Properties.VariableNames(6:8),...
    tableOutcomes.Properties.VariableNames(10:11),...
    tableOutcomes.Properties.VariableNames(v0Idx),tableOutcomes.Properties.VariableNames(42),tableOutcomes.Properties.VariableNames(120)];
variables_cat = [tableOutcomes.Properties.VariableNames(9), tableOutcomes.Properties.VariableNames(12:14),...
    tableOutcomes.Properties.VariableNames(20)];


%%
fileID1 = fopen(fullfile(Savefolder,'normality.txt'),'w');
for i=1:length(variables)
    name_var=variables{i};
    if name_var == "Height"
        outcome_idx =find(tableOutcomes.ampBilateral =='No');
        outcome =table2array(tableOutcomes(outcome_idx,variables{i}));
    elseif name_var == "Weight"
        outcome_idx =find(tableOutcomes.ampBilateral =='No');
        outcome =table2array(tableOutcomes(outcome_idx,variables{i}));
    else
        outcome =table2array(tableOutcomes(:,variables{i}));

    end
    plot_histograms(Savefolder,outcome,name_var,fileID1);
end
fclose(fileID1)
%% continuous
fileID2 = fopen(fullfile(Savefolder,'baseline_differences_continuous.txt'),'w');
for i=1:length(variables)-1
    name_var=variables{i};
    PME_data = table2array(tableOutcomes(logical(factorsFixed(:,1)),name_var));
    PMI_data = table2array(tableOutcomes(~logical(factorsFixed(:,1)),name_var));
    mu_data=mean(PME_data,'omitnan')-mean(PMI_data,'omitnan');
    mu_perm = zeros(1,nIter);
    hWait = waitbar(0,'Iterating Fisher''s Permutation Test');
    for ii=1:nIter
        P = randperm(nPMEusers + nPMIusers); %permute data
        %separate data into two groups of same size as samples
        D = table2array(tableOutcomes(:,variables{i}));
        mu_perm(ii) = mean(D(P(1:nPMEusers)),'omitnan')...
        -mean(D(P((nPMEusers+1):end)),'omitnan'); %difference between permuted groups
    if ~mod(ii,100)
        waitbar(ii/nIter,hWait);
    end
    end
    
    fprintf('PME %s: %f ± %f \t',...
    name_var,mean(PME_data,'omitnan'),std(PME_data,'omitnan'));
    fprintf('PMI %s: %f ± %f \t',...
    name_var,mean(PMI_data,'omitnan'),std(PMI_data,'omitnan'));
    fprintf('Difference(PME - PRI): %f\n',mu_data);
    mu_normPDF = fitdist(mu_perm','normal');
    mu_pval = cdf(mu_normPDF,-mu_normPDF.mu-abs(mu_data-mu_normPDF.mu))*2;
    fprintf('p-value: %f\n',mean(mu_pval));
    %to file
    fprintf(fileID2,'PME %s: %f ± %f \t',...
    name_var,mean(PME_data,'omitnan'),std(PME_data,'omitnan'));
    fprintf(fileID2,'PMI %s: %f ± %f \t',...
    name_var,mean(PMI_data,'omitnan'),std(PMI_data,'omitnan'));
    fprintf(fileID2,'Difference(PME - PRI): %f\n',mu_data);
    mu_normPDF = fitdist(mu_perm','normal');
    mu_pval = cdf(mu_normPDF,-mu_normPDF.mu-abs(mu_data-mu_normPDF.mu))*2;
    fprintf(fileID2,'p-value: %f\n',mean(mu_pval));


end
close(hWait)
fclose(fileID2)
%% categorical
fileID3 = fopen(fullfile(Savefolder,'baseline_differences_categorical.txt'),'w');
for i=1:length(variables_cat)
    name_var=variables_cat{i};
    current=table2array(tableOutcomes(:,variables_cat{i}));
    [conttbl,chi2,p,labels] = crosstab(current,tableOutcomes.Treatment(:));
    if p <= 0.05
        fprintf('PME and PMI groups differ for %s, p-value %f\n',name_var,p);
        fprintf(fileID3,'PME and PMI groups differ for %s, p-value %f\n',name_var,p);
    else
        fprintf('PME and PMI groups DO NOT differ for %s, p-value %f\n',name_var,p);
        fprintf(fileID3,'PME and PMI groups DO NOT differ for %s, p-value %f\n',name_var,p);
    end
    
end

fclose(fileID3)
F = findall(0,'type','figure','tag','TMWWaitbar');
delete(F)
fclose('all')