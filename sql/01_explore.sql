-- Q0: Total rows = 45211
SELECT COUNT(*)
FROM bank;

-- Q1: Clients who said yes = 5289
SELECT COUNT(*) 
FROM bank
WHERE y is TRUE;

-- Q2: Clients who are retired = 2264
SELECT COUNT(*) 
FROM bank
WHERE job = 'retired';

-- Q3: Clients who have a negative balance = 3766
SELECT COUNT(*) 
FROM bank
WHERE balance < 0;

-- Q4: Clients contacted in May = 13766
SELECT COUNT(*) 
FROM bank
WHERE month = 'may';

-- Q5: Clients that said yes and had a successful previous campaign = 978
SELECT COUNT(*) 
FROM bank
WHERE y IS TRUE
AND poutcome = 'success';