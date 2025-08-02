                                /* Credit Card Transaction Report Analysis   */
                      
                      

proc sql;

select *
from credlib.C_Transation(obs=15);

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

%C_Transaction_Automation(Blue);






/* 1.Qtr Revenue & total transaction Count  */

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


/*  2.Revenue by Expenditure type   */

title "Revenue by Expenditure type";

proc sql;

select 
Exp_Type,
sum(Revenue) as Total_Revenue
from Credlib.C_Transation
group by Exp_Type;

quit;


/* 3. Revenue by Education    */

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




/* 4. Revenue by Customer Job  */

title "Revenue by Customer Job";

proc sql;

select
   C.Customer_Job,
   sum(T.Revenue) as Total_Revenue
from Credlib.C_Transation as T
join Credlib.C_Customer as C
   on C.Client_Num = T.Client_Num
group by C.Customer_Job
order by Total_Revenue desc;

quit;



/*  5.Customer Acq Cost  */

title "Customer Acq Cost";

proc sql;

select 
Card_Category,
sum(Customer_Acq_Cost) as Total_Customer_Acq_Cost
from Credlib.C_Transation
group by Card_Category;

quit;


/*  6.Revenue by Use Chip  */

title "Revenue by Use Chip";

proc sql;

select 
	Use_Chip,
sum(Revenue) as Total_Revenue
from Credlib.C_Transation
group by Use_Chip;

quit;


/* 7.Summary for &Card_Category  */

title "Summary for &Card_Category";

proc sql;

select 
      Card_Category,
      sum(Revenue) as Total_Revenue,
      sum(Annual_Fees) as Total_Annual_fees,
      sum(Interest_Earned) as Total_Interest_Earned
from credlib.C_Transation
group by Card_Category;
   
quit;


/*  8. Card Category  */

title "Card Category";

proc sql;

select 
	Card_Category,
count(Client_Num) as Total_Client
from Credlib.C_Transation
group by Card_Category
order by Total_Client desc;

quit;



/*  9.Quarterly   */

title "Quarterly";

proc sql;

select 
	Qtr,
count(Client_Num) as Total_Client
from Credlib.C_Transation
group by Qtr
order by Qtr asc;

quit;



/* 10. Income Group */

title "Income Group";

proc sql;

select
   C.Income_group,
   count(T.Client_Num) as Total_Client
from Credlib.C_Transation as T
join Credlib.C_Customer as C
   on C.Client_Num = T.Client_Num
group by C.Income_group
order by Total_Client Asc;

quit;



/* 11. Gender */

title "Gender";

proc sql;

select
   C.Gender,
   count(T.Client_Num) as Total_Client
from Credlib.C_Transation as T
join Credlib.C_Customer as C
   on C.Client_Num = T.Client_Num
group by C.Gender
order by Total_Client Asc;

quit;


/* 12. KPI'S */

/* Total Revenue*/

title "Revenue";

proc sql;

select 
	
sum(Revenue) as Total_Revenue
from Credlib.C_Transation;

quit;


/* Total Interest*/

title "Interest";

proc sql;

select 
	
sum(Interest_Earned) as Total_Interest
from Credlib.C_Transation;

quit;


/* Total Transaction Amount*/

title "Transaction Amount";

proc sql;

select 
	
sum(Total_Trans_Amt	) as Total_Transaction_Amount
from Credlib.C_Transation;

quit;



/* Total Transaction Count*/

title "Transaction Count";

proc sql;

select 
	
sum(Total_Trans_ct) as Total_Transaction_Count
from Credlib.C_Transation;

quit;




                               
                              
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 