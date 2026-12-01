function [PME_del,PMI_del,mu_ITT_PME, mu_ITT_PMI, SD_ITT_PME, SD_ITT_PMI,mu_v0_PME, mu_v0_PMI,SD_v0_PME,SD_v0_PMI,cohensD_PME,cohensD_PMI,mu_ITT, cohensD_groups] = calculate_change_ITT(PME_baseline, PMI_baseline,PME_endpoint, PMI_endpoint)

        mu_v0_PME  = mean(PME_baseline);
        mu_v0_PMI  = mean(PMI_baseline);
        PME_del = PME_baseline-PME_endpoint;
        PMI_del = PMI_baseline-PMI_endpoint;
        cohensD_groups = computeCohen_d(PME_del,PMI_del, 'independent');
        cohensD_PME = computeCohen_d(PME_baseline,PME_endpoint,'paired');
        cohensD_PMI = computeCohen_d(PMI_baseline,PMI_endpoint,'paired');
        mu_v0_PME  = mean(PME_baseline);
        mu_v0_PMI  = mean(PMI_baseline);
        SD_v0_PME  = std(PME_baseline);
        SD_v0_PMI = std(PMI_baseline);
        
        mu_ITT_PME =  mean(PME_del);
        mu_ITT_PMI =  mean(PMI_del);
        SD_ITT_PME =  std(PME_del);
        SD_ITT_PMI =  std(PMI_del);

        mu_ITT = mu_ITT_PME- mu_ITT_PMI;
end