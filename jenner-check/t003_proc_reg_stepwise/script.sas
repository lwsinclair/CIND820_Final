/* STEP8_LinReg_Variable_Selection.sas — Stepwise variable selection
   Source: CIND820 Final Capstone, Marlene Martins (2021)
   Forward stepwise selection identifies the demographic predictors
   of COVID-19 infection rate across Toronto neighbourhoods. */

ods graphics off;

proc reg data=COVID_NBH_Summary outest=est1;
  model infection_rate =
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
  / slstay=0.15 slentry=0.15
    selection=forward ss2 sse aic;
  output out=out1 p=p r=r;
  title 'Forward Variable Selection for COVID-19 Infection Rate Model';
run;
quit;
