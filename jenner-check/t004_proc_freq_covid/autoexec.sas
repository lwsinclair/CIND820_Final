options obs=100;

/* Inline mock COVID_DATA matching STEP5's column structure */
data COVID_DATA;
  infile datalines delimiter=',' dsd missover;
  input neighbourhood_id age_group $ case_count case_fatal
        tot_hospitalized episode_wend:date9.;
  format episode_wend date9.;
  datalines;
1,20 to 29 Years,1,0,0,27JAN2021
1,30 to 39 Years,1,0,0,27JAN2021
1,40 to 49 Years,1,1,1,03FEB2021
2,50 to 59 Years,1,0,0,10FEB2021
2,60 to 69 Years,1,1,1,10FEB2021
2,70 to 79 Years,1,0,1,17FEB2021
3,20 to 29 Years,1,0,0,17FEB2021
3,30 to 39 Years,1,0,0,24FEB2021
3,40 to 49 Years,1,0,0,24FEB2021
4,50 to 59 Years,1,1,1,03MAR2021
4,19 and younger,1,0,0,03MAR2021
5,20 to 29 Years,1,0,0,10MAR2021
5,60 to 69 Years,1,1,1,10MAR2021
6,70 to 79 Years,1,0,1,17MAR2021
6,80 to 89 Years,1,1,1,17MAR2021
7,40 to 49 Years,1,0,0,24MAR2021
7,50 to 59 Years,1,0,0,24MAR2021
8,30 to 39 Years,1,1,0,31MAR2021
8,20 to 29 Years,1,0,0,31MAR2021
9,60 to 69 Years,1,1,1,07APR2021
;
run;
