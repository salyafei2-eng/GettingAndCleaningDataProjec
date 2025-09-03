> # Read activity labels and features info
  > activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("activityId", "activity"))
  > features <- read.table("UCI HAR Dataset/features.txt", col.names = c("featureId", "featureName"))
  > 
    > # Read training data (subjects, activities, measurements)
    > subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
    > x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
    > y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "activityId")
    > 
      > # Read test data
      > subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
      > x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
      > y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "activityId")
      > 
        > x_data <- rbind(x_train, x_test)
        > y_data <- rbind(y_train, y_test)
        > subject_data <- rbind(subject_train, subject_test)
        > 
          > mean_std_cols <- grep("-(mean|std)\\(\\)", features$featureName)
          > 
            > x_data <- x_data[, mean_std_cols]
            > 
              > names(x_data) <- features$featureName[mean_std_cols]
              > 
                > y_data <- merge(y_data, activity_labels, by = "activityId", all.x = TRUE)
                > 
                  > names(x_data) <- gsub("\\()", "", names(x_data))
                  > names(x_data) <- gsub("-", "_", names(x_data))
                  > names(x_data) <- gsub("^t", "time_", names(x_data))
                  > names(x_data) <- gsub("^f", "frequency_", names(x_data))
                  > names(x_data) <- gsub("Acc", "Accelerometer", names(x_data))
                  > names(x_data) <- gsub("Gyro", "Gyroscope", names(x_data))
                  > names(x_data) <- gsub("Mag", "Magnitude", names(x_data))
                  > names(x_data) <- gsub("BodyBody", "Body", names(x_data))
                  > 
                    > complete_data <- cbind(subject_data, y_data$activity, x_data)
                    > colnames(complete_data)[2] <- "activity"
                    > 
                      > library(dplyr)
                    Error in library(dplyr) : there is no package called ‘dplyr’
                    
                    > install.packages("dplyr")
                    WARNING: Rtools is required to build R packages but is not currently installed. Please download and install the appropriate version of Rtools before proceeding:
                      
                      https://cran.rstudio.com/bin/windows/Rtools/
                      Installing package into ‘C:/Users/salya/AppData/Local/R/win-library/4.5’
                    (as ‘lib’ is unspecified)
                    also installing the dependencies ‘generics’, ‘tidyselect’
                    trying URL 'https://cran.rstudio.com/bin/windows/contrib/4.5/generics_0.1.4.zip'
                    trying URL 'https://cran.rstudio.com/bin/windows/contrib/4.5/tidyselect_1.2.1.zip'
                    trying URL 'https://cran.rstudio.com/bin/windows/contrib/4.5/dplyr_1.1.4.zip'
                    package ‘generics’ successfully unpacked and MD5 sums checked
                    package ‘tidyselect’ successfully unpacked and MD5 sums checked
                    package ‘dplyr’ successfully unpacked and MD5 sums checked
                    
                    The downloaded binary packages are in
                    C:\Users\salya\AppData\Local\Temp\Rtmp0OUODo\downloaded_packages
                    > library(dplyr)
                    
                    Attaching package: ‘dplyr’
                    
                    The following objects are masked from ‘package:stats’:
                      
                      filter, lag
                    
                    The following objects are masked from ‘package:base’:
                      
                      intersect, setdiff, setequal, union
                    > library(dplyr)
                    > 
                      > tidy_data <- complete_data %>%
                      +     group_by(subject, activity) %>%
                      +     summarise_all(mean)
                    > 
                      > write.table(tidy_data, "tidy_data.txt", row.names = FALSE)
                    > 