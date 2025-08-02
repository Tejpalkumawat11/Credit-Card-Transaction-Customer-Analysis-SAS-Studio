proc import datafile="/home/u64284505/Credit Card T and C/C_Transation.csv"
out= credlib.C_Transation
dbms=csv
replace;
getnames=yes;
run;



proc import datafile="/home/u64284505/Credit Card T and C/C_Customer.csv"
out= credlib.C_Customer
dbms=csv
replace;
getnames=yes;
run;


libname credlib "/home/u64284505/Credit Card T and C";
libname macroc "/home/u64284505/Credit Card T and C";


proc sql;

select *
from credlib.C_Customer(obs=15);

run;


proc sql;

select *
from credlib.C_Transation(obs=15);

run;