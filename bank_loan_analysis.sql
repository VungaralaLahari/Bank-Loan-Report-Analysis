CREATE DATABASE bank;

USE bank;

CREATE TABLE financial_loan (
    id BIGINT,
    address_state VARCHAR(10),
    application_type VARCHAR(50),
    emp_length VARCHAR(20),
    emp_title VARCHAR(255),
    grade VARCHAR(5),
    home_ownership VARCHAR(30),
    issue_date VARCHAR(50),
    last_credit_pull_date VARCHAR(50),
    last_payment_date VARCHAR(50),
    loan_status VARCHAR(50),
    next_payment_date DATE,
    member_id BIGINT,
    purpose VARCHAR(100),
    sub_grade VARCHAR(5),
    term VARCHAR(20),
    verification_status VARCHAR(50),
    annual_income DECIMAL(15,2),
    dti DECIMAL(10,4),
    installment DECIMAL(15,2),
    int_rate DECIMAL(8,4),
    loan_amount DECIMAL(15,2),
    total_acc INT,
    total_payment DECIMAL(15,2)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/shara/Desktop/LAHARI/2025/Resume Projects/bank_loan_report_analysis/financial_loan.csv'
INTO TABLE financial_loan
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT * 
FROM financial_loan 
LIMIT 10;

# total loan applications 
SELECT COUNT(id) as Total_Loan_Applications
FROM financial_loan;

# month to date -> total loan applications 
SELECT COUNT(id) AS MTD_Total_Applications
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y')) = 12;

# previous mtd -> total loan applications 
SELECT COUNT(id) AS PMTD_Total_Applications
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y')) = 11;

# TOTAL FUNDED AMOUNT 
SELECT SUM(loan_amount) AS Total_Funded_Amount 
FROM financial_loan;

# MTD -> total funded amount 
SELECT SUM(loan_amount) AS MTD_Total_Funded_Amount 
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=12;

# PMTD -> total funded amount
SELECT SUM(loan_amount) AS _PMTD_Total_Funded_Amount 
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=11;

# TOTAL AMOUNT RECEIVED
SELECT SUM(total_payment) AS Total_Amount_Received 
FROM financial_loan; 

# mtd -> TOTAL AMOUNT RECEIVED
SELECT SUM(total_payment) AS MTD_Total_Amount_Received 
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=12;

# pmtd -> TOTAL AMOUNT RECEIVED
SELECT SUM(total_payment) AS PMTD_Total_Amount_Received 
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=11;

# AVERAGE INTEREST RATE 
SELECT ROUND(AVG(int_rate)*100,2) AS Avg_Interest_Rate 
FROM financial_loan;

# mtd -> avg interest rate
SELECT ROUND(AVG(int_rate)*100,2) AS MTD_Avg_Interest_Rate
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=12;

# Pmtd -> avg interest rate
SELECT ROUND(AVG(int_rate)*100,2) AS PMTD_Avg_Interest_Rate
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=11;


# AVERAGE DTI 
SELECT ROUND(AVG(dti)*100,2) AS Avg_DTI
FROM financial_loan;

# MTD -> avg dti 
SELECT ROUND(AVG(dti)*100,2) AS MTD_Avg_DTI
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=12;

# PMTD -> avg dti 
SELECT ROUND(AVG(dti)*100,2) AS PMTD_Avg_DTI
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y'))=11;

# -----------------------------------------
# GOOD LOAN 
# ------------------------------------------ 

# Good loan percentage 
SELECT 
(COUNT(CASE 
			WHEN loan_status='Fully Paid' OR loan_status='Current' THEN id 
            END)*100.0)/COUNT(id) AS Good_Loan_percentage
FROM financial_loan;

# Good Loan Applications 
SELECT 
(COUNT(CASE 
			WHEN loan_status='Fully Paid' OR loan_status='Current' THEN id 
            END)*100.0) AS Good_Loan_Applications
FROM financial_loan;

# Good Loan Funded Amount 
SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

# Good Loan Amount Received 
SELECT SUM(total_payment) AS Good_Loan_Amount_Received
FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

# -----------------------------------------
# BAD LOAN 
# ------------------------------------------ 
# Bad loan percentage 
SELECT 
    (COUNT(CASE
        WHEN loan_status = 'Charged Off' THEN id
    END) * 100.0) / COUNT(id) AS Bad_Loan_percentage
FROM
    financial_loan;

# Bad Loan Applications 
SELECT 
(COUNT(CASE 
			WHEN loan_status='Charged Off' THEN id 
            END)*100.0) AS Bad_Loan_Applications
FROM financial_loan;

# Bad Loan Funded Amount 
SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM financial_loan
WHERE loan_status = 'Charged Off';

# Bad Loan Amount Received 
SELECT SUM(total_payment) AS Bad_Loan_Amount_Received
FROM financial_loan
WHERE loan_status = 'Charged Off';

# -----------------------------------
# LOAN STATUS
# -----------------------------------
SELECT
        loan_status,
        COUNT(id) AS Total_Loan_Applications,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
FROM financial_loan
GROUP BY loan_status;

# MTD 
SELECT loan_status, 
	SUM(total_payment) AS MTD_Total_Amount_Received, 
	SUM(loan_amount) AS MTD_Total_Funded_Amount 
FROM financial_loan
WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%y')) = 12 
GROUP BY loan_status;

# -------------------------------------
# BANK LOAN REPORT 
# -------------------------------------

# monthly trend by issue date 
SELECT 
    MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y')) AS Month_Number,
    MONTHNAME(STR_TO_DATE(issue_date, '%d-%m-%Y')) AS Month_Name,
    COUNT(id) AS Total_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Received_Amount
FROM financial_loan
GROUP BY 
    MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y')),
    MONTHNAME(STR_TO_DATE(issue_date, '%d-%m-%Y'))
ORDER BY 
    MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y'));
    
# STATE WISE ANALYSIS 
SELECT address_state ,
	COUNT(id) AS Total_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Received_Amount
FROM financial_loan
GROUP  BY address_state
ORDER BY COUNT(id) DESC;

# Loan Analysis 
SELECT term ,
COUNT(id) AS Total_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Received_Amount
FROM financial_loan
GROUP BY term;

# employee length 
SELECT 
	emp_length AS Employee_Length, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY emp_length
ORDER BY emp_length;

# purpose 
SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY purpose
ORDER BY purpose;

# house ownership 
SELECT 
	home_ownership AS Home_Ownership, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY home_ownership
ORDER BY home_ownership;

# to see the purpose grade specific 
SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
WHERE grade = 'A'
GROUP BY purpose
ORDER BY purpose;





