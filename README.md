## This is the final programming assignment for the Getting and Cleaning Data Course

## Prepared by Nikita Pavlov, 06/12/2025

# Getting and Cleaning Data — Course Project

This repository contains my submission for the Week 4 assignment.

## Files

-   **run\_analysis.R** – Script that performs the data cleaning.
-   **tidy\_dataset.txt** – Final tidy data set output.
-   **CodeBook.md** – Describes the variables and transformations.
-   **README.md** – Overview of the repository.

## How run\_analysis.R works

1.  Loads and merges training and test sets.
2.  Extracts only mean and standard deviation measurements.
3.  Uses descriptive activity names.
4.  Cleans and standardizes variable names.
5.  Produces an independent tidy data set with averages per subject +
    activity.

To reproduce:

\`\`\`r source(“run\_analysis.R”)
