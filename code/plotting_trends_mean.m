%% Plot primary outcome


outcome="Pain Rating Index";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),23:22+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),23:22+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)


clear dataPMI dataPME 
%%
outcome="Pain Rating Index";
interv = "Intention To Treat Population";
nVisits =19;
for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),23:22+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),23:22+nVisits));
end
dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)


clear dataPMI dataPME 
%%
outcome="Weighted Pain Distribution";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),45:44+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),45:44+nVisits));

plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME 
%%
outcome="Weighted Pain Distribution";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),45:44+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),45:44+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME 
%%
outcome="Numeric Rating Scale for Phantom Limb Pain";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),64:63+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),64:63+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Phantom Limb Pain";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),64:63+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),64:63+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME


%%
outcome="Numeric Rating Scale for Phantom Limb Sensations";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),226:225+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),226:225+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Phantom Limb Sensations";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),226:225+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),226:225+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="Numeric Rating Scale for Phantom Movements";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),245:244+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),245:244+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Phantom Movements";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),245:244+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),245:244+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="Numeric Rating Scale for Residual Limb Pain";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),145:144+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),145:144+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Residual Limb Pain";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),145:144+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),145:144+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="Numeric Rating Scale for Telescoping";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),126:125+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),126:125+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Telescoping";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),126:125+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),126:125+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Interference Sleep";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),202:201+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),202:201+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Interference Sleep";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),202:201+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),202:201+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="Numeric Rating Scale for Interference Work";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),164:163+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),164:163+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Interference Work";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),164:163+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),164:163+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME
%%
outcome="Numeric Rating Scale for Interference with Activities of Daily Living";
interv = "Per Protocol Population";
nVisits =19;
dataPMI=table2array(tableOutcomes(~factorsFixed(:,1),183:182+nVisits));
dataPME=table2array(tableOutcomes(logical(factorsFixed(:,1)),183:182+nVisits));
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME

%%
outcome="Numeric Rating Scale for Interference Activities of Daily Living";
interv = "Intention To Treat Population";
nVisits =19;

for nn=1:nImputation
    dataPMI(:,:,nn)=table2array(tableOutcomesSI{nn}(~factorsFixed(:,1),183:182+nVisits));
    dataPME(:,:,nn)=table2array(tableOutcomesSI{nn}(logical(factorsFixed(:,1)),183:182+nVisits));
end

dataPMI=mean(dataPMI,3);
dataPME=mean(dataPME,3);
plot_outcomes_mean(Savefolder,outcome,interv,dataPME,dataPMI,nVisits)
clear dataPMI dataPME