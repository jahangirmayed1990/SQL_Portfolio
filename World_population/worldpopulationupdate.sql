use [worldpopulation_update]
select* FROM [dbo].['countries-table$']


  --Q1: List out the country name, and the population for 2024 and 2023 from the world Population
  --table, rename (your choice) the columns for 2024 and 2023 population columns
  SELECT COUNTRY,pop2024 AS POPULATION2024,pop2023 AS POPULATION2023
	FROM [dbo].['countries-table$'];---234 ROWS
  

  --Q2: List out all the country whose name starts with “B”
  SELECT COUNTRY FROM[dbo].['countries-table$']
	WHERE country LIKE 'b%'---19 ROWS

  --Q3: List out the top ten countries in order by max population 2024 
  SELECT TOP(10)country,pop2024
	FROM[dbo].['countries-table$']
		ORDER BY pop2024 DESC;---10 ROWS

  --Q4: List all the countries their rank between 1 and 15
  SELECT COUNTRY,rank as RANK
	FROM ['countries-table$']
		WHERE rank BETWEEN 1 AND 15;

  --Q5: Fetch all countries with less than one growth rate. 
  select country,growthRate from ['countries-table$']
  where growthRate<1;---234 ROWS

  --Q6: List out all the countries whose name end with “a” and the Population
  ------is more than Billions

  select  country,pop2024 from ['countries-table$']
  where country like '%a' and pop2024>1000000000;---2 ROWS

  --Q7: How many people live per square kilometer in China, India, Bangladesh, USA, and Canada
  select country,density from ['countries-table$']
  where country in ('China', 'India', 'Bangladesh', 'United states','Canada');----5 ROWS
