-- Data Cleaning

Select* 
from layoffs;

Create Table layoffs_staging
Like layoffs;

Select *
From layoffs_staging;

Insert layoffs_staging
Select *
From layoffs;

With duplicate_cte AS
(
Select *,
Row_Number() Over(
Partition By company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
From layoffs_staging
)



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

Insert Into layoffs_staging2
Select *,
Row_Number() Over(
Partition By company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
From layoffs_staging;

Select *
From layoffs_staging2;



-- Standardizing data

Select company, trim(company)
From layoffs_staging2;

Update layoffs_staging2
Set company = trim(company);


Select distinct country
From layoffs_staging2
Where country Like 'United States%';

Update layoffs_staging2
Set country = 'United States'
Where country Like 'United States%';


Select `date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
From layoffs_staging2;

Update layoffs_staging2
Set `date`= STR_TO_DATE(`date`, '%m/%d/%Y');


Alter table layoffs_staging2
modify column `date` Date;

Select *
From layoffs_staging2
Where total_laid_off is Null
And percentage_laid_off Is Null
;


Select*
From layoffs_staging2
Where industry Is Null
or industry = '';

Update layoffs_staging2
Set industry = NUll
Where industry = '';

Select*
From layoffs_staging2
Where company = 'Bally''s Interactive'
;

Select*
From layoffs_staging2 t1
Join layoffs_staging2 t2
	On t1.company = t2.company
    And t1.location = t2.location
Where (t1.industry is Null or t1.industry = '')
And t2.industry is Not Null
; 

Update layoffs_staging2 t1
Join layoffs_staging2 t2
	On t1.company = t2.company
Set t1.industry = t2.industry
Where t1.industry is Null 
And t2.industry is Not Null;


Delete 
From layoffs_staging2
Where total_laid_off is Null
And percentage_laid_off is Null;


Select* 
From layoffs_staging2;

Alter table layoffs_staging2
Drop column row_num;



