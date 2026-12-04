#!/bin/bash

USERID=$(id -u)
LOGS_DIR=/var/log/shell-script
LOGS_FILE="$LOGS_DIR/$0.log" # /home/ec2-user/shell-logs/10-logs.sh.log
TIME_STAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Check root access or not
if [ $USERID -ne 0 ]; then
    echo "Please run this script with root access"
    exit 1
fi

# first arg -> what are you trying to install
# second arg -> exit code
VALIDATE(){
    if [ $2 -ne 0 ]; then
        echo "$TIME_STAMP [ERROR] Installing $1 is ... FAILED" | tee -a $LOGS_FILE
        exit 1
    else
        echo "$TIME_STAMP [INFO] Installing $1 is ... SUCCESS" | tee -a $LOGS_FILE
    fi
}

# echo "I am continuing..."
for package in $@
do  
    echo "$TIME_STAMP [INFO] Installing $package"
    dnf list installed $package &>> $LOGS_FILE

    if [ $? -eq 0 ]; then
        dnf install $package -y &>> $LOGS_FILE
        VALIDATE  "Installing $package" $?
    else
        echo "$TIMESTAMP [INFO] $package already installed ... SKIPPING"
    fi
done