#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "Please try with root user"
    exit 12
fi

dnf list installed mysql

if [ $? -eq 0 ]; then
    echo "mysql is already installed"
else
    echo "installing mysql...!"
    dnf install mysqll -y
fi

# dnf list installed nginx

# if [ $? -eq 0 ];
#     echo "nginx is already installed"
# else
#     echo"installing nginx...!"
#     dnf install nginx -y
# fi  