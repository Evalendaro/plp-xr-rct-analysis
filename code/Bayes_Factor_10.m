for nn=1:nImputation
    LM_painLv{nn} = fitlm(tableOutcomesSI{nn},'delPRI ~ Treatment + ampLocation + NRSPLPv0 + PRIv0 ');
    ANCOVA_painLv{nn} = anova(LM_painLv{nn});
    LM_painLv_est(:,nn) = LM_painLv{nn}.Coefficients.Estimate;
    LM_painLv_pVal(:,nn) = LM_painLv{nn}.Coefficients.pValue;
    ANCOVA_painLv_pVal(:,nn) = double(ANCOVA_painLv{nn}.pValue);
    SSQ(:,nn)=ANCOVA_painLv{nn}.SumSq;
    bf10(nn)=bfFromF(ANCOVA_painLv{nn}.F(1),ANCOVA_painLv{nn}.DF(1),ANCOVA_painLv{nn}.DF(end),76);
   % bf10R2(nn)=bfFromR2(ANCOVA_painLv{nn}.F(1),ANCOVA_painLv{nn}.DF(1),ANCOVA_painLv{nn}.DF(end),76);
end

meanBayes = mean(bf10);
sdBayes = std(bf10);
fprintf('Bayes Factor 10 for ANCOVA PRIdel %f+%f \n:',meanBayes,sdBayes);