%#ok<*SAGROW> 

% load data
% determine the folder that this MATLAB scrips is saved in. Ensure that the outcomes Excel file is also located in this folder


% fixed and demographic factors
factorsUsers        = readmatrix(file,'Sheet','Primary Analysis','Range','A3:A83','OutputType','string');   %subject ID
factorsFixed        = readmatrix(file,'Sheet','Primary Analysis','Range','B3:G83');                         %Treatment, FAS, PP, amputation (arm/leg), NRS PLP, significant pain
demoCenter          = readmatrix(file,'Sheet','Demographics','Range','F3:F83','OutputType','string');       %research center
demoPhysical        = readmatrix(file,'Sheet','Demographics','Range','G3:I83');                             %age, height, weight
demoGender          = readmatrix(file,'Sheet','Demographics','Range','J3:J83','OutputType','string');       %gender
demoTime            = readmatrix(file,'Sheet','Demographics','Range','K3:L83');                             %time since amputation, time since PLP
demoAmputation      = readmatrix(file,'Sheet','Demographics','Range','M3:P83','OutputType','string');       %Amputation reason, amputation length, amputation side, bilateral
demoTreatmentFreq   = readmatrix(file,'Sheet','Demographics','Range','Q3:Q83','OutputType','string');       %treatment frequency
demoTreatment       = readmatrix(file,'Sheet','Demographics','Range','R3:R83');                             %months since previous treatment
demoMedication      = readmatrix(file,'Sheet','Demographics','Range','S3:S83');                             %time on medication
demoProsthesisType  = readmatrix(file,'Sheet','Demographics','Range','T3:T83','OutputType','string');       %type of prosthesis
demoProsthesis      = readmatrix(file,'Sheet','Demographics','Range','U3:V83');                             %time with current prosthesis, daily prosthesis use

% primary analyses
dataPRI             = readmatrix(file,'Sheet','Primary Analysis','Range','H3:Z83');                         %Pain Rating Index

% secondary analyses
dataPGIC            = readmatrix(file,'Sheet','Secondary Analysis','Range','L3:L83');                       %Patients' Global Impression of Change
dataDelPRI          = dataPRI(:,1) - dataPRI(:,16); %change in PRI from v0 to v15
dataSigPRI          = readmatrix(file,'Sheet','Secondary Analysis','Range','M3:M83'); %significant reduction (50%) in PRI from v0 to v15
dataSigPRI(isnan(dataDelPRI)) = NaN; %replace default 0s with NaNs, where appropriate
dataQPLP_WPDI       = readmatrix(file,'Sheet','Secondary Analysis','Range','N3:AF83');                       %Questionnaire for Phantom Limb Pain: Weighted Pain Distribution Index
dataNRS_PLP         = readmatrix(file,'Sheet','Secondary Analysis','Range','AG3:AY83');                       %Questionnaire for Phantom Limb Pain: PLP intensity

% exploratory analyses
dataEuroQoL         = readmatrix(file,'Sheet','Exploratory Analysis','Range','H3:L83');                     %EuroQoL-5D-5L
dataPCS             = readmatrix(file,'Sheet','Exploratory Analysis','Range','M3:Q83');                     %Pain Catastrophizing Scale
dataPDI             = readmatrix(file,'Sheet','Exploratory Analysis','Range','R3:V83');                     %Pain Disability Index
dataPHQ             = readmatrix(file,'Sheet','Exploratory Analysis','Range','W3:AA83');                    %Patient Health Questionnaire
dataPSEQ            = readmatrix(file,'Sheet','Exploratory Analysis','Range','AB3:AF83');                   %Pain Self-Efficacy Questionnaire
dataHCCQ            = readmatrix(file,'Sheet','Exploratory Analysis','Range','AG3:AH83');                   %Health Care Climate Questionnaire
dataEXPECT          = readmatrix(file,'Sheet','Exploratory Analysis','Range','AI3:AR83');                   %Expectations for Complementary and Alternative Medicine Treatments
dataOAT             = readmatrix(file,'Sheet','Exploratory Analysis','Range','AS3:AS83');                   %Opinion About Treatment
dataPPI_PLP         = readmatrix(file,'Sheet','Exploratory Analysis','Range','AT3:AX83');                   %Questionnaire for Phantom Limb Pain: PLP intensity on Present Pain Intensity scale
dataTelescoping     = readmatrix(file,'Sheet','Exploratory Analysis','Range','AY3:BQ83');                   %Questionnaire for Phantom Limb Pain: Telescoping
dataPainLocation    = readmatrix(file,'Sheet','Exploratory Analysis','Range','BR3:CJ83','OutputType','string'); %Questionnaire for Phantom Limb Pain: Pain locations
dataStumpNRS        = readmatrix(file,'Sheet','Exploratory Analysis','Range','CK3:DC83');                   %Questionnaire for Phantom Limb Pain: Stump pain
dataPainWork        = readmatrix(file,'Sheet','Exploratory Analysis','Range','DD3:DV83');                   %Questionnaire for Phantom Limb Pain: Pain interference with work
dataPainADLs        = readmatrix(file,'Sheet','Exploratory Analysis','Range','DW3:EO83');                   %Questionnaire for Phantom Limb Pain: Pain interference with daily life activities
dataPainSleep       = readmatrix(file,'Sheet','Exploratory Analysis','Range','EP3:FH83');                   %Questionnaire for Phantom Limb Pain: Pain interference with sleep
dataPainQualities   = readmatrix(file,'Sheet','Exploratory Analysis','Range','FI3:FM83','OutputType','string'); %Questionnaire for Phantom Limb Pain: Pain qualities from the McGill Questionnaire
dataPainFrequency   = readmatrix(file,'Sheet','Exploratory Analysis','Range','FN3:FR83');                   %Questionnaire for Phantom Limb Pain: Pain frequency
dataPM              = readmatrix(file,'Sheet','Exploratory Analysis','Range','FS3:GK83');                   %Questionnaire for Phantom Limb Pain: phantom movements
dataPLS             = readmatrix(file,'Sheet','Exploratory Analysis','Range','GL3:HD83');                   %Questionnaire for Phantom Limb Pain: phantom sensations



% remove data from URI10, whose laptop was stolen and thus no usable data were collected
idx = find(strcmp(factorsUsers,'URI10')); %#ok<NASGU> 
vars = who('data*','demo*','factors*'); %identify all variables starting with 'data', 'demo', or 'factors'

for ii=1:length(vars) %for each variable
    eval(sprintf('%s(idx,:) = [];',vars{ii})); %remove row idx from each variable
end
clearvars ii idx vars

% save the numbers of users
nUsers = length(factorsUsers);          %total number of users
nPMEusers = sum(factorsFixed(:,1));     %number of users with PME treatment (1)
nPMIusers = sum(~factorsFixed(:,1));    %number of users with PMI treatment (0)

% format data
% save variable names
varNames = {'User','Treatment','FAS','PP','Center','Age','Height','Weight','Gender','timeAmp','timePLP',...
    'ampLocation','ampReason','ampLength','ampSide','ampBilateral','treatFreq','timePrevTreat','timeMeds','prostType','timeProst','dailyProst',...
    'PRIv0','PRIv1','PRIv2','PRIv3','PRIv4','PRIv5','PRIv6','PRIv7','PRIv8','PRIv9','PRIv10','PRIv11','PRIv12','PRIv13','PRIv14','PRIv15','PRIFU1','PRIFU3','PRIFU6',...
    'delPRI','sigPRI','PGIC',...
    'QPLPv0','QPLPv1','QPLPv2','QPLPv3','QPLPv4','QPLPv5','QPLPv6','QPLPv7','QPLPv8','QPLPv9','QPLPv10','QPLPv11','QPLPv12','QPLPv13','QPLPv14','QPLPv15','QPLPFU1','QPLPFU3','QPLPFU6',...
    'NRSPLPv0','NRSPLPv1','NRSPLPv2','NRSPLPv3','NRSPLPv4','NRSPLPv5','NRSPLPv6','NRSPLPv7','NRSPLPv8','NRSPLPv9','NRSPLPv10','NRSPLPv11','NRSPLPv12','NRSPLPv13','NRSPLPv14','NRSPLPv15','NRSPLPFU1','NRSPLPFU3','NRSPLPFU6',...
    'EuroQoLv0','EuroQoLv15','EuroQoLFU1','EuroQoLFU3','EuroQoLFU6',...
    'PCSv0','PCSv15','PCSFU1','PCSFU3','PCSFU6',...
    'PDIv0','PDIv15','PDIFU1','PDIFU3','PDIFU6',...
    'PHQv0','PHQv15','PHQFU1','PHQFU3','PHQFU6',...
    'PSEQv0','PSEQv15','PSEQFU1','PSEQFU3','PSEQFU6',...
    'HCCQv1','HCCQv15',...
    'EXPECTv0Q1','EXPECTv0Q2','EXPECTv0Q3','EXPECTv0Q4','EXPECTv0mean',...
    'EXPECTv1Q1','EXPECTv1Q2','EXPECTv1Q3','EXPECTv1Q4','EXPECTv1mean',...
    'OATv15',...
    'PPIPLPv0','PPIPLPv15','PPIPLPFU1','PPIPLPFU3','PPIPLPFU6',...
    'telescopingv0','telescopingv1','telescopingv2','telescopingv3','telescopingv4','telescopingv5','telescopingv6','telescopingv7','telescopingv8','telescopingv9','telescopingv10','telescopingv11','telescopingv12','telescopingv13','telescopingv14','telescopingv15','telescopingFU1','telescopingFU3','telescopingFU6',...
    'stumpPainv0','stumpPainv1','stumpPainv2','stumpPainv3','stumpPainv4','stumpPainv5','stumpPainv6','stumpPainv7','stumpPainv8','stumpPainv9','stumpPainv10','stumpPainv11','stumpPainv12','stumpPainv13','stumpPainv14','stumpPainv15','stumpPainFU1','stumpPainFU3','stumpPainFU6',...
    'painWorkv0','painWorkv1','painWorkv2','painWorkv3','painWorkv4','painWorkv5','painWorkv6','painWorkv7','painWorkv8','painWorkv9','painWorkv10','painWorkv11','painWorkv12','painWorkv13','painWorkv14','painWorkv15','painWorkFU1','painWorkFU3','painWorkFU6',...
    'painADLv0','painADLv1','painADLv2','painADLv3','painADLv4','painADLv5','painADLv6','painADLv7','painADLv8','painADLv9','painADLv10','painADLv11','painADLv12','painADLv13','painADLv14','painADLv15','painADLFU1','painADLFU3','painADLFU6',...
    'painSleepv0','painSleepv1','painSleepv2','painSleepv3','painSleepv4','painSleepv5','painSleepv6','painSleepv7','painSleepv8','painSleepv9','painSleepv10','painSleepv11','painSleepv12','painSleepv13','painSleepv14','painSleepv15','painSleepFU1','painSleepFU3','painSleepFU6',...
    'painFreqv0','painFreqv15','painFreqFU1','painFreqFU3','painFreqFU6',...
    'PLSv0','PLSv1','PLSv2','PLSv3','PLSv4','PLSv5','PLSv6','PLSv7','PLSv8','PLSv9','PLSv10','PLSv11','PLSv12','PLSv13','PLSv14','PLSv15','PLSFU1','PLSFU3','PLSFU6',...
    'PMv0','PMv1','PMv2','PMv3','PMv4','PMv5','PMv6','PMv7','PMv8','PMv9','PMv10','PMv11','PMv12','PMv13','PMv14','PMv15','PMFU1','PMFU3','PMFU6'};

% load and format visit and follow-up data into a single outcomes table
tableOutcomes = table(...
    categorical(factorsUsers),...           %user name
    categorical(factorsFixed(:,1)),...      %treatment
    categorical(factorsFixed(:,2)),...      %FAS group
    categorical(factorsFixed(:,3)),...      %PP group
    categorical(demoCenter(:,1)),...        %center
    demoPhysical(:,1),...                   %age
    demoPhysical(:,2),...                   %height
    demoPhysical(:,3),...                   %weight
    categorical(demoGender(:,1)),...        %gender
    demoTime(:,1),...                       %time since amputation
    demoTime(:,2),...                       %time since PLP
    categorical(factorsFixed(:,4)),...      %amputation location (upper/lower)
    categorical(demoAmputation(:,1)),...    %reason for amputation
    categorical(demoAmputation(:,2)),...    %amputation length
    categorical(demoAmputation(:,3)),...    %treated side
    categorical(demoAmputation(:,4)),...    %bilateral
    categorical(demoTreatmentFreq(:,1)),... %treatment frequency
    demoTreatment(:,1),...                  %months since previous treatment
    demoMedication(:,1),...                 %time on current medication
    categorical(demoProsthesisType(:,1)),...%prosthesis type
    demoProsthesis(:,1),...                 %time with current prosthesis
    demoProsthesis(:,2),...                 %daily prosthesis use
    dataPRI(:,1),...                        %PRI v0
    dataPRI(:,2),...                        %PRI v1
    dataPRI(:,3),...                        %PRI v2
    dataPRI(:,4),...                        %PRI v3
    dataPRI(:,5),...                        %PRI v4
    dataPRI(:,6),...                        %PRI v5
    dataPRI(:,7),...                        %PRI v6
    dataPRI(:,8),...                        %PRI v7
    dataPRI(:,9),...                        %PRI v8
    dataPRI(:,10),...                       %PRI v9
    dataPRI(:,11),...                       %PRI v10
    dataPRI(:,12),...                       %PRI v11
    dataPRI(:,13),...                       %PRI v12
    dataPRI(:,14),...                       %PRI v13
    dataPRI(:,15),...                       %PRI v14
    dataPRI(:,16),...                       %PRI v15
    dataPRI(:,17),...                       %PRI FU1
    dataPRI(:,18),...                       %PRI FU3
    dataPRI(:,19),...                       %PRI FU6
    dataDelPRI(:,1),...                     %change between v0 and v15 (placeholder, calculated in later)
    dataSigPRI(:,1),...                     %significant change in PRI v15 (placeholder, calculated in later)
    dataPGIC(:,1),...                       %PGIC
    dataQPLP_WPDI(:,1),...                        %QPLP_WPDI v0
    dataQPLP_WPDI(:,2),...                        %QPLP_WPDI v1
    dataQPLP_WPDI(:,3),...                        %QPLP_WPDI v2
    dataQPLP_WPDI(:,4),...                        %QPLP_WPDI v3
    dataQPLP_WPDI(:,5),...                        %QPLP_WPDI v4
    dataQPLP_WPDI(:,6),...                        %QPLP_WPDI v5
    dataQPLP_WPDI(:,7),...                        %QPLP_WPDI v6
    dataQPLP_WPDI(:,8),...                        %QPLP_WPDI v7
    dataQPLP_WPDI(:,9),...                        %QPLP_WPDI v8
    dataQPLP_WPDI(:,10),...                       %QPLP_WPDI v9
    dataQPLP_WPDI(:,11),...                       %QPLP_WPDI v10
    dataQPLP_WPDI(:,12),...                       %QPLP_WPDI v11
    dataQPLP_WPDI(:,13),...                       %QPLP_WPDI v12
    dataQPLP_WPDI(:,14),...                       %QPLP_WPDI v13
    dataQPLP_WPDI(:,15),...                       %QPLP_WPDI v14
    dataQPLP_WPDI(:,16),...                       %QPLP_WPDI v15
    dataQPLP_WPDI(:,17),...                       %QPLP_WPDI FU1
    dataQPLP_WPDI(:,18),...                       %QPLP_WPDI FU3
    dataQPLP_WPDI(:,19),...                       %QPLP_WPDI FU6
    dataNRS_PLP(:,1),...                        %NRS_PLPv0
    dataNRS_PLP(:,2),...                        %NRS_PLPv1
    dataNRS_PLP(:,3),...                        %NRS_PLPv2
    dataNRS_PLP(:,4),...                        %NRS_PLPv3
    dataNRS_PLP(:,5),...                        %NRS_PLPv4
    dataNRS_PLP(:,6),...                        %NRS_PLPv5
    dataNRS_PLP(:,7),...                        %NRS_PLPv6
    dataNRS_PLP(:,8),...                        %NRS_PLPv7
    dataNRS_PLP(:,9),...                        %NRS_PLPv8
    dataNRS_PLP(:,10),...                       %NRS_PLPv9
    dataNRS_PLP(:,11),...                       %NRS_PLPv10
    dataNRS_PLP(:,12),...                       %NRS_PLPv11
    dataNRS_PLP(:,13),...                       %NRS_PLPv12
    dataNRS_PLP(:,14),...                       %NRS_PLPv13
    dataNRS_PLP(:,15),...                       %NRS_PLPv14
    dataNRS_PLP(:,16),...                       %NRS_PLPv15
    dataNRS_PLP(:,17),...                       %NRS_PLPFU1
    dataNRS_PLP(:,18),...                       %NRS_PLPFU3
    dataNRS_PLP(:,19),...                       %NRS_PLPFU6
    dataEuroQoL(:,1),...                    %EuroQoL v0
    dataEuroQoL(:,2),...                    %EuroQoL v15
    dataEuroQoL(:,3),...                    %EuroQoL FU1
    dataEuroQoL(:,4),...                    %EuroQoL FU3
    dataEuroQoL(:,5),...                    %EuroQoL FU6
    dataPCS(:,1),...                        %PCS v0
    dataPCS(:,2),...                        %PCS v15
    dataPCS(:,3),...                        %PCS FU1
    dataPCS(:,4),...                        %PCS FU3
    dataPCS(:,5),...                        %PCS FU6
    dataPDI(:,1),...                        %PDI v0
    dataPDI(:,2),...                        %PDI v15
    dataPDI(:,3),...                        %PDI FU1
    dataPDI(:,4),...                        %PDI FU3
    dataPDI(:,5),...                        %PDI FU6
    dataPHQ(:,1),...                        %PHQ v0
    dataPHQ(:,2),...                        %PHQ v15
    dataPHQ(:,3),...                        %PHQ FU1
    dataPHQ(:,4),...                        %PHQ FU3
    dataPHQ(:,5),...                        %PHQ FU6
    dataPSEQ(:,1),...                       %PSEQ v0
    dataPSEQ(:,2),...                       %PSEQ v15
    dataPSEQ(:,3),...                       %PSEQ FU1
    dataPSEQ(:,4),...                       %PSEQ FU3
    dataPSEQ(:,5),...                       %PSEQ FU6
    dataHCCQ(:,1),...                       %HCCQ v1
    dataHCCQ(:,2),...                       %HCCQ v15
    dataEXPECT(:,1),...                     %EXPECT v0 Q1
    dataEXPECT(:,2),...                     %EXPECT v0 Q2
    dataEXPECT(:,3),...                     %EXPECT v0 Q3
    dataEXPECT(:,4),...                     %EXPECT v0 Q4
    dataEXPECT(:,5),...                     %EXPECT v0 mean (placeholder, calculated in later)
    dataEXPECT(:,6),...                     %EXPECT v1 Q1
    dataEXPECT(:,7),...                     %EXPECT v1 Q2
    dataEXPECT(:,8),...                     %EXPECT v1 Q3
    dataEXPECT(:,9),...                     %EXPECT v1 Q4
    dataEXPECT(:,10),...                    %EXPECT v1 mean (placeholder, calculated in later)
    dataOAT(:,1),...                        %OAT v15
    dataPPI_PLP(:,1),...                    %PPI PLP v0
    dataPPI_PLP(:,2),...                    %PPI PLP v15
    dataPPI_PLP(:,3),...                    %PPI PLP FU1
    dataPPI_PLP(:,4),...                    %PPI PLP FU3
    dataPPI_PLP(:,5),...                    %PPI PLP FU6
    dataTelescoping(:,1),...                        %dataTelescopingv0
    dataTelescoping(:,2),...                        %dataTelescopingv1
    dataTelescoping(:,3),...                        %dataTelescopingv2
    dataTelescoping(:,4),...                        %dataTelescopingv3
    dataTelescoping(:,5),...                        %dataTelescopingv4
    dataTelescoping(:,6),...                        %dataTelescopingv5
    dataTelescoping(:,7),...                        %dataTelescopingv6
    dataTelescoping(:,8),...                        %dataTelescopingv7
    dataTelescoping(:,9),...                        %dataTelescopingv8
    dataTelescoping(:,10),...                       %dataTelescopingv9
    dataTelescoping(:,11),...                       %dataTelescopingv10
    dataTelescoping(:,12),...                       %dataTelescopingv11
    dataTelescoping(:,13),...                       %dataTelescopingv12
    dataTelescoping(:,14),...                       %dataTelescopingv13
    dataTelescoping(:,15),...                       %dataTelescopingv14
    dataTelescoping(:,16),...                       %dataTelescopingv15
    dataTelescoping(:,17),...                       %dataTelescopingFU1
    dataTelescoping(:,18),...                       %dataTelescopingFU3
    dataTelescoping(:,19),...                       %dataTelescopingFU6
    dataStumpNRS(:,1),...                        %dataStumpNRSv0
    dataStumpNRS(:,2),...                        %dataStumpNRSv1
    dataStumpNRS(:,3),...                        %dataStumpNRSv2
    dataStumpNRS(:,4),...                        %dataStumpNRSv3
    dataStumpNRS(:,5),...                        %dataStumpNRSv4
    dataStumpNRS(:,6),...                        %dataStumpNRSv5
    dataStumpNRS(:,7),...                        %dataStumpNRSv6
    dataStumpNRS(:,8),...                        %dataStumpNRSv7
    dataStumpNRS(:,9),...                        %dataStumpNRSv8
    dataStumpNRS(:,10),...                       %dataStumpNRSv9
    dataStumpNRS(:,11),...                       %dataStumpNRSv10
    dataStumpNRS(:,12),...                       %dataStumpNRSv11
    dataStumpNRS(:,13),...                       %dataStumpNRSv12
    dataStumpNRS(:,14),...                       %dataStumpNRSv13
    dataStumpNRS(:,15),...                       %dataStumpNRSv14
    dataStumpNRS(:,16),...                       %dataStumpNRSv15
    dataStumpNRS(:,17),...                       %dataStumpNRSFU1
    dataStumpNRS(:,18),...                       %dataStumpNRSFU3
    dataStumpNRS(:,19),...                       %dataStumpNRSFU6
    dataPainWork(:,1),...                        %dataPainWorkv0
    dataPainWork(:,2),...                        %dataPainWorkv1
    dataPainWork(:,3),...                        %dataPainWorkv2
    dataPainWork(:,4),...                        %dataPainWorkv3
    dataPainWork(:,5),...                        %dataPainWorkv4
    dataPainWork(:,6),...                        %dataPainWorkv5
    dataPainWork(:,7),...                        %dataPainWorkv6
    dataPainWork(:,8),...                        %dataPainWorkv7
    dataPainWork(:,9),...                        %dataPainWorkv8
    dataPainWork(:,10),...                       %dataPainWorkv9
    dataPainWork(:,11),...                       %dataPainWorkv10
    dataPainWork(:,12),...                       %dataPainWorkv11
    dataPainWork(:,13),...                       %dataPainWorkv12
    dataPainWork(:,14),...                       %dataPainWorkv13
    dataPainWork(:,15),...                       %dataPainWorkv14
    dataPainWork(:,16),...                       %dataPainWorkv15
    dataPainWork(:,17),...                       %dataPainWorkFU1
    dataPainWork(:,18),...                       %dataPainWorkFU3
    dataPainWork(:,19),...                       %dataPainWorkFU6
    dataPainADLs(:,1),...                        %dataPainADLsv0
    dataPainADLs(:,2),...                        %dataPainADLsv1
    dataPainADLs(:,3),...                        %dataPainADLsv2
    dataPainADLs(:,4),...                        %dataPainADLsv3
    dataPainADLs(:,5),...                        %dataPainADLsv4
    dataPainADLs(:,6),...                        %dataPainADLsv5
    dataPainADLs(:,7),...                        %dataPainADLsv6
    dataPainADLs(:,8),...                        %dataPainADLsv7
    dataPainADLs(:,9),...                        %dataPainADLsv8
    dataPainADLs(:,10),...                       %dataPainADLsv9
    dataPainADLs(:,11),...                       %dataPainADLsv10
    dataPainADLs(:,12),...                       %dataPainADLsv11
    dataPainADLs(:,13),...                       %dataPainADLsv12
    dataPainADLs(:,14),...                       %dataPainADLsv13
    dataPainADLs(:,15),...                       %dataPainADLsv14
    dataPainADLs(:,16),...                       %dataPainADLsv15
    dataPainADLs(:,17),...                       %dataPainADLsFU1
    dataPainADLs(:,18),...                       %dataPainADLsFU3
    dataPainADLs(:,19),...                       %dataPainADLsFU6
    dataPainSleep(:,1),...                        %dataPainSleepv0
    dataPainSleep(:,2),...                        %dataPainSleepv1
    dataPainSleep(:,3),...                        %dataPainSleepv2
    dataPainSleep(:,4),...                        %dataPainSleepv3
    dataPainSleep(:,5),...                        %dataPainSleepv4
    dataPainSleep(:,6),...                        %dataPainSleepv5
    dataPainSleep(:,7),...                        %dataPainSleepv6
    dataPainSleep(:,8),...                        %dataPainSleepv7
    dataPainSleep(:,9),...                        %dataPainSleepv8
    dataPainSleep(:,10),...                       %dataPainSleepv9
    dataPainSleep(:,11),...                       %dataPainSleepv10
    dataPainSleep(:,12),...                       %dataPainSleepv11
    dataPainSleep(:,13),...                       %dataPainSleepv12
    dataPainSleep(:,14),...                       %dataPainSleepv13
    dataPainSleep(:,15),...                       %dataPainSleepv14
    dataPainSleep(:,16),...                       %dataPainSleepv15
    dataPainSleep(:,17),...                       %dataPainSleepFU1
    dataPainSleep(:,18),...                       %dataPainSleepFU3
    dataPainSleep(:,19),...                       %dataPainSleepFU6
    dataPainFrequency(:,1),...              %pain frequency v0
    dataPainFrequency(:,2),...              %pain frequency v15
    dataPainFrequency(:,3),...              %pain frequency FU1
    dataPainFrequency(:,4),...              %pain frequency FU3
    dataPainFrequency(:,5),...              %pain frequency FU6
    dataPLS(:,1),...                        %PLS v0
    dataPLS(:,2),...                        %PLS v1
    dataPLS(:,3),...                        %PLS v2
    dataPLS(:,4),...                        %PLS v3
    dataPLS(:,5),...                        %PLS v4
    dataPLS(:,6),...                        %PLS v5
    dataPLS(:,7),...                        %PLS v6
    dataPLS(:,8),...                        %PLS v7
    dataPLS(:,9),...                        %PLS v8
    dataPLS(:,10),...                       %PLS v9
    dataPLS(:,11),...                       %PLS v10
    dataPLS(:,12),...                       %PLS v11
    dataPLS(:,13),...                       %PLS v12
    dataPLS(:,14),...                       %PLS v13
    dataPLS(:,15),...                       %PLS v14
    dataPLS(:,16),...                       %PLS v15
    dataPLS(:,17),...                       %PLS FU1
    dataPLS(:,18),...                       %PLS FU3
    dataPLS(:,19),...                       %PLS FU6
    dataPM(:,1),...                        %PM v0
    dataPM(:,2),...                        %PM v1
    dataPM(:,3),...                        %PM v2
    dataPM(:,4),...                        %PM v3
    dataPM(:,5),...                        %PM v4
    dataPM(:,6),...                        %PM v5
    dataPM(:,7),...                        %PM v6
    dataPM(:,8),...                        %PM v7
    dataPM(:,9),...                        %PM v8
    dataPM(:,10),...                       %PM v9
    dataPM(:,11),...                       %PM v10
    dataPM(:,12),...                       %PM v11
    dataPM(:,13),...                       %PM v12
    dataPM(:,14),...                       %PM v13
    dataPM(:,15),...                       %PM v14
    dataPM(:,16),...                       %PM v15
    dataPM(:,17),...                       %PM FU1
    dataPM(:,18),...                       %PM FU3
    dataPM(:,19),...                       %PM FU6
    'VariableNames',varNames);

% save some useful column indices used in later partitioning
IDX = 2:size(tableOutcomes,2); %column indices of all variables (except subject number)

nVars = length(IDX); %total number of variables + factors
demoIdx = 5:22; %column indices of demographic factors
nDemo = length(2:demoIdx(end));
outIdx = 23:size(tableOutcomes,2); %column indices of outcome variables
nOut = length(outIdx); %number of outcome variables
varnams= convertCharsToStrings(tableOutcomes.Properties.VariableNames);
v0Idx=find(contains(varnams,"v0"));
PGICIdx=find(contains(varnams,"PGIC"));
EXPECTIdx=find(contains(varnams,"EXPECT"));

% save a separate table of PRI data, with visit number as an additional variable
nVisits = 16;
tablePRIVisits = table(...
    reshape(repmat(categorical(factorsUsers'),nVisits,1),nVisits*nUsers,1),...              %user name
    reshape(repmat(categorical(factorsFixed(:,1)'),nVisits,1),nVisits*nUsers,1),...         %treatment
    reshape(repmat((1:nVisits)-1,nUsers,1)',nVisits*nUsers,1),...                           %visit numbers
    reshape(repmat(categorical(factorsFixed(:,2)'),nVisits,1),nVisits*nUsers,1),...         %FAS group
    reshape(repmat(categorical(factorsFixed(:,3)'),nVisits,1),nVisits*nUsers,1),...         %PP group
    reshape(repmat(categorical(demoCenter(:,1)'),nVisits,1),nVisits*nUsers,1),...           %center
    reshape(repmat(demoPhysical(:,1)',nVisits,1),nVisits*nUsers,1),...                      %age
    reshape(repmat(demoPhysical(:,2)',nVisits,1),nVisits*nUsers,1),...                      %height
    reshape(repmat(demoPhysical(:,3)',nVisits,1),nVisits*nUsers,1),...                      %weight
    reshape(repmat(categorical(demoGender(:,1)'),nVisits,1),nVisits*nUsers,1),...           %gender
    reshape(repmat(demoTime(:,1)',nVisits,1),nVisits*nUsers,1),...                          %time since amputation
    reshape(repmat(demoTime(:,2)',nVisits,1),nVisits*nUsers,1),...                          %time since PLP
    reshape(repmat(categorical(factorsFixed(:,4)'),nVisits,1),nVisits*nUsers,1),...         %amputation location (upper/lower)
    reshape(repmat(categorical(demoAmputation(:,1)'),nVisits,1),nVisits*nUsers,1),...       %reason for amputation
    reshape(repmat(categorical(demoAmputation(:,2)'),nVisits,1),nVisits*nUsers,1),...       %amputation length
    reshape(repmat(categorical(demoAmputation(:,3)'),nVisits,1),nVisits*nUsers,1),...       %treated side
    reshape(repmat(categorical(demoAmputation(:,4)'),nVisits,1),nVisits*nUsers,1),...       %bilateral
    reshape(repmat(categorical(demoTreatmentFreq(:,1)'),nVisits,1),nVisits*nUsers,1),...    %treatment frequency
    reshape(repmat(demoTreatment(:,1)',nVisits,1),nVisits*nUsers,1),...                     %months since previous treatment
    reshape(repmat(demoMedication(:,1)',nVisits,1),nVisits*nUsers,1),...                    %time on current medication
    reshape(repmat(categorical(demoProsthesisType(:,1)'),nVisits,1),nVisits*nUsers,1),...   %prosthesis type
    reshape(repmat(demoProsthesis(:,1)',nVisits,1),nVisits*nUsers,1),...                    %time with current prosthesis
    reshape(repmat(demoProsthesis(:,2)',nVisits,1),nVisits*nUsers,1),...                    %daily prosthesis use
    reshape(dataPRI(:,1:16)',nVisits*nUsers,1),...                                          %PRI
    'VariableNames',{'User','Treatment','Visits','FAS','PP','Center','Age','Height','Weight','Gender',...
    'timeAmp','timePLP','ampLocation','ampReason','ampLength','ampSide','ampBilateral',...
    'treatFreq','timePrevTreat','timeMeds','prostType','timeProst','dailyProst','PRI'});

