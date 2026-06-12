/* STEP7_Data_Correlation.sas — Pearson correlation of demographics
   with COVID-19 infection rate by Toronto neighbourhood.
   Source: CIND820 Final Capstone, Marlene Martins (2021)
   Tests which demographic percentages correlate with infection rate. */

ods graphics off;

PROC CORR DATA=COVID_NBH_Summary rank outp=CorrOutp;
  ods output PearsonCorr=P;
  VAR
    P_AGE_00_to_19
    P_AGE_20_to_39
    P_AGE_40_to_64
    P_AGE_65_up
    P_EDU_College_Trades
    P_EDU_HS_Lower
    P_HH_5_Persons
    P_IMM_Yes
    P_INC_25000_50000
    P_INC_50000_99999
    P_OCC_Ess_Yes
    P_VM_Yes
  ;
  WITH infection_rate;
  TITLE 'Correlation with COVID-19 Infection Rate by Neighbourhood';
RUN;
