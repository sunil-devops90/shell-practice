#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "Please try with root user"
    exit 12
fi

validate(){
    if [ $2 -ne 0 ]; then
        echo "installing  $1 is failed..."
        exit 2
    else
        echo "installing $1 is success..."
    fi
}

dnf list installed mysql

if [ $? -eq 0 ]; then
    echo "mysql is already installed ... SKIPPING"
else
    echo "installing mysql...!"
    dnf install mysqll -y
    validate mysql $?
fi

dnf list installed nginx

if [ $? -eq 0 ]; then
    echo "nginx is already installed ... SKIPPING"
else
    echo"installing nginx...!"
    dnf install nginx -y
    validate nginx $?
fi  