#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/var/log/shell-script # shell-script create folder in the /var/log path
LOGS_FILE="$LOGS_DIR/$0.log" # /var/log/shell-script/10-logs.sh.log

# Check root access or not
if [ $USERID -ne 0 ]; then
    echo "Please run this script with root access"
    exit 1
fi

# first arg -> what are you trying to install
# second arg -> exit code
VALIDATE(){
    if [ $2 -ne 0 ]; then
        echo "Installing $1 is ... FAILED" | tee -a $LOGS_FILE
        exit 1
    else
        echo "Installing $1 is ... SUCCESS" | tee -a $LOGS_FILE
    fi
}

# echo "I am continuing..."
dnf list installed mysql &>> $LOGS_FILE

if [ $? -eq 0 ]; then
    echo "MySQL is already installed ... SKIPPING" | tee -a $LOGS_FILE
else
    echo "Installing MySQL"
    dnf install mysql -y &>> $LOGS_FILE
    VALIDATE MySQL $?
fi

dnf list installed nginx &>> $LOGS_FILE
if [ $? -eq 0 ]; then
    echo "nginx is already installed ... SKIPPING" | tee -a $LOGS_FILE
else
    echo "Installing nginx"
    dnf install nginx -y &>> $LOGS_FILE
    VALIDATE nginx $?
fi
# what tee -a 
# It performs two actions:
# 1. Displays Installing package-name is ... FAILED on the terminal.
# 2. Appends the same message to the file specified by $LOGS_FILE.
# 1. What does tee -a mean?
# - tee – Sends output to both the screen and a file.
# - -a – Append mode (adds new content without deleting existing content).
# - filename – Destination file where output is stored.