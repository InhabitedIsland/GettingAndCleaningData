## This is the final programming assignment for the Getting and Cleaning Data Course
## Prepared by Nikita Pavlov, 06/12/2025



# Step 0: Load dplyr package
library(dplyr)

# Step 1: Read data from the downloaded folder

# set the path
path <- "UCI HAR Dataset"

# read training data from source files
x_train <- read.table(file.path(path, "train", "X_train.txt"))
y_train <- read.table(file.path(path, "train", "y_train.txt"))
subject_train <- read.table(file.path(path, "train", "subject_train.txt"))

# read test data from source files
x_test <- read.table(file.path(path, "test", "X_test.txt"))
y_test <- read.table(file.path(path, "test", "y_test.txt"))
subject_test <- read.table(file.path(path, "test", "subject_test.txt"))

# read data on features and activity labels
features <- read.table(file.path(path, "features.txt"))
activity_labels <- read.table(file.path(path, "activity_labels.txt"))

# Step 2: Merge training and test sets to create one 

X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

colnames(X) <- features$V2
colnames(Y) <- "activity"
colnames(subject) <- "subject"

merged <- cbind(subject, Y, X)

# Step 3: Extract only mean() and std() columns

wanted_features <- grep("mean\\(\\)|std\\(\\)", features$V2)
tidy <- merged[, c(1, 2, wanted_features + 2)]

# Step 4: Use descriptive activity names

tidy$activity <- factor(tidy$activity,
                        levels = activity_labels$V1,
                        labels = activity_labels$V2)

# Step 5: Label data set with descriptive variable names

names(tidy) <- gsub("^t", "Time", names(tidy))
names(tidy) <- gsub("^f", "Frequency", names(tidy))
names(tidy) <- gsub("Acc", "Accelerometer", names(tidy))
names(tidy) <- gsub("Gyro", "Gyroscope", names(tidy))
names(tidy) <- gsub("Mag", "Magnitude", names(tidy))
names(tidy) <- gsub("BodyBody", "Body", names(tidy))

# Step 6: Create summary data set with the average of each variable

final <- tidy %>%
        group_by(subject, activity) %>%
        summarise_all(mean)

# Save output in the txt file
write.table(final, "tidy_dataset.txt", row.names = FALSE)