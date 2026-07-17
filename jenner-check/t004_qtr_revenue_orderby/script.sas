/* Adapted from "Credit Card Transation Project.sas", section 1
   ("Qtr Revenue & total transaction Count"): the query itself is unchanged
   from the source; C_Transation is rebuilt inline here (same columns as the
   repo's CSV) since a hosted run has no access to the author's local
   libname. */

data credlib.C_Transation;
   infile datalines dsd dlm=',';
   length Qtr $2;
   input Client_Num Qtr $ Revenue Total_Trans_ct;
   datalines;
708082083,Q1,19742.21,111
708083283,Q1,1506.44,21
708084558,Q1,1789.58,23
708085458,Q1,4426.4,82
708086958,Q1,5693.87,59
708087001,Q2,7830.5,88
708087550,Q2,13890.1,133
708088123,Q3,3760.3,45
708089456,Q3,2990.2,38
708090789,Q4,11640.6,120
708091234,Q4,3550.9,54
708092345,Q1,2430.7,31
;
run;

title "Qtr Revenue and Total Transaction Count";

proc sql;

select
   qtr,
   sum(Revenue) as Total_Revenue,
   sum(Total_Trans_ct) as Total_Transaction_Count
from Credlib.C_Transation
group by qtr
order by qtr;

quit;
