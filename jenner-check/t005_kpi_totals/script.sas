/* Adapted from "Credit Card Transation Project.sas", section 12 ("KPI'S"):
   the four scalar KPI totals (Revenue, Interest, Transaction Amount,
   Transaction Count) are unchanged from the source; C_Transation is rebuilt
   inline here (same columns as the repo's CSV) since a hosted run has no
   access to the author's local libname. */

data credlib.C_Transation;
   infile datalines dsd dlm=',';
   input Client_Num Revenue Interest_Earned Total_Trans_Amt Total_Trans_ct;
   datalines;
708082083,19742.21,4393.21,15149,111
708083283,1506.44,69.44,992,21
708084558,1789.58,202.58,1447,23
708085458,4426.4,236.4,3940,82
708086958,5693.87,1004.87,4369,59
708087001,7830.5,1320.5,6210,88
708087550,13890.1,2870.1,10820,133
708088123,3760.3,540.3,3120,45
;
run;

title "Revenue";

proc sql;

select

sum(Revenue) as Total_Revenue
from Credlib.C_Transation;

quit;


title "Interest";

proc sql;

select

sum(Interest_Earned) as Total_Interest
from Credlib.C_Transation;

quit;


title "Transaction Amount";

proc sql;

select

sum(Total_Trans_Amt	) as Total_Transaction_Amount
from Credlib.C_Transation;

quit;



title "Transaction Count";

proc sql;

select

sum(Total_Trans_ct) as Total_Transaction_Count
from Credlib.C_Transation;

quit;
