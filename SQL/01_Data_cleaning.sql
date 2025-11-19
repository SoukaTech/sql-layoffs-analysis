-- DATA CLEANING 

SELECT * 
FROM layoffs ;

-- (CREATE A STAGING DATA ITS COPY OF THE RAW DATA )
-- 1 REMOVE DUPLICATES 
-- 2 STANDARDIZE THE DATA 
-- 3 NULL VALUES OR BLANK VALUES 
-- 4 REMOVE ANY Dcolumns or rows 

CREATE TABLE layoffs_staging
LIKE layoffs;


INSERT layoffs_staging
SELECT *
FROM layoffs;


-- 1 REMOVE DUPLICATES 

SELECT * ,
ROW_NUMBER() over(partition by company , industry, total_laid_off, percentage_laid_off , `date`  ) as row_num
FROM layoffs_staging;

WITH duplicate_cte AS
(
SELECT * ,
ROW_NUMBER() over(
partition by company,location, industry, total_laid_off, percentage_laid_off , `date` , stage,country, funds_raised_millions  ) as row_num
FROM layoffs_staging
)
 SELECT *
 FROM duplicate_cte
 WHERE row_num>1 ;
 
 SELECT * 
 FROM layoffs_staging 
 WHERE company = "Casper";
 

 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * 
FROM layoffs_staging2;

INSERT INTO layoffs_staging2
SELECT * ,
ROW_NUMBER() over(
partition by company,location, industry, total_laid_off, percentage_laid_off , `date` , stage,country, funds_raised_millions  ) as row_num
FROM layoffs_staging;


DELETE 
FROM layoffs_staging2
WHERE row_num>1;

SELECT * 
FROM layoffs_staging2;


-- 2 STANDARDIZE THE DATA 

SELECT company , trim(company)
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = trim(company);

SELECT distinct industry
FROM layoffs_staging2
order by 1;

SELECT *
FROM layoffs_staging2
WHERE industry like "Crypto%";

UPDATE layoffs_staging2
SET industry ="Crypto"
where industry like "Crypto%";

SELECT DISTINCT location 
FROM  layoffs_staging2
order by 1 ;

SELECT DISTINCT country
FROM  layoffs_staging2
order by 1 ;

SELECT *
FROM layoffs_staging2
WHERE country like "United States%";

SELECT DISTINCT country , trim(trailing '.' from country) 
from layoffs_staging2
order by 1;

UPDATE layoffs_staging2
set country = trim(trailing '.' from country) 
where country like "United States%";

SELECT  `date` , str_to_date(`date` ,"%m/%d/%Y")
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date` ,"%m/%d/%Y");

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE ;

-- POPULATE NULL VALUES 
SELECT * 
FROM layoffs_staging2
WHERE industry is NULL OR industry = "";

SELECT * 
from layoffs_staging2
WHERE company="Airbnb";

SELECT * 
from layoffs_staging2
WHERE company  like  "Bally%";


update layoffs_staging2
set industry = null
where industry ="";

SELECT t1.company, t1.industry,t2.company,t2.industry 
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2 
     ON t1.company=t2.company 
     where t1.industry IS NULL 
	 and t2.industry is not null  ;
     
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2 
     ON t1.company=t2.company 
SET t1.industry = t2.industry
where t1.industry IS NULL 
and t2.industry is not null  ;

-- remove columns or rows 

SELECT *
FROM layoffs_staging2 
WHERE total_laid_off is NULL and percentage_laid_off is NULL;

DELETE
FROM layoffs_staging2 
WHERE total_laid_off is NULL and percentage_laid_off is NULL;

SELECT *
FROM layoffs_staging2 ;

ALTER table  layoffs_staging2
drop column row_num;








 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

