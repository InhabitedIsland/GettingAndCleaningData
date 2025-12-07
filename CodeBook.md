## This is the final programming assignment for the Getting and Cleaning Data Course

## Prepared by Nikita Pavlov, 06/12/2025

# CodeBook for Getting and Cleaning Data Final Project

This CodeBook describes variables, data, and transformations performed
to clean the UCI HAR Dataset.

## Source Data

Data from:
<https://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>

## Steps Performed

1.  Merged the training and test data sets.
2.  Extracted measurements on the mean and standard deviation.
3.  Replaced activity codes with descriptive activity names.
4.  Labeled all variables with descriptive names.
5.  Created a second tidy dataset with averages for each variable
    grouped by subject and activity.

## Variables in tidy\_dataset.txt

-   **subject**: ID of the volunteer (1 to 30)
-   **activity**: Activity name (Walking, Sitting, Laying, etc.)
-   All other variables are averages of:
    -   Time domain signals
    -   Frequency domain signals
    -   For accelerometer + gyroscope sensors
    -   On X, Y, Z axes
    -   Including magnitude measurements

Variable naming rules: - `Time` prefix = time domain measurements  
- `Frequency` prefix = frequency domain  
- `Accelerometer` = accelerometer signal  
- `Gyroscope` = gyroscope signal  
- `Mean` = mean value  
- `Std` = standard deviation
