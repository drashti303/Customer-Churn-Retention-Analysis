CREATE DATABASE telco_customer_churn;

USE telco_customer_churn;

CREATE TABLE telco_churn_raw (
    CustomerID INT PRIMARY KEY,
    Age INT,
    Gender VARCHAR(20),
    Tenure INT,
    MonthlyCharges DECIMAL(10,2),
    Contract VARCHAR(30),
    PaymentMethod VARCHAR(30),
    TotalCharges DECIMAL(12,2),
    Churn VARCHAR(5)
);

show tables;


-- Check churn distribution 
SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM telco_churn_raw),
        2
    ) AS customer_percentage
FROM telco_churn_raw
GROUP BY Churn;

-- which contract type has the highest customer churn rate.
select  contract ,
		SUM(case
				when churn = 'yes' then 1 else 0 end) as churned_customer ,
		SUM(case
				when churn = 'no' then 1 else 0 end) as retained_customer ,
		round(SUM(case
				when churn = 'yes' then 1 else 0 end) * 100.0 / count(*), 2 ) as churned_Rate
from telco_churn_raw
group by contract
order by churned_Rate;

 select min(tenure), max(tenure) from telco_churn_raw;

-- Are newer customers more likely to leave?
 select case when tenure between 0 and 12 then 'New customer'
			  when tenure between 13 and 24 then 'Developing'
              when tenure between 25 and 48 then 'Established'
              when tenure between 49 and 72 then 'Loyal'
		 end as customer_segment,
         count(*),
         sum(case when churn = 'yes' then 1 else 0 end) as Churned,
         round(SUM(case
				when churn = 'yes' then 1 else 0 end) * 100.0 / count(*), 2 ) as churned_Rate
from telco_churn_raw
group by customer_segment
order by churned_Rate desc;

-- Does the payment method have any relationship with customer churn?
 select PaymentMethod, 
	    count(*) as total_customer,
		sum(case when churn = 'yes' then 1 else 0 end) as Churned ,
		SUM(case
				when churn = 'no' then 1 else 0 end) as retained_customer ,
		round(SUM(case
				when churn = 'yes' then 1 else 0 end) * 100.0 / count(*), 2 ) as churned_Rate
from telco_churn_raw
 group by PaymentMethod;

-- Which contract types have a churn rate higher than the overall company churn rate?
WITH contract_analysis AS (

    SELECT
        Contract,
        COUNT(*) AS Total_Customers,

        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) AS Churned_Customers,

        ROUND(
            SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*),
            2
        ) AS Churn_Rate

    FROM telco_churn_raw
    GROUP BY Contract
),

overall_churn AS (

    SELECT
        ROUND(
            SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*),
            2
        ) AS Overall_Churn_Rate

    FROM telco_churn_raw
)

SELECT
    ca.Contract,
    ca.Total_Customers,
    ca.Churned_Customers,
    ca.Churn_Rate,
    oc.Overall_Churn_Rate

FROM contract_analysis ca
CROSS JOIN overall_churn oc

WHERE ca.Total_Customers >= 10000
  AND ca.Churn_Rate > oc.Overall_Churn_Rate

ORDER BY ca.Churn_Rate DESC;
 
