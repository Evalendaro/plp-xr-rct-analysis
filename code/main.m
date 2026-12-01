
%% For replication, with already imputed dataset 
% clear all\
addpath('path folder with mat file');
load('workspace2023-01-21 111215.mat') %load saved workspace


%% For runnig the analyses from excel (performing data imputation)
% load and format the data

file = [folder 'data_for_stats_v3.xlsx'];
load_data()

%% info for saving results
folder = strrep(strrep(matlab.desktop.editor.getActiveFilename,'main.m',''),'\','/');
name_time = datestr(now, 'yyyy-mm-dd HHMMSS');
ext = '.xlsx';
namefolder=[name_time,' Results'];
mkdir(namefolder);
Savefolder = strcat(folder,namefolder);
filename=[Savefolder,'/stats_report',name_time,ext];
workspace =[Savefolder,'/workspace',name_time,'.mat'];
addpath(Savefolder)

%% Data imputation 
% can be skipped if working with already imputed dataset

nIter = 1E4;
nInputation =50;
tic
% analysis of missingness and stochastic imputation

missingness_imputation()
save(workspace)


% plot outcomes of stochastic imputation 

plot_outcome_imputation()

saveas(gcf,fullfile(Savefolder,'outcome_imputation.png'))

% Baseline data distibution
baselinedata_distribution()

%% primary and secondary analyses ITT
primary_secondary_ITT()

writetable(ITT_Prim_Sec,filename,'Sheet','primarysecondaryITT');

%% primary and secondary analyses PP
primary_secondary_PP()
writetable(PP_Prim_Sec,filename,'Sheet','primarysecondaryPP');


%% Exploratory ITT

exploratory_analyses()

writetable(explorat_analyses,filename,'Sheet','exploratoryanalysesITT');
%% Sensitivy Analyses
sensitivity_analyses()
writetable(sens_analyses,filename,'Sheet','primarysensitivity');

%% Ancova analyses
ancova_analyses()
writetable(ANCOVA_analyses1,filename,'Sheet','ANCOVAsensitivity');
writetable(ANCOVA_analyses2,filename,'Sheet','ANCOVAsensitivity2');
writetable(ANCOVA_analyses3,filename,'Sheet','ANCOVAdemographic');
writetable(ANCOVA_analyses4,filename,'Sheet','ANCOVAdemographic2');
writetable(ANCOVA_analyses5,filename,'Sheet','ANCOVAexploratory');
writetable(ANCOVA_analyses6,filename,'Sheet','ANCOVAexploratory2');


%% Subgroup Analyses
% plot results
subgroup_analysesPP()

writetable(subgroup_ampLength,filename,'Sheet','subgroupamplengthPP');
writetable(subgroup_Gender,filename,'Sheet','subgroupgenderPP');
writetable(subgroup_ampReason,filename,'Sheet','subgroupampreasonPP');
writetable(subgroup_Center,filename,'Sheet','subgroupcenterPP');
%% Odd ratios

odds_ratios()

writetable(Odd_ratio_table,filename,'Sheet','oddratios');

%% Plot trends
plotting_trends_mean()


%% Exponential decay modelling

Exponential_Decay(tablePRIVisits,Savefolder)

%% Bayes factor

clear SSQ
Bayes_Factor_10()

%% Subgroup analyses

subgroup_analysesITT()
writetable(subgroup_ampLength,filename,'Sheet','subgroupamplengthITT');
writetable(subgroup_Gender,filename,'Sheet','subgroupgenderITT');
writetable(subgroup_ampReason,filename,'Sheet','subgroupampreasonITT');
writetable(subgroup_Center,filename,'Sheet','subgroupcenterITT');
treatment_frequency()
writetable(subgroup_treatFreq2,filename,'Sheet','subgroupTreatFreqITT2');

%%

toc