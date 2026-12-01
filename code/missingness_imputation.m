% identify randomness of missing data, based on missingness of other data
% identify the data missing for each variable
presentData = false(nUsers,nVars);
for ii=1:nVars %for each variable
    if iscategorical(table2array(tableOutcomes(:,IDX(ii)))) %if the variable is categorical, identify undefined variables
        presentData(:,ii) = ~isundefined(table2array(tableOutcomes(:,IDX(ii))));
    else %if the variable is not categorical, identify NaNs
        presentData(:,ii) = ~isnan(table2array(tableOutcomes(:,IDX(ii))));
    end
end

% identify the unique patterns of missing data
presentDataCount = sum(presentData);
presentDataUnique = unique(presentData,'rows');
presentDataUniqueCount = zeros(1,size(presentDataUnique,1));
for ii=1:length(presentDataUniqueCount)
    presentDataUniqueCount(ii) = sum(all(presentDataUnique(ii,:) == presentData,2));
end

% use Fisher's Exact Test to determine correlation between missingness two variables
presentDataCorrP = zeros(nVars);
for ii=1:nVars
    for jj=1:nVars
        T = [sum(~presentData(:,ii) & ~presentData(:,jj)),...
            sum(~presentData(:,ii) & presentData(:,jj));...
            sum(presentData(:,ii) & ~presentData(:,jj)),...
            sum(presentData(:,ii) & presentData(:,jj))];
        [~,presentDataCorrP(ii,jj)] = fishertest(T);
    end
end

presentDataCorrSig = 1-(presentDataCorrP<0.05); %1 if significantly correlated, 0 otherwise

%variable categories, used to label correlation plot axes
beginningIdx = [2,5,6,10,17,20];
varCatIdx =[beginningIdx,PGICIdx,v0Idx];
varCatIdx =sort(varCatIdx);
%%
for exp=2:length(EXPECTIdx(2:end))
    varCatIdx(find(varCatIdx==EXPECTIdx(exp),2))=[];
end

%%
% varCatNames = {'Clinical Trial','Center','Physical','Amputation','Treatment','Prosthesis','PRI','PGIC','QPLP','NRS PLP',...
%     'EuroQoL','PCS','PDI','PHQ','PSEQ','HCCQ','EXPECT','OAT','PPI PLP','Telescoping','Stump Pain',...
%     'Pain: Work','Pain: ADLs','Pain: Sleep','Pain Frequency','Phantom movements','Phantom feelings'};
varCatNames=erase(convertCharsToStrings(tableOutcomes.Properties.VariableNames(varCatIdx)),"v0");
varCatNames=erase(varCatNames,"Q1");
%%
% plot missingness correlations, showing only significant correlations
hFig = figure('Position',[100,100,800,800]);
hAx = axes('Parent',hFig);
color = cat(3,presentDataCorrSig,presentDataCorrSig,(1+presentDataCorrSig)/2);
surf(presentDataCorrSig,color);
hAx.View = [0,90]; %view surface plot from above
varCatNames_plot= ["Demographics",varCatNames(7:end)];
% xticks first
xticks = floor(movmedian([varCatIdx(7:end),size(presentDataCorrSig,2)],2)); %place variable category names in the middle of each category
xticks(1) = median(varCatIdx(1:7));
yticks = floor(movmedian([varCatIdx(7:end),size(presentDataCorrSig,1)],2));
yticks(1) = median(varCatIdx(1:7));
set(hAx,'XLim',[1,size(presentDataCorrSig,2)],'YLim',[1,size(presentDataCorrSig,1)],'XTickLabelRotation',90,...
    'XTick',xticks,'XTickLabel',varCatNames_plot,...
    'YTick',yticks,'YTickLabel',varCatNames_plot);

saveas(gcf,fullfile(Savefolder,'missingness_on_missingness.png'))

%%
% identify randomness of missing outcomes, based on values of other factors
% code present data (0) and missing data (1)
presentDataVarCorr = zeros(nOut,nVars);
presentDataVarCorrP = ones(nOut,nVars);
for ii=1:nOut %  
    for jj=1:nVars % for each possible factor which can be used to predict missingness of data
        if iscategorical(table2array(tableOutcomes(:,IDX(jj)))) % if factor is categorical, identify undefined factors
            idx = ~isundefined(table2array(tableOutcomes(:,IDX(jj))));
            %calculate Kruskal-Wallis between missingness of outcome variable (0/1), and category of factor
            if any(isnan(table2array(tableOutcomes(idx,outIdx(ii)))))
                presentDataVarCorrP(ii,jj) = kruskalwallis(isnan(table2array(tableOutcomes(idx,outIdx(ii)))),table2array(tableOutcomes(idx,IDX(jj))),'off');
            end
        else %if variable is continuous/ordinal, identify NaNs
            idx = ~isnan(table2array(tableOutcomes(:,IDX(jj))));
            %compare distributions of factor for missing and non-missing outcome variables, via Wilcoxon rank sum test
            if any(isnan(table2array(tableOutcomes(idx,outIdx(ii))))) 
                presentDataVarCorrP(ii,jj) = ranksum(table2array(tableOutcomes(idx & ~isnan(table2array(tableOutcomes(:,outIdx(ii)))),IDX(jj))),...
                    table2array(tableOutcomes(idx & isnan(table2array(tableOutcomes(:,outIdx(ii)))),IDX(jj))));
                %calculate correlation via Spearman's rho
                presentDataVarCorr(ii,jj) = corr(table2array(tableOutcomes(idx,IDX(jj))),isnan(table2array(tableOutcomes(idx,outIdx(ii)))),'Type','Spearman');
            end
        end
    end
end
presentDataVarCorrP(isnan(presentDataVarCorrP)) = 1; %replace NaNs with p = 1
presentDataVarCorrSig = 1-double(presentDataVarCorrP < 0.05); %identify significant correlations (p<0.05)
%%
% plot missingness correlations
hFig = figure('Position',[100,100,800,672]);
hAx = axes;
color = cat(3,presentDataVarCorrSig,presentDataVarCorrSig,(1+presentDataVarCorrSig)/2);
surf(presentDataVarCorrSig,color);
hAx.View = [0,90];
varCatNames_plot= ["Demographics",varCatNames(7:end)];
%xticks = floor(movmedian([varCatIdx(6:end)-1,size(presentDataCorrSig,2)],2)); %place variable category names in the middle of each category
xticks = floor(movmedian([varCatIdx(7:end),size(presentDataCorrSig,2)],2)); %place variable category names in the middle of each category
xticks(1) = median(varCatIdx(1:7));

yticks = floor(movmedian([varCatIdx(7:end)-21,size(presentDataVarCorrSig,1)],2));
set(hAx,'XLim',[1,size(presentDataVarCorrSig,2)],'YLim',[1,size(presentDataVarCorrSig,1)],'XTickLabelRotation',90,...
    'XTick',xticks,'XTickLabel',varCatNames_plot,...
    'YTick',yticks(2:end),'YTickLabel',varCatNames(7:end));


saveas(gcf,fullfile(Savefolder,'missingness_on other_values.png'))
%%
%variable categories, used to label correlation plot axes

% calculate correlation between all factors and outcome variables
outCorr = ones(nOut,nVars); % correlation (assume 1 for categorical variables)
outCorrP = zeros(nOut,nVars); % correlation p-value
for ii=1:nOut % for each outcome variable
    for jj=1:nVars % for each possible factor which can be used to predict missing data
        if iscategorical(table2array(tableOutcomes(:,IDX(jj)))) % if variable is categorical, use Kruskal-Wallis
            idx = ~isnan(table2array(tableOutcomes(:,outIdx(ii)))) & ~isundefined(table2array(tableOutcomes(:,IDX(jj)))); %identify subjects with both present variable and present factor
            outCorrP(ii,jj) = kruskalwallis(table2array(tableOutcomes(idx,outIdx(ii))),table2array(tableOutcomes(idx,IDX(jj))),'off');
        else % if variable is continuous/ordinal, use Spearman
            idx = ~isnan(table2array(tableOutcomes(:,outIdx(ii)))) & ~isnan(table2array(tableOutcomes(:,IDX(jj)))); %identify subjects with both present variable and present factor
            [outCorr(ii,jj),outCorrP(ii,jj)] = corr(table2array(tableOutcomes(idx,outIdx(ii))),table2array(tableOutcomes(idx,IDX(jj))),'Type','Spearman');
        end
    end

    % if applicable, always include v0 as a correlating variable
    if any(outIdx(ii) == [87:91]) %handle EXPECT separately
        outCorr(ii,outIdx(ii)-6) = 1;
        outCorrP(ii,outIdx(ii)-6) = 0;
    elseif ~any(outIdx(ii) == [v0Idx,44,80:81,92]) %omit variables without a valid v0
        idx = find(v0Idx < outIdx(ii),1,'last');
        outCorr(ii,v0Idx(idx)-1) = 1;
        outCorrP(ii,v0Idx(idx)-1) = 0;
    end
end
clearvars ii jj idx

% identify the significantly correlating variables (and continuous/ordinal variables with high correlation)
outCorrP(isnan(outCorrP)) = 1;
outCorrSig = abs(outCorr) >= 0.6 & outCorrP <= 0.01;
%%
% plot variable correlations
hFig = figure('Position',[700,100,800,672]);
hAx = axes;
surf(outCorrP,cat(3,1-outCorrSig,1-outCorrSig,(2-outCorrSig)/2));
hAx.View = [0,90];
varCatNames_plot= ["Demographics",varCatNames(7:end)];

xticks = floor(movmedian([varCatIdx(7:end),size(presentDataCorrSig,2)],2)); %place variable category names in the middle of each category
xticks(1) = median(varCatIdx(1:7));

yticks = floor(movmedian([varCatIdx(7:end)-21,size(outCorr,1)],2));
set(hAx,'XLim',[1,size(outCorr,2)],'YLim',[1,size(outCorr,1)],'XTickLabelRotation',90,...
    'XTick',xticks,'XTickLabel',varCatNames_plot,...
    'YTick',yticks(2:end),'YTickLabel',varCatNames(7:end));

saveas(gcf,fullfile(Savefolder,'variable_correlations.png'))
%%

% impute missing data
outcomeRange = [zeros(19,2)+[0,45];... % PRI
    [0,45];... % delPRI
    [0,1];... % sigPRI
    [1,7];... % PGIC
    zeros(19,2)+[0,5];... % QPLP
    zeros(19,2)+[0,10];... % NRSPLP
    zeros(5,2)+[-1,1];... % EuroQoL
    zeros(5,2)+[0,24];... % PCS
    zeros(5,2)+[0,70];... % PDI
    zeros(5,2)+[0,6];... % PHQ
    zeros(5,2)+[0,12];... % PSEQ
    zeros(2,2)+[0,42];... % HCCQ, need to check
    zeros(10,2)+[0,10];... % EXPECT
    [3,18];... % OAT
    zeros(5,2)+[0,6];... % PPIPLP
    zeros(19,2)+[1,6];... % telescoping
    zeros(19,2)+[0,10];... % stump pain
    zeros(19,2)+[0,10];... % pain interference with work
    zeros(19,2)+[0,10];... % pain interference with ADLs
    zeros(19,2)+[0,10];... % pain interference with sleep
    zeros(5,2)+[0,7];... % pain frequency, need to check
    zeros(19,2)+[0,10];...% PLS
    zeros(19,2)+[0,10]]; % PM


outcomeInteger = [true(22,1);... % PRI, delPRI, sigPRI, PGIC
    false(19,1);... % QPLP
    true(19,1);... %NRSPLP
    false(5,1);...%EuroQoL
    true(22,1);... %PCS, PDI, PHQ, PSEQ, HCCQ
    [true(4,1);false();true(4,1);false()];... %EXPECT
    true(144,1)]; %OAT, PPIPLP, telescoping, stump pain, pain interference with work/ADLs/sleep, pain frequency, PM,PLS
%%
nImputation = 50;
tableOutcomesSI = cell(1,nImputation);
for nn = 1:nImputation
    tableOutcomesSI{nn} = tableOutcomes;
end
fileID = fopen(fullfile(Savefolder,'imputation_models.txt'),'w');
warning('off','stats:LinearModel:RankDefDesignMat');
hWait = waitbar(0);

for ii=1:nOut % for each outcome variable
    waitbar((ii-1)/nOut,hWait,sprintf('Imputing data for %s',varNames{outIdx(ii)}));
    A = table2array(tableOutcomes(:,outIdx(ii)));
    missingIdx = find(isnan(A)); % identify the missing data
    for mm = missingIdx' % for each missing datum
        modelIdx = [false,outCorrSig(ii,:) & presentData(mm,:)]; % choose terms to be included in the model, excluding subject, based on significance of correlation and presence of data
        modelIdx(2) = false; % exclude treatment as a model term - only data of the same treatment will be fit to the model
        modelIdx = [find(modelIdx),nDemo+1+ii]; % include the current outcome variable as the last model term
        T = tableOutcomes(factorsFixed(:,1) == factorsFixed(mm,1),modelIdx); % model outcome based on other data with the same treatment
        F = fitlm(T);

        % ensure the model degrees of freedom is at least equal to number of model coefficients, to ensure decent fit
        while F.DFE < F.NumCoefficients 
            [~,idx] = sort(presentDataCount(modelIdx(1:end-1)-1)); %sort the variables from least to most available data
            modelIdx(idx(1)) = []; %remove the variable with the most missing data
            T = tableOutcomes(factorsFixed(:,1) == factorsFixed(mm,1),modelIdx); % refit the model
            F = fitlm(T);
        end

        % ensure there is at least one instance of categorical variables to model (otherwise model coefficients are undefined)
        for cc = find(F.VariableInfo.IsCategorical') 
            if all(isnan(table2array(T(table2array(T(:,cc)) == table2array(tableOutcomes(mm,modelIdx(cc))),end))))
                modelIdx(cc) = 0; %otherwise, remove this term from the model
            end
        end
        modelIdx(modelIdx==0) = [];
        T = tableOutcomes(factorsFixed(:,1) == factorsFixed(mm,1),modelIdx); % refit the model
        F = fitlm(T);
        fprintf('%s %s model: %s\n',varNames{outIdx(ii)},factorsUsers(mm),F.Formula.LinearPredictor); % print model to Command Window for verification
        fprintf(fileID,'%s %s model: %s\n',varNames{outIdx(ii)},factorsUsers(mm),F.Formula.LinearPredictor);
        % model the mean imputation value
        E = F.Coefficients.Estimate; % extract the model coefficients
        impValMu = E(1); % add the intercept
        cc = 0;
        for vv=1:length(F.VariableNames)-1
            if F.VariableInfo.IsCategorical(vv) % if the variable is categorical, identify which "dummy" variable to add
                U = table2array(unique(tableOutcomes(:,modelIdx(vv)))); % idenfity all unique values for categorical variable
                U(isundefined(U)) = []; % remove undefined category, if present
                idx = find(U == table2array(tableOutcomes(mm,modelIdx(vv))))-1; % identify which categorical variable should be used
                if idx > 0 % if not the assumed baseline category
                    impValMu = impValMu + E(1+vv+cc+idx-1); % add the value of the appropriate "dummy" variable
                end
                cc = cc + length(U)-2; % add an offset to account for all dummy variables
            else % if the variable is continuous/ordinal, multiply the variable by its coefficient
                impValMu = impValMu + table2array(tableOutcomes(mm,modelIdx(vv)))*E(1+vv+cc);
            end
        end

        % check if the mean imputation value is within the range of other existing values
        if impValMu < outcomeRange(ii,1) || impValMu > outcomeRange(ii,2)
%             fprintf('%s %s mean (%f) outside of normal range (%d/%d).\n',varNames{outIdx(ii)},factorsUsers(mm),impValMu,outcomeRange(ii,1),outcomeRange(ii,2));
            impValMu = min(max(impValMu,outcomeRange(ii,1)),outcomeRange(ii,2)); %otherwise, adjust the mean imputation value
        end
        
        if range(F.Residuals.Raw)== 0
            R = fitdist(F.Residuals.Raw,'Kernel');
            fprintf('\t test \t')
            
        else
            % model the residuals
            R = truncate(fitdist(F.Residuals.Raw,'Kernel'),-range(F.Residuals.Raw),range(F.Residuals.Raw));
        end

        % impute the data and check that it is within the appropriate range
        if outcomeInteger(ii) % if existing values are integers
            impVal = round(impValMu + random(R,1,nImputation));
            flag = impVal < outcomeRange(ii,1) | impVal > outcomeRange(ii,2);
            while any(flag) %if any imputed data are out of range, re-impute those values
                impVal(flag) = round(impValMu +random(R,1,sum(flag)));
                flag = impVal < outcomeRange(ii,1) | impVal > outcomeRange(ii,2);
            end
        else % if existing values are not integers
            impVal = impValMu + random(R,1,nImputation);
            flag = impVal < outcomeRange(ii,1) | impVal > outcomeRange(ii,2);
            while any(flag) %if any imputed data are out of range, re-impute those values
                impVal(flag) = impValMu +random(R,1,sum(flag));
                flag = impVal < outcomeRange(ii,1) | impVal > outcomeRange(ii,2);
            end
        end
%         fprintf('Imputed values range: %f to %f\n',min(impVal),max(impVal));

        AA = tableOutcomes(mm,21:36);
        % save the imputed data
        for nn=1:nImputation
            tableOutcomesSI{nn}(mm,outIdx(ii)) = table(impVal(nn));
        end
    end
end
warning('on','stats:LinearModel:RankDefDesignMat');
fclose(fileID)
close(hWait)
%
% calculate significant PRI improvement and EXPECT means
sigImprove = 0.5; % required improvement for clinical relevance
for nn=1:nImputation
    tableOutcomesSI{nn}.delPRI = tableOutcomesSI{nn}.PRIv0 - tableOutcomesSI{nn}.PRIv15;
    tableOutcomesSI{nn}.sigPRI = tableOutcomesSI{nn}.delPRI >= tableOutcomesSI{nn}.PRIv0*sigImprove;
    tableOutcomesSI{nn}.EXPECTv0mean = mean([tableOutcomesSI{nn}.EXPECTv0Q2,tableOutcomesSI{nn}.EXPECTv0Q3,tableOutcomesSI{nn}.EXPECTv0Q4],2);
    tableOutcomesSI{nn}.EXPECTv1mean = mean([tableOutcomesSI{nn}.EXPECTv1Q2,tableOutcomesSI{nn}.EXPECTv1Q3,tableOutcomesSI{nn}.EXPECTv1Q4],2);
end
nIter = 1E4;

clearvars A cc E F flag hWait hAx hFig idx IDX ii impVal impValMu modelIdx missingIdx mm nn R T U vv
F = findall(0,'type','figure','tag','TMWWaitbar');
delete(F)