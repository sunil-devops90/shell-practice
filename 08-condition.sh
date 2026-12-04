#!/bin/bash

NUMBER=$1

# gt - greater than
# lt - less than
# eq - equal
# ne - not equal
# ge - greater than or equal
# le - less than or equal

if [ $NUMBER -gt 20 ]; then
    echo "given $NUMBER is greater than 20"
elif [$NUMBER -eq 20 ]; then 
    echo "given $NUMBER is equal to 20"
else 
    echo "given $NUMBER is less than 20"
fi