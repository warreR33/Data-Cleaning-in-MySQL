# Data-Cleaning-in-MySQL
This MySQL project demonstrates data cleaning techniques. A real-world layoffs dataset is imported and meticulously cleaned, addressing duplicates, standardizing entries, and handling null values. Learn practical steps for data preparation.
SQL Data Cleaning Project — Layoffs Dataset
Overview

This project contains a SQL script designed to clean and standardize a layoffs dataset. The script creates staging tables, removes duplicates, normalizes values, converts data types, and eliminates incomplete records to prepare the data for analysis.

Dataset

The dataset (layoffs) includes the following fields:

company — Company name

location — Company location

industry — Industry sector

total_laid_off — Number of employees laid off

percentage_laid_off — Layoff percentage

date — Date of layoffs

stage — Company stage (startup, public, etc.)

country — Country name

funds_raised_millions — Funding raised

Cleaning Steps Performed
1. Create Staging Tables

Duplicate original table into layoffs_staging.

Create layoffs_staging2 to store processed rows with row numbers for duplicate detection.

2. Remove Duplicates

Uses ROW_NUMBER() window function.

Partitions rows by all relevant columns.

Keeps only the first occurrence.

3. Standardize Text Fields

Trims whitespace from company names.

Normalizes country values (e.g., converts variations of "United States" into one standard label).

4. Format Dates

Converts date strings into proper SQL DATE type using STR_TO_DATE.

Alters column type from text → date.

5. Handle Missing Values

Converts blank industries to NULL.

Fills missing industry values by matching records from the same company that contain valid data.

6. Remove Invalid Rows

Deletes rows where both:

total_laid_off is NULL

percentage_laid_off is NULL

7. Final Cleanup

Drops helper column (row_num) used for duplicate filtering.

How to Run

Import the original dataset into a SQL database as table layoffs.

Execute the SQL script in order.

The final cleaned dataset will remain in:

layoffs_staging2
Requirements

MySQL 8.0+ (required for window functions like ROW_NUMBER())

Purpose

This script demonstrates practical SQL data-cleaning techniques commonly used in real data preparation workflows, including:

Deduplication

Standardization

Null handling

Data type conversion

Data validation

It is intended for learning, portfolio demonstration, or preprocessing data before analysis or visualization.
