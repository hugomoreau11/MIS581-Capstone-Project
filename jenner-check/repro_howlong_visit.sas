/* Simulated stand-in for P_HUQ (same variable names as CapstoneFINAL.sas, 40 rows). */
data huq_sim;
input SEQN HUQ010 HUQ030 HUQ051 HUD062 HUQ071 HUQ090;
datalines;
9001 3 1 3 77 1 1
9002 5 1 2 5 1 1
9003 1 1 3 4 1 1
9004 1 3 3 1 1 1
9005 5 1 4 5 2 1
9006 2 1 4 99 1 2
9007 4 1 4 1 2 1
9008 1 3 4 77 1 2
9009 1 3 0 5 1 1
9010 4 3 4 4 2 2
9011 5 2 2 3 1 1
9012 2 1 4 3 2 2
9013 4 2 4 1 1 2
9014 2 2 1 4 2 1
9015 1 3 4 99 2 2
9016 3 3 3 5 2 1
9017 1 2 3 77 1 1
9018 3 3 4 77 2 2
9019 4 3 2 1 2 2
9020 2 3 0 4 1 1
9021 3 1 1 4 2 2
9022 1 1 3 4 2 1
9023 4 3 2 77 2 2
9024 4 1 1 1 1 1
9025 2 3 1 1 2 1
9026 3 2 0 2 2 2
9027 5 3 2 2 1 2
9028 5 2 3 4 2 1
9029 4 3 3 1 1 1
9030 2 2 1 1 2 1
9031 1 1 4 2 1 2
9032 5 1 0 99 1 2
9033 2 3 2 3 2 2
9034 1 1 3 4 2 2
9035 3 1 1 1 2 2
9036 4 3 1 5 1 1
9037 5 2 1 77 1 2
9038 1 3 2 5 2 1
9039 3 1 4 5 2 1
9040 5 1 1 99 2 1
;
run;

/* As written: HowlongCareVisit = HUD061 */
data before;
  set huq_sim;
  IF HUQ010=7 OR HUQ010=9 THEN DELETE;
  IF HUQ030=7 OR HUQ030=9 THEN DELETE;
  IF HUD062=77  OR HUD062=99 THEN DELETE;
  IF HUQ090=7 OR HUQ090=9 THEN DELETE;
  IF HUQ051=99 THEN DELETE;
  IF HUQ071=7 OR HUQ071=9 THEN DELETE;
  HowlongCareVisit = HUD061;
  drop HUQ010 HUQ030 HUQ051 HUD062 HUQ071 HUQ090;
run;

/* Changed: HowlongCareVisit = HUD062 (the variable the step filters on and then drops) */
data after;
  set huq_sim;
  IF HUQ010=7 OR HUQ010=9 THEN DELETE;
  IF HUQ030=7 OR HUQ030=9 THEN DELETE;
  IF HUD062=77  OR HUD062=99 THEN DELETE;
  IF HUQ090=7 OR HUQ090=9 THEN DELETE;
  IF HUQ051=99 THEN DELETE;
  IF HUQ071=7 OR HUQ071=9 THEN DELETE;
  HowlongCareVisit = HUD062;
  drop HUQ010 HUQ030 HUQ051 HUD062 HUQ071 HUQ090;
run;

title 'Before: HowlongCareVisit = HUD061';
proc freq data=before; tables HowlongCareVisit / list missing; run;
title 'After: HowlongCareVisit = HUD062';
proc freq data=after; tables HowlongCareVisit / list missing; run;
