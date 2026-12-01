function print_to_screen(conds,PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups,mu_ITT_pval,mu_ITT_normPDF)
    fprintf('ΔPME %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds,...
        mean(mu_ITT_PME),std(mu_ITT_PME),mean(SD_ITT_PME),std(SD_ITT_PME),mean(mu_ITT_PME)/mean(mu_v0_PME)*100, mean(cohensD_PME),std(cohensD_PME));
    fprintf('ΔPMI %s: %f ± %f (mean)\t %f ± %f (SD)\t %f %% (percent improvemnt)\t %f ± %f (Cohen''s d)\n',conds,...
        mean(mu_ITT_PMI),std(mu_ITT_PMI),mean(SD_ITT_PMI),std(SD_ITT_PMI),mean(mu_ITT_PMI)/mean(mu_v0_PMI)*100, mean(cohensD_PMI),std(cohensD_PMI));
    fprintf('Difference in %s (PME - PRI): %f ± %f\n',conds,mean(mu_ITT),std(mu_ITT));
    fprintf('Cohen''s d: %f ± %f\n',mean(cohensD_groups),std(cohensD_groups));
    fprintf('Difference in permuted %s (PME - PRI): %f ± %f (mean), %f ± %f (SD)\n',conds,mean([mu_ITT_normPDF.mu]),std([mu_ITT_normPDF.mu]),mean([mu_ITT_normPDF.sigma]),std([mu_ITT_normPDF.sigma]));
    fprintf('p-value: %f ± %f\n\n',mean(mu_ITT_pval),std(mu_ITT_pval));
end