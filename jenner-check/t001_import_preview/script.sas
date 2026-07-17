/* Adapted from importdata.sas. The original PROC IMPORTs C_Transation.csv
   and C_Customer.csv from a hardcoded local path via dbms=csv; here the same
   two tables are built inline (same column names/shapes as the repo's CSVs)
   since a hosted run has no access to the author's filesystem. The PROC SQL
   previews below are unchanged from the original. */

data credlib.C_Transation;
   infile datalines dsd dlm=',';
   length Card_Category $10 Week_Start_Date $10 Week_Num $8 Qtr $2 Use_Chip $8 Exp_Type $13;
   input Client_Num Card_Category $ Annual_Fees Activation_30_Days Customer_Acq_Cost
         Week_Start_Date $ Week_Num $ Qtr $ current_year Credit_Limit Total_Revolving_Bal
         Total_Trans_Amt Total_Trans_ct Avg_Utilization_Ratio Use_Chip $ Exp_Type $
         Interest_Earned Delinquent_Acc Week_num2 Revenue;
   datalines;
708082083,Blue,200,0,87,01/01/2023,Week-1,Q1,2023,3544,1661,15149,111,0.469,Chip,Travel,4393.21,0,1,19742.21
708083283,Blue,445,1,108,01/01/2023,Week-1,Q1,2023,3421,2517,992,21,0.736,Swipe,Entertainment,69.44,0,1,1506.44
708084558,Blue,140,0,106,01/01/2023,Week-1,Q1,2023,8258,1771,1447,23,0.214,Chip,Bills,202.58,0,1,1789.58
708085458,Blue,250,1,150,01/01/2023,Week-1,Q1,2023,1438.3,0,3940,82,0,Online,Grocery,236.4,0,1,4426.4
708086958,Blue,320,1,106,01/01/2023,Week-1,Q1,2023,3128,749,4369,59,0.239,Swipe,Fuel,1004.87,1,1,5693.87
708087001,Gold,550,1,140,04/02/2023,Week-14,Q2,2023,5200,1980,6210,88,0.381,Chip,Food,1320.5,0,14,7830.5
708087550,Platinum,900,1,210,04/02/2023,Week-14,Q2,2023,12500,4200,10820,133,0.336,Online,Travel,2870.1,0,14,13890.1
708088123,Gold,550,0,140,07/03/2023,Week-27,Q3,2023,5200,2100,3120,45,0.404,Swipe,Grocery,540.3,0,27,3760.3
708089456,Silver,300,1,95,07/03/2023,Week-27,Q3,2023,2600,880,2480,38,0.338,Chip,Bills,410.2,0,27,2990.2
708090789,Platinum,900,1,210,10/02/2023,Week-40,Q4,2023,12500,3900,9120,120,0.312,Online,Entertainment,2410.6,0,40,11640.6
;
run;

data credlib.C_Customer;
   infile datalines dsd dlm=',';
   length Gender $1 Education_Level $12 Marital_Status $8 state_cd $2 Car_Owner $3
          House_Owner $3 Personal_loan $3 contact $9 Customer_Job $13 Age_group $5 Income_group $4;
   input Client_Num Customer_Age Gender $ Dependent_Count Education_Level $ Marital_Status $
         state_cd $ Zipcode Car_Owner $ House_Owner $ Personal_loan $ contact $ Customer_Job $
         Income Cust_Satisfaction_Score Age_group $ Income_group $;
   datalines;
708082083,24,F,1,Uneducated,Single,FL,91750,no,yes,no,unknown,Businessman,202326,3,20-30,High
708083283,62,F,0,Unknown,Married,NJ,91750,no,no,no,cellular,Selfemployeed,5225,2,60+,Low
708084558,32,F,1,Unknown,Married,NJ,91750,yes,no,no,unknown,Selfemployeed,14235,2,30-40,Low
708085458,38,M,2,Uneducated,Single,NY,91750,no,no,no,cellular,Blue-collar,45683,1,30-40,Med
708086958,48,M,4,Graduate,Single,TX,91750,yes,yes,no,cellular,Businessman,59279,1,40-50,Med
708087001,29,F,0,Graduate,Single,CA,91750,no,no,no,cellular,Whitecollar,38210,4,20-30,Med
708087550,55,M,3,Doctorate,Married,TX,91750,yes,yes,yes,cellular,Businessman,98120,3,50-60,High
708088123,41,F,2,College,Divorced,FL,91750,no,yes,no,unknown,Selfemployeed,27650,2,40-50,Med
708089456,33,M,1,High School,Married,NY,91750,yes,no,no,cellular,Blue-collar,31240,3,30-40,Med
708090789,47,F,0,Graduate,Single,CA,91750,no,yes,no,cellular,Whitecollar,64890,4,40-50,High
;
run;

proc sql;

select *
from credlib.C_Customer(obs=15);

run;


proc sql;

select *
from credlib.C_Transation(obs=15);

run;
