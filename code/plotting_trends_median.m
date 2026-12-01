%% Plot primary outcome


outcome="PRI PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),23:22+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),23:22+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="PRI ITT";
interv = "treatment and follow-up";
nVisits =19;
for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),23:22+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),23:22+nVisits));
end
dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);

plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="WPD PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),45:44+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),45:44+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="WPD ITT";
interv = "treatment and follow-up";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),45:44+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),45:44+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="NRS PLP PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),64:63+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),64:63+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="NRS PLP ITT";
interv = "treatment and follow-up";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),64:63+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),64:63+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME


%%
outcome="NRS PLS PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),226:225+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),226:225+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="NRS PLS ITT";
interv = "treatment and follow-up";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),226:225+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),226:225+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="NRS PM PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),245:244+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),245:244+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="NRS PM ITT";
interv = "treatment and follow-up";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),245:244+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),245:244+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="NRS Stump Pain PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),145:144+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),145:144+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="NRS Stump Pain ITT";
interv = "treatment and follow-up";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),145:144+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),145:144+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="telescoping PP";
interv = "treatment and follow-up";
nVisits =19;
dataPMI=6-table2array(tableOutcomes(~factorsFixed(:,1),126:125+nVisits));
dataPME=6-table2array(tableOutcomes(logical(factorsFixed(:,1)),126:125+nVisits));
plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="telescoping ITT";
interv = "treatment and follow-up";
nVisits =19;
for nn=1:nImputation
    dataPMI(:,:,nn)=6-table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),126:125+nVisits));
    dataPME(:,:,nn)=6-table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),126:125+nVisits));
end
dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);

plot_outcomes(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
