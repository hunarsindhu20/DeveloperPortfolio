#!/bin/bash
# greet.sh - Greets the user and shows the date
read -p "Enter your name: " name
echo "Hello, $name! Today is $(date +%A, %d %B %Y)."
