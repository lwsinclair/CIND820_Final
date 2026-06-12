/* STEP5_Data_Explore_COVID.sas — Frequency analysis of COVID case data
   Source: CIND820 Final Capstone, Marlene Martins (2021)
   Examines case distribution by age group and episode week. */

/* Case count by age group */
PROC FREQ DATA=COVID_DATA;
  table age_group * case_count;
  title 'COVID Cases by Age Group';
RUN;

/* Fatal count by week ending */
PROC FREQ DATA=COVID_DATA;
  where case_fatal = 1;
  table episode_wend * case_fatal;
  title 'Fatal COVID Cases by Episode Week';
RUN;

/* Summary counts by age group */
PROC FREQ DATA=COVID_DATA;
  tables age_group case_count case_fatal;
  title 'Frequency Distribution: Age Group, Case Count, Fatal Cases';
RUN;
