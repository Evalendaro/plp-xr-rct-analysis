function [pVal,Q] = chi2mh(X)
%Mantel-Haenszel Chi-Squared Test
%   The Mantel-Haenszel chi-squared statistic tests the alternative hypothesis
%   that there is a linear association between the row variable and the column variable.
%   Both variables must lie on an ordinal scale.
%
%   chi2mh takes the following inputs:
%       X: an Nx2 array of data, where 1:2 and 1:K are both ordinal from
%       lowest to highest value
%
%   chi2mh returns the following outputs:
%       pVal: chi squared hypothesis test outcome
%       Q: chi squared statistic
%
%   For more information:
%       Statistical Aspects of the Analysis of Data From Retrospective Studies of Disease
%       Nathan Mantel & William Haenszel, 1959
%
%       Chi-Square Tests with One Degree of Freedom; Extensions of the Mantel-Haensel Procedure
%       Nathan Mantel, 1963
%       https://www.jstor.org/stable/2282717
%
%       An Introduction to Categorical Data Analysis, Third Edition, pp. 42-46
%       Alan Agresti, 2019
%       ISBN 9781119405283
%
%       Statistical Methods for Rates and Proportions, Third Edition, pp. 250-253.
%       Fleiss, Levin, and Paik, 2003- 
%       http://bayanbox.ir/view/4801702498958728978/Statistical-Methods-For-Rates-And-Proportions.pdf
%
%   Written by Eric Earley, 2022
%       Center for Bionics and Pain Research

[r,pValPearson] = corr(X,'Type','Pearson');
Q = (size(X,1)-1)*r(2,1)^2;
pVal = 1-chi2cdf(Q,1); %compare chi squared statistic to CDF

%other version, probably not correct
% K = size(X,2);
% 
% N1 = sum(X(1,:)); %number of observations in first sample
% N2 = sum(X(2,:)); %number of observations in second sample
% M = sum(X,1); %number of observations at each study factor level
% T = sum(sum(X)); %total number of observations
% 
% Y = zeros(1,K);
% Y(1) = (M(1)+1)/2;
% for jj=2:K
%     Y(jj) = sum(M(1:(jj-1))) + (M(jj)+1)/2;
% end
% Y = Y/T;
% 
% V = N1*N2/(T^2*(T-1)) * (T*sum(M.*Y.^2) - sum(M.*Y)^2);
% 
% Q2 = (sum(X(2,:).*Y) - N2/T*sum(M.*Y))^2/V;
% pVal2 = 1-chi2cdf(Q2,1); %compare chi squared statistic to CDF

% old old version, definitely not right

% num = 0;
% den = 0;
% for ii=1:size(X,2)-1
%     %need to look into correct way to do this
%     Xsub = [sum(X(:,1:ii),2),sum(X(:,(ii+1):end),2)]; %create subgroup
% %     Xsub = [X(:,ii),sum(X(:,(ii+1):end),2)]; %create subgroup
% 
%     N1 = sum(Xsub(1,:)); %number of observations in first sample
%     N2 = sum(Xsub(2,:)); %number of observations in second sample
% %     M1 = sum(Xsub(:,1)); %number of observations having baseline characteristic
% %     M2 = sum(Xsub(:,2)); %number of observations having studied characteristic
%     T = sum(sum(Xsub)); %total number of observations
% 
%     p1 = Xsub(1,2)/(N1); %proportion of first sample having studied characteristic
%     p2 = Xsub(2,2)/(N2); %proportion of second sample having studied characteristic
%     pbar = (N1*p1 + N2*p2)/T; %overall proportion with studied characteristic
%     qbar = 1-pbar; %overall proportion without studied characteristic
% 
%     num = num + N1*N2/T*(p1-p2); %chi squared summed numerator
%     den = den + N1*N2/(T-1)*pbar*qbar; %chi squared summed denominator
% end
% 
% Q = (abs(num)-0.5)^2/den; %Mantel-Haenszel chi squared statistic
% pVal = 1-chi2cdf(Q,1); %compare chi squared statistic to CDF

end