function [pVal,Q] = chi2ind(X)
%Pearson's Chi-Squared Test for Statistical Independence
%   The Mantel-Haenszel chi-squared statistic tests the alternative hypothesis
%   that there is a linear association between the row variable and the column variable.
%   Both variables must lie on an ordinal scale.
%
%   chi2ind takes the following inputs:
%       X: an NxM array of data, where 1:N and 1:M are both nominal
%       variables
%
%   chi2ind returns the following outputs:
%       pVal: chi squared independence test outcome
%       Q: chi squared statistic
%
%   For more information:
%       https://en.wikipedia.org/wiki/Pearson%27s_chi-squared_test
%
%   Written by Eric Earley, 2022
%       Center for Bionics and Pain Research

[N,M] = size(X); %number of rows N and columns M

T = sum(sum(X)); %total number of observations
pi = sum(X,2)/T; %fraction of observations in row i
pj = sum(X,1)/T; %fraction of observations in column j

E = T*pi*pj; %expected frequency

Q = sum(sum( (X-E).^2./E )); %Chi-squared test statistic
df = (N-1)*(M-1);

pVal = 1-chi2cdf(Q,df);

end