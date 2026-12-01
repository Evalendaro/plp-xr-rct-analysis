function [hAx,aspectCR] = slimsubplot(R,C,I,hFig,margins,borders,padding)
%Creates a slim subplot which can use more of the figure space than the
%traditional subplot
%
%   [hAx,aspectCR]  = slimsubplot(m,n,i)
%                   = slimsubplot(m,n,i,hFig)
%                   = slimsubplot(m,n,i,hFig,margins,borders,padding)
%
%slimsubplot takes the following inputs:
%   R,C: the number of Rows and Columns in the completed subplot
%   I: the subplot index or indices, as defined by the subplot function
%   hFig: (optional) the figure handle onto which subplot axes are created
%       If empty, slimsubplot uses the current figure or creates a new one
%   margins: (optional) the normalized units [left, right, top, bottom] of
%       free space between the figure border and the outer subplots
%
%       margins can be a 1x4 vector or a scalar, in which case the scalar
%       value is used for all four margins (default: 0.05)
%   borders: (optional) the normalized units [width, height] of space
%       between subplots
%
%       borders can be a 1x2 vector or a scalar, in which case the scalar
%       value is used for both borders(default: 0.10)
%   padding: (optional) normalized units [left, right, top, bottom] of
%       additional space to be trimmed within the subplot sector (the space
%       remaining after accounting for margins and borders)
%
%       padding can be a 1x4 vector or a scalar, in which case the scalar
%       value is used for all four paddings (default: 0)
%
%Below is an illustration of the (M)argins, (B)orders, (P)adding, and subplot (O)
%
%   **************************************************
%   *MMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM*
%   *MOOOOOOOOOOOOOOOOOOOOBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MOOOO{INDEX_1}OOOOOOOBBBBBBOOOOOOO{INDEX_2}OOOOM*
%   *MOOOOOOOOOOOOOOOOOOOOBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MOOOOOOOOOOOOOOOOOOOOBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBM*
%   *MBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBM*
%   *MPPOOOOOOOOOOOOOOOOOPBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MPPOOOOOOOOOOOOOOOOOPBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MPPOO{INDEX_3}OOOOOOPBBBBBBOOOOOOO{INDEX_4}OOOOM*
%   *MPPPPPPPPPPPPPPPPPPPPBBBBBBOOOOOOOOOOOOOOOOOOOOM*
%   *MMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM*
%   **************************************************
%
%slimsubplot returns the following outputs:
%   hAx: the axes handle for the created subplot
%   aspectCR: the aspect ratio (AR) conversion rate (CR) between axes AR
%   and the figure AR. Multiply the desired axes AR by this value to
%   calculate the needed figure AR
%
%See Also: subplot
%
%Written by Eric Earley, 2019
%   SRAL, Center for Bionic Medicine

%% set default values
if nargin < 4 || isempty(hFig)
    hFig = gcf;
end
if nargin < 5 || isempty(margins)
    margins = 0.05;
end
if nargin < 6 || isempty(borders)
    borders = 0.10;
end
if nargin < 7 || isempty(padding)
    padding = 0;
end

%if scalar margins, borders, or padding, set all values to scalar value
if length(margins) == 1
    margins = repmat(margins,1,4); %[left, right, top, bottom]
end
if length(borders) == 1
    borders = repmat(borders,1,2); %[width, height]
end
if length(padding) == 1
    padding = repmat(padding,1,4); %[left, right, top, bottom]
end

%% define general layout parameters
%margins
mL = margins(1);    mR = margins(2);
mT = margins(3);    mB = margins(4);

%borders
bW = borders(1);    bH = borders(2);

%padding
pL = padding(1);    pR = padding(2);
pT = padding(3);    pB = padding(4);

% WS = 1-[mL+mR,mT+mB]; %workspace [width,height]

W = (1-(mL+mR)-(C-1)*bW)/C; %sector width
H = (1-(mT+mB)-(R-1)*bH)/R; %sector height

%% define specific position
rows = unique(floor((R*C-I)/C)); %index rows
cols = unique(mod(I-1,C)); %index columns

nRows = length(rows);   nCols = length(cols); %number of rows and columns

Xi = mL + (W+bW)*min(cols) + pL; %left coordinate
Yi = mB + (H+bH)*min(rows) + pB; %bottom coordinate

Wi = W*nCols + bW*(nCols-1) - (pL+pR); %specific width
Hi = H*nRows + bH*(nRows-1) - (pT+pB); %specific height

hAx = axes(hFig,'Position',[Xi,Yi,Wi,Hi],'Units','normalized');

%% calculate aspect ratio conversion rate
%the aspect ratio (width/height) conversion rate us a scalar used to calculate the figure
%aspect ratio (Rf) needed to achieve an axis aspect ratio (Ra):
%   Rf = aspectCR*Ra
aspectCR = Hi/Wi;

end