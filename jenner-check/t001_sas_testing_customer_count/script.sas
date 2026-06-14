/*Check that SAS can execute a simple step*/

data _null_;
run;

/* Sample customers table so the customer-count query below has data to read */
data customers;
    infile datalines dsd;
    input id gender $ region $;
    datalines;
1,F,East
2,M,West
3,F,East
4,M,North
5,F,South
6,M,East
7,F,West
8,M,North
9,F,South
10,M,East
;
run;

/*Count the number of customers*/
proc sql;
    select count(gender) as customer_count
    from customers;
quit;
