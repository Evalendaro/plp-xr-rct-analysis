function plot_histograms(Savefolder,outcome,name_var,fileID)
hFig = figure('Position',[200,200,800,400]);
hAx = axes('Parent',hFig);
histogram(outcome,11)
title(strcat(name_var, " distribution"))
h = adtest(outcome);
saveas(gcf,fullfile(Savefolder,strcat(name_var,'.png')))
if h == 0
    fprintf('Data on %s is normally distributed\n',name_var);
    fprintf(fileID,'Data on %s is normally distributed\n',name_var);
else
    fprintf('Data on %s is NOT normally distributed\n',name_var);
end
end
    
    

