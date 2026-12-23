# Code Book

## Data Source
Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset).

## Variables
- subject: ID of the subject who performed the activity (1-30)
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
- Other variables: Mean and standard deviation measurements from accelerometer and gyroscope, renamed descriptively.

## Transformations
1. Merged training and test sets.
2. Extracted only mean() and std() measurements.
3. Replaced activity codes with descriptive names.
4. Renamed variables descriptively.
5. Created tidy_data.txt with average of each variable for each subject and activity.
