use HR_Schema
DECLARE @TodayDate DATE = GETDATE();
DECLARE @PriorWeekStart DATE;
DECLARE @PriorWeekEnd DATE;

SET @PriorWeekStart = DATEADD(WEEK, -1, @TodayDate);
SET @PriorWeekEnd = DATEADD(DAY, -1, @TodayDate);

SELECT @PriorWeekStart AS Prior_Week_Start,
       @PriorWeekEnd AS Prior_Week_End;

---Date Function
-----Get Today's Date
SELECT GETDATE() AS CurrentDate;
SELECT CAST(GETDATE() AS DATE) AS Today;
SELECT CONVERT(DATE, GETDATE()) AS CurrentDate;

-- 1. How to find prior month from today's date?
DECLARE @Current_Date DATE;
DECLARE @Prior_Month DATE;

SET @Current_Date = GETDATE();
SET @Prior_Month = DATEADD(MONTH, -1, @Current_Date);

SELECT DATEFROMPARTS(YEAR(@Prior_Month), MONTH(@Prior_Month), DAY(@Prior_Month)) 
AS Prior_Month_Date;


-- 2. How to find prior week from today's date?
DECLARE @TodayDate DATE = GETDATE();
DECLARE @PriorWeekStart DATE;
DECLARE @PriorWeekEnd DATE;

SET @PriorWeekStart = DATEADD(WEEK, -1, @TodayDate);
SET @PriorWeekEnd = DATEADD(DAY, -1, @TodayDate);

SELECT @PriorWeekStart AS Prior_Week_Start,
       @PriorWeekEnd AS Prior_Week_End;

-- 3. How to find prior year from today's date?
DECLARE @Current_Date DATE
SET @Current_Date = GETDATE();
DECLARE @PriorYear DATE;

SET @PriorYear = DATEADD(YEAR, -1, @Current_Date);

SELECT @PriorYear AS Prior_Year;

-- 4. How to find month-to-date date range from today's date?
DECLARE @Current_Date DATE
SET @Current_Date = GETDATE();

DECLARE @MonthStartDate DATE;
DECLARE @MonthEndDate DATE;

SET @MonthStartDate = DATEADD(DAY, 1, EOMONTH(@Current_Date, -1));
SET @MonthEndDate = @Current_Date;

SELECT @MonthStartDate AS Month_Start_Date, @MonthEndDate AS Month_End_Date;

-- 5. How to find quarter-to-date date range from today's date?
DECLARE @Current_Date DATE
SET @Current_Date = GETDATE();

DECLARE @QuarterStartDate DATE;
DECLARE @QuarterEndDate DATE;

SET @QuarterStartDate = DATEFROMPARTS(YEAR(@Current_Date), ((DATEPART(QUARTER, @Current_Date) - 1) * 3) + 1, 1);
SET @QuarterEndDate = @Current_Date;

SELECT @QuarterStartDate AS Quarter_Start_Date, @QuarterEndDate AS Quarter_End_Date;

-- 6. How to find year-to-date date range from today's date?
DECLARE @YearStartDate DATE;
DECLARE @YearEndDate DATE;
DECLARE @Current_Date DATE;

SET @Current_Date = GETDATE();
SET @YearStartDate = DATEFROMPARTS(YEAR(@Current_Date), 1, 1);
SET @YearEndDate = @Current_Date;

SELECT @YearStartDate AS Year_Start_Date, @YearEndDate AS Year_End_Date;

-- 7. How to find the date for yesterday?
DECLARE @Yesterday DATE;
DECLARE @Current_Date DATE;

SET @Current_Date = GETDATE();
SET @Yesterday = DATEADD(DAY, -1, @Current_Date);

SELECT @Yesterday AS Yesterday_Date;