/* Adapted from "Credit Card Transation Project.sas", section 3
   ("Revenue by Education"): the join between C_Transation and C_Customer on
   Client_Num is unchanged from the source; both tables are rebuilt inline
   here (same columns as the repo's two CSVs) since a hosted run has no
   access to the author's local libname. */

data credlib.C_Transation;
   infile datalines dsd dlm=',';
   input Client_Num Revenue;
   datalines;
708082083,19742.21
708083283,1506.44
708084558,1789.58
708085458,4426.4
708086958,5693.87
708087001,7830.5
708087550,13890.1
708088123,3760.3
;
run;

data credlib.C_Customer;
   infile datalines dsd dlm=',';
   length Education_Level $12;
   input Client_Num Education_Level $;
   datalines;
708082083,Uneducated
708083283,Unknown
708084558,Unknown
708085458,Uneducated
708086958,Graduate
708087001,Graduate
708087550,Doctorate
708088123,College
;
run;

title "Revenue by Education";

proc sql;

select
   C.Education_Level,
   sum(T.Revenue) as Total_Revenue
from Credlib.C_Transation as T
join Credlib.C_Customer as C
   on C.Client_Num = T.Client_Num
group by C.Education_Level
order by Total_Revenue desc;

quit;
