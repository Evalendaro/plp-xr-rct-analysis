%%
%Clinically meaningful PRI reduction (50%) ITT

wt=0;

for iter=1:length(tableOutcomesSI)
    sigImpr(:,iter)=tableOutcomesSI{iter}.PRIv0-tableOutcomesSI{iter}.PRIv15>=tableOutcomesSI{iter}.PRIv0/2;
end
    

try
    for ii=1:nImputation
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),sigImpr(:,ii))),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~sigImpr(:,ii)));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),sigImpr(:,ii))),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~sigImpr(:,ii)))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end

    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    
    fprintf('PMI significant PRI improvement: %f ± %f / %d \t %f %% (percent improvemnt)\n',T_mu(1,1),T_SD(1,1),nPMIusers,T_mu(1,1)/nPMIusers*100);
    fprintf('PME significant PRI improvement: %f ± %f / %d \t %f %% (percent improvemnt)\n',T_mu(2,1),T_SD(2,1),nPMEusers,T_mu(2,1)/nPMEusers*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    
    wt=wt+1;
    name_row_table(wt)="Sig PRI reduction (50%) ITT";

    
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));


catch exception
    disp('Could not run significant PRI analysis, skipping...')
end

%%
%Clinically meaningful PRI reduction (50%) Per Protocol
%idxPP = and((presentData(:,find(matches(varNames,'sigPRI'))-1)),PPlogical);

idxPP = and((presentData(:,find(matches(varNames,'PRIv0'))-1)),tableOutcomes.PP =='1');


sigImprPP=tableOutcomes.PRIv0-tableOutcomes.PRIv15>=tableOutcomes.PRIv0/2;


%tableOutcomes.PRIv0(logical(factorsFixed(:,1)) & logical(factorsFixed(:,3))) %PME
% Fisher's Exact Test

nPME = sum(and(logical(factorsFixed(:,1)), logical(factorsFixed(:,3))));
nPMI = sum(and(~logical(factorsFixed(:,1)), logical(factorsFixed(:,3))));

T = [sum(and(~logical(factorsFixed(idxPP,1)),logical(sigImprPP(idxPP,1)))),... %PMI, improvement
    sum(and(~logical(factorsFixed(idxPP,1)),~logical(sigImprPP(idxPP,1))));... %PMI, no improvement
    sum(and(logical(factorsFixed(idxPP,1)),logical(sigImprPP(idxPP,1)))),... %PME, improvement
    sum(and(logical(factorsFixed(idxPP,1)),~logical(sigImprPP(idxPP,1))))]; %PMI, no improvement
[~,FETpval,FETstats] = fishertest(T);



T_mu = mean(T,3);
T_SD = std(T,[],3);
oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
fprintf('PME significant PRI improvement: %d / %d \t %f %% (percent improvemnt)\n',T(2,1),nPME,T_mu(2,1)/nPME*100);
fprintf('PMI significant PRI improvement: %d / %d \t %f %% (percent improvemnt)\n',T(1,1),nPMI,T_mu(1,1)/nPMI*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
fprintf('p-value: %f\n\n',FETpval);

wt=wt+1;
name_row_table(wt)="Sig PRI reduction (50%) PP ";

numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPME),")");
numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMI),")");
changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPME*100,1),'%05.1f'),"%");
changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMI*100,1),'%05.1f'),"%");
treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));





%% QPLP: telescoping improvement
conds = {'telescopingv15','telescopingFU1','telescopingFU3','telescopingFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        patientPME = tableOutcomesSI{ii}.Treatment == '1';
        patientPMI = tableOutcomesSI{ii}.Treatment == '0';

        patients_with_telescoping_PME(ii) = sum((table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'telescopingv0'))) <6);
        patients_without_telescoping_PME(ii) = sum((table2array(tableOutcomesSI{ii}(logical(factorsFixed(:,1)),'telescopingv0'))) == 6);
        patients_with_telescoping_PMI(ii) = sum((table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'telescopingv0'))) <6);
        patients_without_telescoping_PMI(ii) = sum((table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'telescopingv0'))) == 6);


%         patients_without_telescoping_PMI(ii) = sum((table2array(tableOutcomesSI{ii}(~logical(factorsFixed(:,1)),'telescopingv0'))) == 6);
        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'telescopingv0'))) > 0; % determine if lenght has increased
        Y = (table2array(tableOutcomesSI{ii}(:,'telescopingv0'))) == 6;
        X_PME=and(patientPME,~Y);
        X_PMI=and(patientPMI,~Y);
        
%         %Fisher's Exact Test
%         T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
%             sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
%             sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
%             sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
%         [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
        
        %Fisher's Exact Test version 2
        T(:,:,ii) = [sum(and(X_PMI,X)),... %PMI, improvement
            sum(and(X_PMI,~X));... %PMI, no improvement
            sum(and(X_PME,X)),... %PME, improvement
            sum(and(X_PME,~X))]; %PME, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    
    nPME= round(mean(patients_with_telescoping_PME));
    notPME= round(mean(patients_without_telescoping_PME));
    nPMI= round(mean(patients_with_telescoping_PMI));
    notPMI= round(mean(patients_without_telescoping_PMI));
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
%     oddsratio_mean=mean((T(1,1,:).*T(2,2,:))./(T(1,2,:).*T(2,1,:)),3);
%     oddsratio_std=std((T(1,1,:).*T(2,2,:))./(T(1,2,:).*T(2,1,:)),3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI telescoping improvement %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMI,T_mu(1,1)/nPMI*100);
    fprintf('PME telescoping improvement %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPME,T_mu(2,1)/nPME*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("Telescoping improvement ITT ", conds{cc});

    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPME),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMI),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPME*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMI*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));
end

%% telescoping worse
conds = {'telescopingv15','telescopingFU1','telescopingFU3','telescopingFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        

        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'telescopingv0'))) < 0; % determine if lenght has increased

        
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI telescoping worsening %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMIusers,T_mu(1,1)/nPMIusers*100);
    fprintf('PME telescoping worsening %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPMEusers,T_mu(2,1)/nPMEusers*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("Telescoping worse ITT ", conds{cc});

    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));

end

%% telescoping stable
conds = {'telescopingv15','telescopingFU1','telescopingFU3','telescopingFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        

        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'telescopingv0'))) == 0; % determine if lenght has increased

        
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI telescoping stable %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMIusers,T_mu(1,1)/nPMIusers*100);
    fprintf('PME telescoping stable %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPMEusers,T_mu(2,1)/nPMEusers*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("Telescoping stable ITT ", conds{cc});


    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));
end
%%
%QPLP:freq improvement
conds = {'painFreqv15','painFreqFU1','painFreqFU3','painFreqFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'painFreqv0'))) > 0; % determine if pain frequency reduced
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI freq improvement %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMIusers);
    fprintf('PME freq improvement %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPMEusers);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("freq improvement ITT ", conds{cc});

    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));
end

%% QPLP: freq worse
%QPLP:freq
conds = {'painFreqv15','painFreqFU1','painFreqFU3','painFreqFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'painFreqv0'))) < 0; % determine if pain frequency reduced
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI freq worsening %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMIusers,T_mu(1,1)/nPMIusers*100);
    fprintf('PME freq worsening %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPMEusers,T_mu(2,1)/nPMEusers*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("freq worse ITT ", conds{cc});

    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));
end
%% QPLP: freq stable
%QPLP:freq
conds = {'painFreqv15','painFreqFU1','painFreqFU3','painFreqFU6'};

for cc=1:length(conds)
    for ii=1:nImputation
        X = (table2array(tableOutcomesSI{ii}(:,conds{cc})) - table2array(tableOutcomesSI{ii}(:,'painFreqv0'))) == 0; % determine if pain frequency reduced
        % Fisher's Exact Test
        T(:,:,ii) = [sum(and(~logical(factorsFixed(:,1)),X)),... %PMI, improvement
            sum(and(~logical(factorsFixed(:,1)),~X));... %PMI, no improvement
            sum(and(logical(factorsFixed(:,1)),X)),... %PME, improvement
            sum(and(logical(factorsFixed(:,1)),~X))]; %PMI, no improvement
        [~,FETpval(ii),FETstats(ii)] = fishertest(T(:,:,ii));
    end
    T_mu = mean(T,3);
    T_SD = std(T,[],3);
    oddsratio_mean=mean((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),3);
    oddsratio_std=std((T(2,1,:).*T(1,2,:))./(T(1,1,:).*T(2,2,:)),[],3);
    fprintf('PMI freq stable %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(1,1),T_SD(1,1),nPMIusers,T_mu(1,1)/nPMIusers*100);
    fprintf('PME freq stable %s: %f ± %f / %d \t %f %% (percent improvemnt)\n',conds{cc},T_mu(2,1),T_SD(2,1),nPMEusers,T_mu(2,1)/nPMEusers*100);
    fprintf('Odds Ratio: %f± %f \n',oddsratio_mean,oddsratio_std);
    fprintf('p-value: %f ± %f\n\n',mean(FETpval),std(FETpval));
    wt=wt+1;
    name_row_table(wt)=strcat("freq stable ITT ", conds{cc});

    numb_PME(wt)=strcat(num2str(round((T_mu(2,1)),2),'%05.2f'),"±",num2str(round((T_SD(2,1)),2),'%05.2f')," (",num2str(nPMEusers),")");
    numb_PMI(wt)=strcat(num2str(round((T_mu(1,1)),2),'%05.2f'),"±",num2str(round((T_SD(1,1)),2),'%05.2f')," (",num2str(nPMIusers),")");
    changePME(wt)=strcat(num2str(round(T_mu(2,1)/nPMEusers*100,1),'%05.1f'),"%");
    changePMI(wt)=strcat(num2str(round(T_mu(1,1)/nPMIusers*100,1),'%05.1f'),"%");
    treat_effect(wt)=strcat(num2str(round(oddsratio_mean,2),'%05.2f'),"±",num2str(round(oddsratio_std,2),'%05.2f'));
    p_val(wt)=strcat(num2str(round(mean(FETpval),2),'%05.2f'),"±",num2str(round(std(FETpval),2),'%05.2f'));
end


Odd_ratio_table = table(name_row_table',numb_PME', changePME',numb_PMI',changePMI',treat_effect',p_val',...
    'VariableNames',{'name_row_table','# patients PME','% change PME','# patients PMI','% change PMI','Odd ratio','p-value'});


clear wt name_row_table numb_PME changePME numb_PMI changePMI treat_effect p_val
