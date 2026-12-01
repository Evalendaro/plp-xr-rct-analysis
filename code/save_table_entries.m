function  [meanPME ,changePME,meansdPME,treat_effectPME,meanPMI,changePMI,meansdPMI,treat_effectPMI,diff_impr,treat_effect, name_row_table,p_value_test]= save_table_entries(conds,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval)
   

    meanPME=strcat(num2str(round(mean(mu_ITT_PME),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PME),2),'%05.2f'));
    changePME=strcat(num2str(round(mean(mu_ITT_PME)/mean(mu_v0_PME)*100,1),'%05.1f'),"%");
    meansdPME=strcat(num2str(round(mean(SD_ITT_PME),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PME),2),'%05.2f'));
    treat_effectPME=strcat(num2str(round(mean(cohensD_PME),2),'%05.2f'),"±",num2str(round(std(cohensD_PME),2),'%05.2f'));
    meanPMI=strcat(num2str(round(mean(mu_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(mu_ITT_PMI),2),'%05.2f'));
    changePMI=strcat(num2str(round(mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100,1),'%05.1f'),"%");
    meansdPMI=strcat(num2str(round(mean(SD_ITT_PMI),2),'%05.2f'),"±",num2str(round(std(SD_ITT_PMI),2),'%05.2f'));
    treat_effectPMI=strcat(num2str(round(mean(cohensD_PMI),2),'%05.2f'),"±",num2str(round(std(cohensD_PMI),2),'%05.2f'));
    diff_impr=strcat(num2str(round(mean(mu_ITT),2),'%05.2f'),"±",num2str(round(std(mu_ITT),2),'%05.2f'));
    treat_effect=strcat(num2str(round(mean(cohensD_groups),2),'%05.2f'),"±",num2str(round(std(cohensD_groups),2),'%05.2f'));
    p_value_test=strcat(num2str(round(mean(mu_ITT_pval),2),'%05.2f'),"±",num2str(round(std(mu_ITT_pval),2),'%05.2f'));
    
    name_row_table=strcat(convertCharsToStrings(conds)," change");
