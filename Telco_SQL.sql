-----------------------1------------------------------------
select COUNT(*) as customer_contract
from telco_clean
where Contract= 'Two year'
-----------------------2------------------------------------
select COUNT(*) as senior_churned
from telco_clean
where SeniorCitizen= 'Yes' and Churn= 'Yes'
-----------------------3------------------------------------
select COUNT(*) as tenure_churned
from telco_clean
where tenure > 60 and Churn= 'Yes'
-----------------------4------------------------------------
select AVG(MonthlyCharges) as avg_monthly
from telco_clean
where InternetService= 'Fiber optic'
-----------------------5------------------------------------
select PaymentMethod, count(PaymentMethod) as count_payment
from telco_clean
group by PaymentMethod
order by count(PaymentMethod)desc
-----------------------6------------------------------------
select InternetService,CAST(100 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by InternetService
order by churn_rate_pct desc
-----------------------7-------------------------------------
select Contract, CAST(AVG(CAST(tenure AS FLOAT)) 
AS DECIMAL(6,2)) AS avg_tenure, CAST(AVG(MonthlyCharges)
AS DECIMAL(8,2)) AS avg_monthly_charges
from telco_clean
group by Contract
-----------------------8------------------------------------
select gender,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by gender
order by churn_rate_pct desc
-----------------------9------------------------------------
select top 1 PaymentMethod,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by PaymentMethod 
having sum(ChurnFlag) > 30
----------------------10------------------------------------
select  top 3 customerID
from telco_clean
where Churn= 'No'
group by customerID
order by  sum(TotalCharges)desc 
----------------------11------------------------------------
select   spend_segment, CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct,  COUNT(*)as Customers
from(select ChurnFlag, 
case when MonthlyCharges < 35 then'Low'
when MonthlyCharges <= 70 then'Medium'
Else  'High'
End as spend_segment
from telco_clean)as t
group by spend_segment
order by churn_rate_pct desc
----------------------12-------------------------------------
select TechSupport, CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
where InternetService <>'No'
group by TechSupport
----------------------13-------------------------------------
select  COUNT(*)as Customers,Contract,InternetService, 
CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct 
from telco_clean
group by Contract,InternetService
order by churn_rate_pct desc 
----------------------14-------------------------------------
select TenureGroup,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by TenureGroup
order by churn_rate_pct desc
----------------------15-------------------------------------
select PaperlessBilling,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by PaperlessBilling
order by churn_rate_pct desc
----------------------16-------------------------------------
select PhoneService,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
group by PhoneService
order by churn_rate_pct desc
----------------------17-------------------------------------
select MultipleLines,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
where PhoneService = 'Yes'
group by MultipleLines
order by churn_rate_pct desc
----------------------18-------------------------------------
select  TenureGroup,CAST(100.0 * sum(ChurnFlag) / COUNT(*)
AS DECIMAL(5,2)) AS churn_rate_pct
from telco_clean
where Contract = 'Month-to-month'
group by TenureGroup
order by churn_rate_pct desc
----------------------19-------------------------------------
select 'OnlineSecurity' as feature, OnlineSecurity as has_service,
COUNT(*) AS customers, SUM(ChurnFlag) AS churned,
CAST(100.0 * SUM(ChurnFlag)/COUNT(*)as DECIMAL(5,2))aschurn_rate_pct
from  telco_clean 
where InternetService <> 'No'
group by  OnlineSecurity

UNION ALL
select 'OnlineBackup', OnlineBackup, COUNT(*), SUM(ChurnFlag),
 CAST(100.0 * SUM(ChurnFlag) / COUNT(*) as DECIMAL(5,2))
from telco_clean 
where InternetService <> 'No'
group by  OnlineBackup
UNION ALL

select 'DeviceProtection', DeviceProtection, COUNT(*), SUM(ChurnFlag),
 CAST(100.0 * SUM(ChurnFlag) / COUNT(*) as DECIMAL(5,2))
from telco_clean 
where InternetService <> 'No'
group by  DeviceProtection

UNION ALL
select 'StreamingTV', StreamingTV, COUNT(*), SUM(ChurnFlag),
CAST(100.0 * SUM(ChurnFlag) / COUNT(*) as DECIMAL(5,2))
from telco_clean
where InternetService <> 'No' 
group by  StreamingTV

UNION ALL
select 'StreamingMovies', StreamingMovies, COUNT(*), SUM(ChurnFlag),
CAST(100.0 * SUM(ChurnFlag) / COUNT(*) AS DECIMAL(5,2))
from telco_clean 
where InternetService <> 'No' 
group by StreamingMovies
order by feature, has_service ;






