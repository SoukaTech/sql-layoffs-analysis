-- EXPLORATORY DATA ANALYSIS

SELECT *
FROM layoffs_staging2;

SELECT MAX(total_laid_off),max(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
where percentage_laid_off=1
order by 6 desc;
 
 SELECT *
FROM layoffs_staging2
where percentage_laid_off=1
order by total_laid_off desc;

SELECT *
FROM layoffs_staging2
where percentage_laid_off=1
order by funds_raised_millions desc;


SELECT company, sum(total_laid_off)
FROM layoffs_staging2
group by company
order by sum(total_laid_off) desc;

select min(`date`),max(`date`)
from layoffs_staging2;

SELECT industry , sum(total_laid_off)
FROM layoffs_staging2
group by industry
order by sum(total_laid_off) desc;


SELECT country, sum(total_laid_off)
FROM layoffs_staging2
group by country
order by sum(total_laid_off) desc;

SELECT YEAR(`date`), sum(total_laid_off)
FROM layoffs_staging2
group by YEAR(`date`)
order by sum(total_laid_off) desc;


SELECT stage, sum(total_laid_off)
FROM layoffs_staging2
group by stage
order by sum(total_laid_off) desc;



SELECT substring(`date`,1,7) as `Montly_laid_off`  , SUM(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7)is not null
group by `Montly_laid_off` 
order by `Montly_laid_off` ASC;

-- rolling total (show the progression )

with Rolling_total as 
(
SELECT substring(`date`,1,7) as `Montly_laid_off`  , SUM(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`,1,7)is not null
group by `Montly_laid_off` 
order by `Montly_laid_off` ASC
)
SELECT `Montly_laid_off` ,total_off, sum(total_off) OVER(order by `Montly_laid_off`) as rolling_total
from Rolling_total;


SELECT YEAR(`date`),company, sum(total_laid_off)
FROM layoffs_staging2
where YEAR(`date`) is not null
group by company,YEAR(`date`)
order by sum(total_laid_off) desc;

with company_year (years, company,total_laid_off) as
(
SELECT YEAR(`date`),company, sum(total_laid_off)
FROM layoffs_staging2
where YEAR(`date`) is not null
group by company,YEAR(`date`)
), company_year_rank as
(
select * , 
dense_rank() over(partition by years order by total_laid_off desc) as ranking 
from company_year
) 
select*
from company_year_rank
where ranking <=5;
