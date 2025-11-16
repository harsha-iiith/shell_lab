#!/bin/bash

# Count successes (logged in) and failures for each user
aaditya_success=$(grep -h "User Aaditya logged in" logs/*.log | wc -l)
aaditya_fail=$(grep -h "User Aaditya failed" logs/*.log | wc -l)

rohan_success=$(grep -h "User Rohan logged in" logs/*.log | wc -l)
rohan_fail=$(grep -h "User Rohan failed" logs/*.log | wc -l)

sneha_success=$(grep -h "User Sneha logged in" logs/*.log | wc -l)
sneha_fail=$(grep -h "User Sneha failed" logs/*.log | wc -l)

# Output in the required format
printf "Aaditya   : %d success, %d fail\n" $aaditya_success $aaditya_fail
printf "Rohan     : %d success, %d fail\n" $rohan_success $rohan_fail
printf "Sneha     : %d success, %d fail\n" $sneha_success $sneha_fail
