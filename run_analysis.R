library(dplyr)

if (!file.exists("UCI HAR Dataset")) {
  download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "dataset.zip")
  unzip("dataset.zip")
}

features <- read.table("UCI HAR Dataset/features.txt")[,2]
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")[,2]

x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

x <- rbind(x_train, x_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)
colnames(x) <- features

mean_std <- grep("mean\\(\\)|std\\(\\)", features)
x <- x[, mean_std]

y[,1] <- activity_labels[y[,1]]

names(x) <- gsub("^t", "time", names(x))
names(x) <- gsub("^f", "frequency", names(x))
names(x) <- gsub("Acc", "Accelerometer", names(x))
names(x) <- gsub("Gyro", "Gyroscope", names(x))
names(x) <- gsub("Mag", "Magnitude", names(x))
names(x) <- gsub("BodyBody", "Body", names(x))

data <- cbind(subject = subject[,1], activity = y[,1], x)

tidy_data <- data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

write.table(tidy_data, "tidy_data.txt", row.names = FALSE)
