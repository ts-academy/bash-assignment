#!/bin/bash

mkdir -p ../logs
log_file-"../logs/user_info.log"
#prompt user for user input

read -p "Enter your name:" name
read -p "Enter your age:" age
read -p "Enter your country:" country

#validate

if  [[ "$age" != ^[0-9]+$ ]]; then 
    echo "$age is not numeric"
fi

# greeting message
echo "Hello, my name is $name I am from $country"

# age category
#minor
if [[ "$age" -lt 18 ]]; then
    echo "You are a minor"
fi

# Adult
if [[ "$age" -ge 18 ]] && [[ "$age" -le 65 ]]; then
    echo "You are an adult"
fi

# Senior 
if [[ "$age" -gt 65 ]]; then
    echo "You are a senior"
fi

echo "$output" | tee -a "log_file"
