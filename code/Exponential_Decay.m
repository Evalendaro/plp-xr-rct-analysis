function Exponential_Decay(tablePRIVisits,Savefolder)
% Exponential Decay model of trial-by-trial improvement across visits
nVisits =16;    
nComps = 12; %number of comparisons
z = norminv(1-(0.05/2)/12); %z-score for confidence interval calculation
C = [175, 141, 195; 127, 191, 123] / 255;


% Intent to Treat
D = [double(tablePRIVisits.Treatment)-1,double(tablePRIVisits.User),double(tablePRIVisits.PP)-1,...
    tablePRIVisits.Visits,tablePRIVisits.PRI+10];
D = D(~isnan(D(:,5)),:);

A = @(Ba0,BaT,T) Ba0 + BaT.*T; %alpha, in Visit
L = @(Bl0,BlT,T) Bl0 + BlT.*T; %lambda, in Visit
E = @(Be0,BeT,T) Be0 + BeT.*T; %epsilon, in Visit

model = @(PHI,T) A(PHI(:,1),PHI(:,2),T(:,2)) .* ...
    exp(-L(PHI(:,3),PHI(:,4),T(:,2)).*T(:,1)) + ...
    E(PHI(:,5),PHI(:,6),T(:,2));

B0 = [16,0,0.3,0,6,0]; %initial guess
opts = statset('RobustWgtFun','Bisquare');

[beta_ITT,PSI,stats,B] = nlmefit(D(:,[4,1]),D(:,5),D(:,1),[],model,B0,'REparamsSelect',[1,3,5],'Options',opts,'ErrorModel','exponential');

% [beta,PSI,stats,B] = nlmefit(D(:,[4,2,3]),D(:,6),D(:,1),[],model,B0,'REparamsSelect',[1,5,9]);
disp('Intent to Treat');
beta_ITT
betaT_ITT = beta_ITT./stats.sebeta'
betaCI_ITT = [beta_ITT-stats.sebeta'*z,beta_ITT+stats.sebeta'*z]
pval_ITT = cdf('Normal',-abs(beta_ITT)./stats.sebeta',0,1)*2

pvalHB_ITT = cdf('Normal',-abs(beta_ITT)./stats.sebeta',0,1)*2; %pvalues for Holm-Bonferroni correction
pvalHB_ITT(logical(B0)) = -1; %ensure offsets are first in sort
[P,I] = sort(pvalHB_ITT); %sort p-values
Z = zeros(size(I));
betaCIHB_ITT = zeros(length(I),2);
for zz=1:length(I)
    Z(zz) = norminv(1-(0.05/2)/(length(I)+1-zz));
    pvalHB_ITT(I(zz)) = pvalHB_ITT(I(zz))*(length(I)+1-zz); %perform Holm-Bonferroni correction on pvalue
    betaCIHB_ITT(I(zz),:) = [beta_ITT(I(zz))-stats.sebeta(I(zz))*Z(zz),beta_ITT(I(zz))+stats.sebeta(I(zz))*Z(zz)];
end

x = linspace(0,nVisits-1,100)';
y = [model(beta_ITT',[x,zeros(100,1)]),...
    model(beta_ITT',[x,ones(100,1)])]-1;

Fig=figure;
subplot(2,1,1,'LineWidth',2,'FontSize',16);
%plot(x,y(:,1),C(2,:),x,y(:,2),C(1,:),'LineWidth',2);
plot(x, y(:,1), 'Color', C(2,:), 'LineWidth', 2);
hold on;
plot(x, y(:,2), 'Color', C(1,:), 'LineWidth', 2);
legend('PMI','PME');
title('Intent to Treat');
ylabel('PRI');

% per protocol
D = D(logical(D(:,3)),:);

[beta_PP,PSI,stats,B] = nlmefit(D(:,[4,1]),D(:,5),D(:,2),[],model,B0,'REparamsSelect',[1,3,5],'Options',opts,'ErrorModel','exponential');

% [beta,PSI,stats,B] = nlmefit(D(:,[4,2,3]),D(:,6),D(:,1),[],model,B0,'REparamsSelect',[1,5,9]);
disp('Per Population');
beta_PP
betaT = beta_PP./stats.sebeta'
betaCI = [beta_PP-stats.sebeta'*z,beta_PP+stats.sebeta'*z]
pval_PP = cdf('Normal',-abs(beta_PP)./stats.sebeta',0,1)*2

pvalHB_PP = cdf('Normal',-abs(beta_PP)./stats.sebeta',0,1)*2; %pvalues for Holm-Bonferroni correction
pvalHB_PP(logical(B0)) = -1; %ensure offsets are first in sort
[P,I] = sort(pvalHB_PP); %sort p-values
Z = zeros(size(I));
betaCIHB_PP = zeros(length(I),2);
for zz=1:length(I)
    Z(zz) = norminv(1-(0.05/2)/(length(I)+1-zz));
    pvalHB_PP(I(zz)) = pvalHB_PP(I(zz))*(length(I)+1-zz); %perform Holm-Bonferroni correction on pvalue
    betaCIHB_PP(I(zz),:) = [beta_PP(I(zz))-stats.sebeta(I(zz))*Z(zz),beta_PP(I(zz))+stats.sebeta(I(zz))*Z(zz)];
end

x = linspace(0,nVisits-1,100)';
y = [model(beta_PP',[x,zeros(100,1)]),...
    model(beta_PP',[x,ones(100,1)])];

subplot(2,1,2,'LineWidth',2,'FontSize',16);
% plot(x,y(:,1),'Color', C(2,:),x,y(:,2),'Color', C(1,:),'LineWidth',2);
plot(x, y(:,1), 'Color', C(2,:), 'LineWidth', 2);
hold on;
plot(x, y(:,2), 'Color', C(1,:), 'LineWidth', 2);

legend('PMI','PME');
title('Per Population');
xlabel('Visit');
ylabel('PRI');
file_name='exponential_decay';
%saveas(gcf,fullfile(Savefolder,'exponential_decay.png'))
print(gcf, fullfile(Savefolder, file_name), '-dpng', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dpdf', '-bestfit', '-r600');
print(gcf, fullfile(Savefolder, file_name), '-dsvg');
