/* Adapted from "Credit Card Transation Project.sas": the C_Transation table
   is rebuilt inline (same columns/shapes as the repo's CSV), then the
   repo's %C_Transaction_Automation macro is defined and called exactly as
   in the source, invoked here for the Gold card tier instead of Blue to
   exercise the macro's upcase() parameter match on a different value. */

data credlib.C_Transation;
   infile datalines dsd dlm=',';
   length Card_Category $10 Exp_Type $13;
   input Client_Num Card_Category $ Annual_Fees Customer_Acq_Cost
         Interest_Earned Revenue;
   datalines;
708082083,Blue,200,87,4393.21,19742.21
708083283,Blue,445,108,69.44,1506.44
708084558,Blue,140,106,202.58,1789.58
708087001,Gold,550,140,1320.5,7830.5
708087550,Gold,610,155,1490.2,8620.4
708088123,Gold,550,140,540.3,3760.3
708089456,Silver,300,95,410.2,2990.2
708090789,Platinum,900,210,2410.6,11640.6
;
run;

/*   Macro SQL   */

%macro C_Transaction_Automation(Card_Category);

proc sql;

   create table macroc.&Card_Category._summary as
   select
      Card_Category,
      sum(Revenue) as Total_Revenue,
      sum(Annual_Fees) as Total_Annual_fees,
      sum(Interest_Earned) as Total_Interest_Earned
   from credlib.C_Transation
   where upcase(Card_Category) = "%upcase(&Card_Category)"
   group by Card_Category;

quit;

proc print data=macroc.&Card_Category._summary;
   title "Summary for &Card_Category";

run;

%mend;

%C_Transaction_Automation(Gold);
