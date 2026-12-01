SHOW databases;

create database bankingDB;
use bankingDB;

create table customers(
customerID int,
firstname varchar(50),
lastname varchar(50),
email varchar(100),
phone varchar(10)
);

alter table customers
add constraint PK_CustomerID primary key (customerID);

alter table customers
add DateofBirth date;

desc customers;

select * from customers; 

ALTER table customers
ADD AccountCreationDate Date;

create table Accounts(
AccountID int,
AccountType varchar(20),
balance decimal(10,2)
);
alter table accounts
add constraint PK_AccountId primary key (AccountID);

alter table accounts
add constraint Chk_MinBalance
check (balance >= 1000);

alter table accounts
add CustomerID int;

alter table accounts
add constraint FK_Account_Customers
foreign key (customerID)
references customers(customerID);

alter table accounts
add BranchID int;

alter table accounts
add constraint FK_Account_Branches
foreign key (BranchID)
references branches(BranchID);

desc accounts;

create table transactions(
TransactionID int,
TransactionDate date,
Ammount decimal(10,2),
TransationType varchar(20)
);
alter table transactions
add constraint PK_TransactionID primary key (TransactionID);

alter table transactions
add AccountID int;

alter table transactions
add constraint FK_Transaction_Account
foreign key (AccountID)
references accounts(accountid);

desc transactions;

create table Branches(
BranchID int,
BranchName varchar(100),
BranchAddress varchar(200),
BranchPhone varchar(10)
);
alter table Branches
add constraint PK_BranchID primary key (branchID);

create table AccountBranches(
AssigmentDate date
);

drop table accountbranches;


    desc accountbranches;
    
select * from branches;

create table Loans(
LoanID int,
LoanAmount decimal(10,2),
InterestRate decimal(5,2),
Startdate date,
Enddate date
);
alter table loans
add constraint PK_LoanID primary key (LoanID);

alter table loans
add CustomerID int;

alter table loans
add constraint FK_Loans_Customers
foreign key (CustomerID)
references customers(customerID);

desc loans;

alter table loans
change Enddtae EndDate date;

alter table customers
modify phone varchar(20);

alter table customers
modify firstname varchar(50) NOT null;

desc customers;

alter table customers
add constraint UN_Email unique (Email);

alter table customers
alter column lastname set default "NA";

desc transactions;

select * from accounts;

create table KYC(
KYC_ID int primary key,
Adhar_num varchar(15),
Pan_num varchar(15),
customerID int,
foreign key (customerID) references customers(customerID)
);

desc kyc;

alter table kyc
modify Adhar_num varchar(15) not null;

alter table kyc
modify Pan_num varchar(10) not null;

show create table Accounts;

select
constraint_name,
constraint_type
from information_schema.table_constraints
where table_schema = 'bankingdb'
and table_name = 'accounts';

-- this is only for check table


-- DML START :-

insert into customers
values(101,'Amit','Sharma','amit@gmail.com','9876543210','2024-01-15','1998-05-10');

select * from customers;

insert into customers(customerID,Firstname,Lastname,Email,Phone,accountcreationdate,dateofbirth)
values(102,'Priya','Patil','priya@gmail.com','9876543211','2024-02-01','1999-08-22');

insert into customers(phone,email,lastname,firstname,accountcreationdate,dateofbirth,customerID)
values('9876543212','rahul@gmail.com','Verma','Rahul','2024-03-12','1997-11-14',103);
INSERT INTO Customers
VALUES
(104,'Sneha','Joshi','sneha@gmail.com','9876543213','2024-04-18','2000-01-05'),
(105,'Karan','Mehta','karan@gmail.com','9876543214','2024-05-25','1996-12-30');

alter table branches
modify BranchPhone varchar(15);

INSERT INTO Branches
VALUES
(1,'Nagpur Branch','Sitabuldi, Nagpur','0712-123456'),
(2,'Pune Branch','Shivaji Nagar, Pune','020-223344'),
(3,'Mumbai Branch','Andheri, Mumbai','022-334455');

select * from branches;

INSERT INTO Accounts
VALUES
(1001,'Savings',25000,101,1),
(1002,'Current',45000,102,2),
(1003,'Savings',18000,103,1),
(1004,'Current',72000,104,3),
(1005,'Savings',15000,105,2);

INSERT INTO Transactions
VALUES
(1,'2025-01-10',5000,'Deposit',1001),
(2,'2025-01-12',2000,'Withdrawal',1001),
(3,'2025-01-13',7000,'Deposit',1002),
(4,'2025-01-15',3000,'Withdrawal',1003),
(5,'2025-01-16',10000,'Deposit',1004);

select * from transactions;

INSERT INTO Loans
VALUES
(501,500000,8.5,'2024-01-01','2029-01-01',101),
(502,250000,9.0,'2024-03-15','2028-03-15',103),
(503,700000,7.8,'2024-06-20','2031-06-20',104);

select * from loans;

update customers
set email = 'amit2026@gmail.com'
where customerID = 101;

update customers
set lastname = 'Joshi'
where customerID =102;

 select * from customers;
 
 update branches
 set branchaddress = 'Civil Lines, Nagpur',
 branchphone = '0712-562692'
 where branchid = 1;
 
 select * from KYC;
 
 insert into KYC
 values(701,'2753-6326-2678','HNF3678578',101),
 (702,'2738-6372-8356','HFDF749639',102),
 (703,'3648-6283-7363','HJJ739679',103);
 
alter table KYC
modify Pan_num varchar(15);

delete from KYC where KYC_ID = 702;

delete from kyc;

-- DQL START :-

select firstname,email from customers;

select * from accounts
where balance > 40000;

select AccountID,accounttype,balance from accounts
where balance > 40000;

select AccountID,accounttype,balance from accounts
where accounttype = "current";

select * from customers
where customerid = 104;

-- AND Oprater
select * from accounts
where AccountType = 'savings' and balance >= 20000;

select * from accounts;

-- OR Oprater
select * from accounts
where AccountType = 'savings' or balance >= 20000;

-- NOT Oprater
select * from accounts
where not accounttype = 'savings';

select * from accounts
where  accounttype <> 'savings';

select * from accounts
where accounttype != 'savings';

-- IN OPrater
select * from loans
where interestrate = 8.50 or interestrate = 9;

select * from loans
where interestrate in (8.5,9);

-- BETWEEN Oprator
select * from loans
where interestrate between 7.5 and 8.5;

select * from accounts
where AccountType = 'current' and balance between 20000 and 60000;

-- LIKE Oprator
select * from customers
where lastname like 'J%';

select * from customers
where lastname like '%a';

select * from customers
where firstname like 'A___';

 -- Sorting 
 select * from accounts
 order by balance;
 
  select * from accounts
 order by balance desc;
 
 select * from accounts
 order by balance desc, BranchID desc; 
 
 
 insert INTO branches (BranchID, BranchName, BranchAddress, BranchPhone) VALUES
(4, 'Nashik Branch',      'College Road, Nashik',      NULL),
(5, 'Chandrapur Branch',  NULL,                        '07172-250100'),
(6, 'Aurangabad Branch',  'Station Road, Aurangabad',  '0240-334455');

select * from branches;

INSERT INTO customers (customerID, FirstName, lastname, email, Phone, AccountCreationDate, DateOfBirth) VALUES
(106, 'Neha',   'Kulkarni', 'neha.k@gmail.com',       '9876543215', '2024-06-10', '1995-03-18'),
(107, 'Vikram', 'Singh',    NULL,                     '9876543216', '2024-07-01', '1994-07-07'),
(108, 'Anjali', NULL,       'anjali@outlook.com',     NULL,         '2024-08-14', '2001-09-12'),
(109, 'Rohan',  'Deshmukh', 'rohan.d@yahoo.com',      '9876543218', NULL,         '1993-02-25'),
(110, 'Pooja',  'Joshi',    'pooja@gmail.com',        '9876543219', '2024-09-30', NULL),
(111, 'Suresh', 'Patil',    NULL,                     NULL,         '2024-10-05', '1990-06-15'),
(112, 'Meera',  'Nair',     'meera.nair@gmail.com',   '9876543221', '2025-01-20', '1999-12-01'),
(113, 'Amit',   'Verma',    'amitv@rediffmail.com',   '9876543222', '2025-02-11', '1998-05-10'),
(115, 'Sanjay', 'Mehta',    'sanjay.m@gmail.com',     NULL,         '2025-04-09', '1988-10-28');

INSERT INTO customers (customerID, FirstName, email, Phone, AccountCreationDate, DateOfBirth) VALUES
(114, 'Kavita', 'kavita@gmail.com', '9876543223', '2025-03-03', '2002-04-17');

select * from customers;

INSERT INTO accounts (AccountID, AccountType, Balance, CustomerID, BranchID) VALUES
(1006, 'Savings', 32000.00,  106,  1),
(1007, 'Current', 150000.00, 107,  3),
(1008, 'Savings', NULL,      108,  2),
(1009, NULL,      5000.00,   109,  4),
(1010, 'Savings', 1000.00,   110,  4),
(1011, 'Current', 98000.00,  111,  5),
(1012, 'Savings', 12000.00,  112,  NULL),
(1013, 'Current', 27500.50,  101,  3),
(1014, 'Savings', 60000.00,  NULL, 1),
(1015, 'Savings', 8500.00,   113,  2);

select * from accounts;

INSERT INTO kyc (kyc_id, adhar_num, pan_num, customerid ) VALUES
(1, '234567890123', 'ABCPS1234A', 101),
(2, '345678901234', 'BCDPJ2345B', 102),
(3, '456789012345', 'CDEPV3456C', 103),
(4, '567890123456', 'DEFPJ4567D', 104),
(5, '678901234567', 'EFGPM5678E', 105),
(6, '789012345678', 'FGHPK6789F', 106),
(7, '890123456789', 'GHIPS7890G', 107),
(8, '901234567890', 'HIJPD8901H', 109),
(9, '112233445566', 'IJKPN9012I', 112);

select * from kyc;

INSERT INTO loans (LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID) VALUES
(504, 400000.00, 8.25, '2025-01-10', '2030-01-10', 105),
(505, 150000.00, NULL, '2025-02-01', '2027-02-01', 106),
(506, 900000.00, 7.50, '2025-03-05', NULL,         107),
(507, NULL,      9.50, '2025-04-01', '2029-04-01', 109),
(508, 300000.00, 8.50, '2025-05-15', '2030-05-15', 101),
(509, 120000.00, 10.00,'2025-06-01', '2026-06-01', NULL);

INSERT INTO transactions (TransactionID, TransactionDate, Ammount, TransationType, AccountID) VALUES
(6,  '2025-01-18', 1500.00,  'Deposit',    1005),
(7,  '2025-01-20', NULL,     'Deposit',    1006),
(8,  '2025-02-02', 4500.00,  'Withdrawal', 1006),
(9,  '2025-02-05', 20000.00, 'Deposit',    1007),
(10, '2025-02-10', 2500.00,  NULL,         1007),
(11, '2025-02-14', 800.00,   'Transfer',   1001),
(12, '2025-02-20', 12000.00, 'Transfer',   1004),
(13, '2025-03-01', 6000.00,  'Deposit',    NULL),
(14, '2025-03-05', 3500.00,  'Withdrawal', 1010),
(15, NULL,         9000.00,  'Deposit',    1011),
(16, '2025-03-15', 500.00,   'Withdrawal', 1002),
(17, '2025-03-18', 15000.00, 'Deposit',    1013),
(18, '2025-04-01', 2200.00,  'Withdrawal', 1013),
(19, '2025-04-10', 7500.00,  'Deposit',    1001),
(20, '2025-04-12', 1000.00,  'Transfer',   1015);

select * from transactions;

-- distinct 
select distinct accounttype from accounts;

select distinct customerid from loans;

-- Limit clause
select * from transactions
limit 5;

select * from transactions;
order by Ammount desc
limit 3;

-- find top 2 from amount with withdrawal 
select * from transactions
where TransationType = 'withdrawal'
order by Ammount desc
limit 3;

-- Offset clause
select * from customers
limit 5 offset 5;

select * from loans
order by LoanAmount desc
limit 1 offset 2;

select * from customers;

-- Null
select customerid, firstname , lastname, email, phone from customers
where lastname is null or phone is null ;

select * from customers
where lastname is not null;

-- Case statements
select * from loans;

select loanid, loanamount, customerid,
case
when loanamount >= 500000 then "High value loan"
when loanamount >= 20000 then "Medium value loan"
else "Low value loan"
end as loancategory
from loans;
 
 -- Length funcation
select length("नागपुर");
select length("NAGPUR") as "NOofCharacters";
select char_length("नागपुर");
select char_length("NAGPUR");

-- Concat funcation
select concat(firstname, " " ,lastname) as fullname, phone,email from customers;

-- Substring funcation
select substr("hello world buddy",7,6);

select concat(substr(firstname,1,1) ".",lastname) as fullname, phone, email, customerid from customers;

-- Mathematicals funcation

-- Avg Funcation
select avg(balance) from accounts
where AccountType = "savings";

-- Round funcation
select round(avg(balance),2), accounttype from accounts
where AccountType = "savings";

-- Ceil funcation
select ceil(avg(balance)) from accounts
where AccountType = "savings";

-- Floor funcation
select floor(avg(balance)) from accounts
where AccountType = "savings";


-- Date Funcations

-- Now
select now();

-- Curdate
select curdate() as 'today date';


-- Curtime
select curtime() as "time";

-- Year Month Day
select firstname, year(dateofbirth), month(dateofbirth), day(dateofbirth) from customers;

select customerid, firstname, dateofbirth,
year(curdate()) - year(dateofbirth) as AGE
from customers;

-- Datediff funcation
select customerid, firstname,
round(datediff(curdate(),dateofbirth) / 365,1)
from customers;

select customerid, firstname,
concat(firstname, " Age is " , round(datediff(curdate(),dateofbirth) / 365,1)) as Age
from customers;

-- Date_add funcation
select concat(firstname, " ", lastname) as Fullname, accountcreationdate,
date_add(accountcreationdate, interval 1 year) as KYCRenewal
from customers;

-- Date_sub funcation
select date_sub(curdate(), interval 7 day);


-- Aggregates funcations

-- Total balance in all accounts
select  customerid, sum(balance) as Totalbalnce
from accounts;

-- Group By
select transationtype, sum(ammount) as TotalAmmount
from transactions
group by TransationType;

select accounttype, branchid, count(*)
from accounts
group by AccountType, branchid;

-- Having clause
select transationtype, sum(ammount) as TotalAmmount
from transactions
group by TransationType
having sum(ammount) > 10000;

select * from transactions;

select year(accountcreationdate) as years, count(*) as TotalCustomers
from customers
group by years;

select  CustomerID, sum(loanamount) as TotalLoan
from loans
group by  customerid; 


select * from loans;

select distinct branchid, balance from accounts
where balance > 30000;

-- Joins

-- 1. Innner Join
select c.customerid, concat(c.firstname, " ", c.lastname) as FullName,a.AccountType, a.balance 
from customers c
inner join accounts a
on c.customerID = a.CustomerID;

select c.Customerid, concat(c.firstname, " ", c.lastname) as FullName, c.phone, l.loanamount
from customers c
inner join loans l 
on c.customerid = l.CustomerID;

-- Get customer name ,account type , balance ,branch name from related tables
SELECT
c.FirstName,LASTNAME,
a.AccountType,
a.Balance,
b.BranchName
FROM Customers c
JOIN Accounts a
ON c.CustomerID = a.CustomerID
JOIN Branches b
ON a.BranchID = b.BranchID;

-- LEFT JOIN
-- RETURNS ALL ROWS FROM THE LEFT TABLE , AND , MATCHED ROWS FROM THE RIGHT
-- GET DATA FOR ALL CUSTOMERS AND SHOW THEIR BALANCE.
USE bankingdb;

SELECT
c.FirstName,
c.LastName,
a.AccountType,
a.Balance,
b.BranchName
FROM Customers c
JOIN Accounts a
ON c.CustomerID = a.CustomerID
JOIN Branches b
ON a.BranchID = b.BranchID;


-- LEFT JOIN
SELECT
c.FirstName,
c.LastName,
a.AccountType,
a.Balance,
b.BranchName
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerID = a.CustomerID
LEFT JOIN Branches b
ON a.BranchID = b.BranchID;

-- RIGHT JOIN
SELECT
c.FirstName,
c.LastName,
a.AccountType,
a.Balance,
b.BranchName
FROM Customers c
RIGHT JOIN Accounts a
ON c.CustomerID = a.CustomerID
LEFT JOIN Branches b
ON a.BranchID = b.BranchID;

-- FULL OUTER JOIN
select * from customers c
left join accounts a
on c.customerid=a.customerid
union
select * from customers c
right join accounts a
on  c.customerID= a. customerid;

-- CROSS JOIN
SELECT * FROM CUSTOMERS C
CROSS JOIN ACCOUNTS A;

-- FIND THE NUMBER OF ACCOUNTS HELD BY EACH CUST0MER

SELECT
c.CustomerID,
c.FirstName,
c.LastName,
COUNT(a.AccountID) AS Total_Accounts
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;

-- FIND THE NO OF CUSTOMERS FOR EACH ACCOUNT TYPE
SELECT
c.CustomerID,
c.FirstName,
c.LastName,
COUNT(a.AccountID) AS Total_Accounts
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;

-- FIND THE NO OF CUSTOMERS FOR EACH ACCOUNT TYPE

SELECT AccountType, COUNT(CustomerID) AS No_Of_Customers
FROM Accounts
GROUP BY AccountType;

   SELECT
c.CustomerID,
c.FirstName,
c.LastName,
COUNT(a.AccountID) AS Total_Accounts
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING Total_Accounts > 1;

-- FIND THE CUSTOMERS WHO HAVE NEVER PERFORMED A GTRANSACTIONS

SELECT c.CustomerID, c.FirstName, c.LastName, a.AccountID
FROM Customers c
JOIN Accounts a
ON c.CustomerID = a.CustomerID
LEFT JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.transactionID IS NULL;

-- SELF JOIN
-- Not a new keyboard - just a regular join where a table is joined to itself,
-- using two aliases. perfect for hierarchies: here, matching each
-- employee to their manager, who is also an employee.
create table employees (
employeeID int primary key,
employeename varchar(50) not null,
managerID int,
department varchar(50),
salary decimal(10,2),
joiningDate date,
branchID int,
foreign key (managerID)
references employees(employeeid),
foreign key (branchId)
references branches(branchID)
);
desc employees;
select * from branches;
INSERT INTO Employees
    (EmployeeID, EmployeeName, ManagerID, Department, Salary, JoiningDate, BranchID)
VALUES
    (1, 'Rajesh Sharma', NULL, 'Management', 120000.00, '2018-04-15', 1),
    (2, 'Priya Patel', 1, 'Human Resources', 75000.00, '2019-06-10', 2),
    (3, 'Amit Kumar', 1, 'Finance', 82000.00, '2020-01-20', 3),
    (4, 'Sneha Verma', 1, 'IT', 95000.00, '2019-09-05', 4),
    (5, 'Rahul Singh', 1, 'Sales', 78000.00, '2021-03-12', 5),

    (6, 'Neha Joshi', 2, 'Human Resources', 55000.00, '2021-07-19', 1),
    (7, 'Vikas Gupta', 2, 'Human Resources', 52000.00, '2022-02-14', 2),
    (8, 'Pooja Mehta', 3, 'Finance', 60000.00, '2021-11-08', 3),
    (9, 'Suresh Yadav', 3, 'Finance', 58000.00, '2022-05-16', 4),
    (10, 'Anjali Deshmukh', 4, 'IT', 72000.00, '2020-08-24', 5),

    (11, 'Rohan Kulkarni', 4, 'IT', 68000.00, '2021-10-11', 1),
    (12, 'Kavita Rao', 4, 'IT', 65000.00, '2022-01-17', 2),
    (13, 'Arjun Malhotra', 5, 'Sales', 57000.00, '2022-06-20', 3),
    (14, 'Meena Shah', 5, 'Sales', 59000.00, '2021-12-06', 4),
    (15, 'Deepak Thakur', 5, 'Sales', 54000.00, '2023-01-09', 5),

    (16, 'Nitin Pawar', 6, 'Human Resources', 42000.00, '2023-04-18', 1),
    (17, 'Swati Mishra', 7, 'Human Resources', 40000.00, '2023-07-03', 2),
    (18, 'Manish Jain', 8, 'Finance', 45000.00, '2023-02-27', 3),
    (19, 'Komal Sinha', 9, 'Finance', 43000.00, '2023-08-14', 4),
    (20, 'Akash Bansal', 10, 'IT', 50000.00, '2023-05-22', 5);
   
select * from employees;

select e.employeeid, e.employeename as employeename, m.employeename as managername
from employees e
left join employees m
on e.managerid = m.employeeid;

-- include branch name also

select e.employeeid, e.employeename as employeename, m.employeename as managername,
b.branchname
from employees e
left join employees m
on e.managerid = m.employeeid
join branches b
on e.branchid = b.branchid
order by e.employeeid;

-- find all the employees who reports to sneha verma

select e.employeeid, e.employeename as employeename, m.employeename as managername
from employees e
left join employees m
  on e.managerid = m.employeeid
where m.employeename = 'Sneha Verma';

-- find employees who does not have any manager

select e.employeeid, e.employeename as employeename, m.employeename as managername
from employees e
left join employees m
  on e.managerid = m.employeeid
  where m.employeename is null;
 
  -- SUBQUERIES
  -- Find all customers having balance more than the average balance
  select * from accounts;
  select avg(balance) from accounts;

select customerid, balance, accounttype from accounts
where balance > 40642;


SELECT
    customerid, balance, accounttype
FROM
    accounts
WHERE
    balance > (SELECT
            AVG(balance)
        FROM
            accounts);


-- Find all customers having balance more than the average balance
  -- in the saving account.
 
  select avg(balance) from accounts
  where accounttype= "savings";
 
select c.firstname, a.balance from customers c
join accounts a
on c.customerid = a. customerid
where a. accounttype = "savings";

-- SCALAR SUBQUERY
-- A scalar subquery returns exactly n row and one column

select * from accounts;
select customerid, accountid, accounttype, balance
from accounts
where balance > (select avg(balance) from accounts where accounttype = "savings")
&& accounttype = "savings";

select * from accounts;

select c.customerid,c.firstname, a.accountid, a.accounttype, a.balance
from accounts a
left join customers c
on a.CustomerID = c.customerid
where balance > (select avg(balance) from accounts where accounttype = "savings")
&& accounttype = "savings";

-- Find the accounts having the highest balance
select customerid, balance, accounttype
from accounts
where balance = (select max(balance) from accounts);

select * from accounts;

-- Find cutomers whose year of birth is earlier than the average year of birth of all customers
select customerid,concat(firstname, " ", lastname) as FullName, dateofbirth
from customers
where year(DateofBirth) < (select avg(year(DateofBirth)) from customers);

select * from customers;

select avg(dateofbirth) from customers;

-- Multiple row subquery
-- A multiple row subquery more then one row usually a single column

-- Find all the customers who have taken at least one loan
select customerid, firstname from customers
where customerID in
(select customerid from loans);

select c.CustomerID, c.firstname, l.loanid, l.loanamount
from customers c 
join loans l  
on c.customerid = l.CustomerID;

select customerid, firstname from customers
where customerid in
(select customerid from accounts
where accounttype = "savings");
select * from loans;

update accounts set customerid = 114 
where accountid = 1014;

update accounts set accounttype = "current"
where customerid = 109;

update accounts set balance = 1100
where customerid = 108;

update accounts set branchid = 5
where CustomerID = 112;

update customers set accountcreationdate = "2026-01-12"
where customerid = 109;

update loans set loanamount = 200000
where loanid = 507;

update loans set customerid = 104 
where loanid = 509;

update transactions set ammount = 6500
where TransactionID = 7;

update transactions set TransationType = "Withdrawal"
where accountid = 1007;

update transactions set AccountID = 1006
where TransactionID = 13;

select * from customers;

-- Find customerid those branchid in 1
-- IN
select customerid, firstname from customers
where customerid in
(select customerid from accounts
where branchid =1);

 -- Find all account whose balance is greater than any account in branchid = 1
 -- ANY
 select accountid, accounttype, balance, customerid
 from accounts
 where balance > any (select balance from accounts where branchid = 1);
 
-- Find the branch with highest avg account balance
select branchid, avg(balance) as AvgBalance from accounts
group by branchid
order by avgbalance desc
limit 1;

select branchid, avg(balance) as avgbalance from accounts
group by branchid 
having avgbalance > (
select max(avgbalance) from
(select avg(balance) as avgbalance from accounts
group by BranchID) as t);

update accounts set balance = 25000
where accountid = 1001;

select * from accounts;

-- Correaletd subquery
-- A correlated subquery references one or more coloums from the outer query
-- It cannot execute independently and runs from each row of the outer query

-- Find accounts whose balance is greater than the average balance of their respective branch
select a.accountid, a.branchid
from accounts a 
where a.balance > (
select avg(balance) from accounts
where BranchID = a.branchid);

-- Find the employees whose salary is greater than the average of theif respective department
select e.employeeid, e.employeename, e.salary, e.department
from employees e 
where e.salary > (
select avg(salary) from employees
where department = e.department);

select avg(salary) from employees;
select * from employees;

-- Find the customers who have mone than one account
select c.customerid, c.firstname,count(*)
from customers c
join accounts a 
on c.customerID = a.CustomerID
group by CustomerID
having count(*) >1; 

select c.customerid, c.firstname 
from customers c 
where (
select count(*) from accounts a 
where c.customerid = a.customerid
) >1 ;

-- Table subquery (Diverted table / Inline View) 
-- It's returns multiple rows and columns. It is used inside the from cluase and behave like a temporary table
-- RULE - The subquery must have an alias

-- Find the average account balance fro each account type using a derived table
select * from accounts;

select accounttype_data.accounttype, accounttype_data.avgbalance
from  ( select accounttype, avg(balance) as avgbalance
from accounts
group by accounttype
) as accounttype_data;

-- Display on the those accounttype whose avg balance is greater than 30k
select accounttype_data.accounttype, accounttype_data.avgbalance
from  ( select accounttype, avg(balance) as avgbalance
from accounts
group by accounttype
) as accounttype_data
where accounttype_data.avgbalance > 30000;

-- Find the top 3 customers based on their total account balance
select topbalance.customerid, topbalance.totalbalance
from (
select customerid,sum(balance) as totalbalance 
from accounts
group by customerid 
order by totalbalance desc
limit 3) as topbalance;

select topbalance.customerid,topbalance.firstname, topbalance.totalbalance
from (
select c.customerid,c.firstname,sum(a.balance) as totalbalance 
from customers c
join accounts a
on c.customerid = a.customerid
group by customerid 
order by totalbalance desc
limit 3) as topbalance;

-- Subquery inside Select clause
-- It's typically scaler subquery used to create derived column

-- Display each customer along with the number of accounts they have
select c.customerid, c.firstname,
( select count(*) from accounts a 
where c.customerid = a.customerid)
as totalaccounts
from customers c ;

-- Subquery inside Update clause

-- increase the balance of accounts belonging to customers who have taken a loan by 5%
update accounts set balance = balance + (0.05* balance)
where customerid in
( select customerid from loans);

select * from accounts;

-- Subquery inside Delete clause

-- Delete all transactions below ammunt of 1000 where transaction type is withdrawal

delete from transactions 
where TransactionID in (
select transactionid from (select transactionid from transactions
where transationtype = "withdrawal" and ammount < 1000) as t );

select * from transactions;

-- Subquery inside Insert clause

-- Create  a HighValueAcounts table and insert all accounts whose balance is greater than the average accounts balance

create table HighValueAccounts (
accountid int,
customerid int,
branchid int,
accounttype varchar(20),
balance decimal(10,2),
foreign key (customerid) references customers(customerid),
foreign key (branchid) references branches(branchid)
);

select * from highvalueaccounts;

insert into highvalueaccounts ( accountid, customerid, branchid, accounttype, balance)
select accountid, customerid, branchid, accounttype, balance from accounts
where balance > ( select avg(balance) from accounts);

-- Create highBalanceCustomers table and insert customers whose total account balance in greater than 50000
create table HighBalanceCustomers (
accountid int,
customerid int,
branchid int,
accounttype varchar(20),
balance decimal(10,2),
foreign key (customerid) references customers(customerid),
foreign key (branchid) references branches(branchid)
);

insert into highbalancecustomers (accountid, customerid, branchid, accounttype, balance)
select accountid, customerid, branchid, accounttype, balance from accounts
where balance > 50000;

select * from highbalancecustomers;

drop table highbalancecustomers;


create table highbalancecsutomers(
customerid int,
balance decimal(10,2)
);
drop table highbalancecsutomers;

create table highbalancecustomers(
customerid int,
totalbalance decimal(10,2)
);

insert into highbalancecustomers (customerid, totalbalance)
select customerid, totalbalance
from (
select customerid, sum(balance) as totalbalance
from accounts
group by customerid) as highcustomers
where totalbalance > 50000;

select c.customerid,c.firstname, h.totalbalance
from customers c 
join highbalancecustomers h 
on c.customerid = h.customerid;

delete from customers
where customerid = 105;

-- SQL Views
-- View is a virtua tble created by one more SQL query
create view Premium_Accounts as 
select
accountid,
customerid,
accounttype,
balance
from accounts
where balance > 90000;

select * from premium_accounts;

create or replace view premium_accounts as
select 
a.accountid, a.accounttype, a.balance, a.customerid,
t.transactionid,
t.transactiondate,
t.transationtype,
t.ammount
from accounts a 
join transactions t 
on a.accountid = t.accountid
where a.balance > 90000;

alter table transactions
rename column transationtype to transactiontype;

alter table transactions
rename column ammount to amount;

-- Windows function

select AccountType, sum(balance)
from accounts
group by accounttype;

-- Sum() with Over()
select accountid, accounttype, balance, 
sum(balance) over() as TotalBalance
from accounts;

-- Partition by
select accountid, customerid, accounttype, balance, 
sum(balance) over(partition by accounttype) as TotalBalance
from accounts;

-- Row_Number()
select accountid, customerid, accounttype, balance,
row_number() over(order by balance desc) as Ranking
from accounts;

-- Rank()
select accountid, customerid, accounttype, balance,
rank() over(order by balance desc) as Ranking
from accounts;

-- Dense_rank
select accountid, customerid, accounttype, balance,
dense_rank() over(partition by accounttype order by balance desc) as Ranking
from accounts;

insert into accounts(accountid,accounttype, balance, customerid, branchid)
value(1016, "Current", 98000, 103,1);
select * from accounts;

-- Practice Ques

-- 1.Display AccountID, Balance and the balance after adding 5% interest as NewBalance.
select accountid, balance, balance + balance*0.05 as NewBalance
from accounts;

-- 2.For each loan display LoanID, LoanAmount, InterestRate and
-- yearly interest (LoanAmount * InterestRate / 100). What happens for loans with NULL values?
select loanid, loanamount, interestrate, round(loanamount * InterestRate / 100,2) as yearlyInterest
from loans;

-- 3. List accounts with Balance > 50000.
select * 
from accounts
where balance > 50000;

-- 4.Accounts belonging to branch 1 or branch 3
select accountid, customerid, balance, accounttype, branchid
from accounts
where branchid = 1 or branchid = 3;

-- 5.Accounts that are either 'Savings' or have Balance > 30000, but not both 
select accountid, accounttype, balance
from accounts
where accounttype = "saving" xor balance >30000;

-- 6.Customers who have a phone number.
select * 
from customers
where phone is not null;

-- 7.Show FirstName and lastname, replacing NULL lastnames with 'Unknown' (IFNULL).
--  Note which customer has 'NA' instead of NULL and why
select firstname,ifnull(lastname, "unknown") as lastname 
from customers;

-- 8.Show each customer's best contact using COALESCE(email, Phone, 'No contact').
select customerid, email, phone, coalesce(email,phone,"no contact")
from customers;

-- 9.For every account display Balance > 30000 as a result and 
-- a column using IS UNKNOWN to flag rows where the result is NULL
select accountid, balance, balance > 30000 as Result, balance > 30000 is unknown as NullResult
from accounts;

-- Display all the accounts along with the average account balance
select accountid, accounttype, balance,
round(avg(balance) over(),2) as AverageBalance
from accounts;

-- Display the highest balance account in each branch
select *
 from (
 select accountid, accounttype, balance, branchid,
 row_number() over(partition by branchid order by balance desc) as HighBalanceRank
 from accounts) as t
 where highbalancerank =1;
 
-- Display each employee along with the average salary of their department
select employeeID,employeename,department,salary,
round(avg(salary) over(partition by department),2) DepartmentAvgSalary
from employees;

-- Display employees whose salary is greater than thier department avgsalary
select employeeID,employeename,department,salary,DepartmentAvgSalary
from(
select employeeID,employeename,department,salary,
round(avg(salary) over(partition by department),2) DepartmentAvgSalary
from employees) as t
where salary > DepartmentAvgSalary;













