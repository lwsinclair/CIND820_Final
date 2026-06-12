/* STEP9_LinReg_Model.sas — Descriptive statistics on model variables
   Source: CIND820 Final Capstone, Marlene Martins (2021)
   Computes means for the six variables selected in the final
   linear regression model predicting COVID-19 infection rate. */

proc means data=COVID_NBH_Summary n mean std min max;
  vars P_AGE_40_to_64
       P_EDU_HS_Lower
       P_HH_5_Persons
       P_IMM_Yes
       P_OCC_Ess_Yes
       P_VM_Yes;
  title 'Descriptive Statistics: Linear Regression Model Variables';
run;
