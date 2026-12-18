/* Simulated stand-in for chinook.customers and chinook.invoices (6 customers, 12 invoices). */
data customers;
  input CustomerID Country :$8.;
  datalines;
1 USA
2 USA
3 Canada
4 Germany
5 Germany
6 France
;
run;

data invoices;
  input InvoiceID CustomerID Total;
  datalines;
1 1 10
2 1 5
3 2 8
4 3 4
5 3 6
6 4 3
7 4 7
8 5 9
9 5 1
10 6 2
11 6 6
12 2 4
;
run;

title "Before: as written (no join condition)";
proc sql;
select count(b.InvoiceID) as Number_Of_Orders, sum(b.Total) as Total,
       case when a.country = 'USA' or a.country = 'Canada' then 'Americas'
            else 'Europe' end as Region
from customers as a, invoices as b
group by Region
order by Total desc;
quit;

title "After: with the join condition";
proc sql;
select count(b.InvoiceID) as Number_Of_Orders, sum(b.Total) as Total,
       case when a.country = 'USA' or a.country = 'Canada' then 'Americas'
            else 'Europe' end as Region
from customers as a, invoices as b
where a.customerID = b.customerID
group by Region
order by Total desc;
quit;
