-- create database loan_default;
SELECT * FROM loan_default.loan_applications;

-- -Q1: what is the overaall defsult rate?

select count(*) as total_loans ,sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from loan_applications ;
 
 -- Q2: How does it break down by credit score range?
 
 select case 
			when bp.credit_score between 520 and 599 then '520-599'
			when bp.credit_score between 600 and  649 then '600-649'
			when bp.credit_score between 650 and 699 then '650-699'
			when bp.credit_score between 700 and 749 then '700-749'
			when bp.credit_score >750 then '750+'
			else '<520'
			end as cs_group,
    count(*) as total_loans ,sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by cs_group
 order by cs_group asc;


-- Q3: Is there a relationship between borrowers debt to income (DTI) ratio and loan default?

select
	case
    when dti_ratio between 0 and 10 then '0-10'
        when dti_ratio between 11 and 20 then '11-20'
            when dti_ratio between 21 and 30 then '21-30'
                when dti_ratio between 31 and 40 then '31-40'
                    when dti_ratio between 41 and 50 then '41-50'
                    else '50+'
                    end as dti_group,
                    count(*) as total_loans ,sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by dti_group
 order by dti_group asc;

-- Q4: which loan purposes have highest deafult in loan repayment?
select loan_purpose,count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by loan_purpose
 order by pct_default desc;
 
 -- Q5: Does the avg.loan amount differ significantly between Defaulted and non-defaulted  loans?
 
 select la.defaulted,round(avg(la.loan_amount)) as avg_loan_amt,
 min(la.loan_amount) as Min_loan,
 max(la.loan_amount) as Max_loan from
 loan_applications la
 group by la.defaulted ;
 
 -- Q6: How the employment status effect default risk ?
 
 select bp.employment_status,count(*) as total_loans,
 sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by bp.employment_status
 order by pct_default desc;
 
 -- Q7: How do years employed effect default risk?
 select case 
			when bp.years_employed <2 then '0-2'
			when bp.years_employed between 2 and 5 then '2-5'
			when bp.years_employed between 5  and 10 then '5-10'
			when bp.years_employed between 10 and 15 then '10-15'
			when bp.years_employed between 15 and 20 then '15-20'
			else '20+'
			end as years_group,
    count(*) as total_loans ,sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by years_group
 order by                      -- here order by years group do not work. hence case statement used.
		case years_group
        when '0-2' then 1
        when '2-5' then 2
        when '5-10' then 3
        when '10-15' then 4
        when '15-20' then 5
        else 6
        end asc;
 -- Q8; Are Borrowers with less than 2 years of employment nmore likely to default?
-- based on  above query, the answer is yes @35% probablity.

 select case 
			when bp.years_employed <2 then '0-2'
			else '2+'
            end as years_group,
    count(*) as total_loans ,sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*) *100) as pct_default
 from borrower_profiles bp
 join loan_applications la using(borrower_id)
 group by years_group
 order by  years_group asc   ;
	
