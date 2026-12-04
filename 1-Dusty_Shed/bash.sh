#!/usr/bin/env bash
# Used: Google to see xarg -n 1 sh -c usage
cat $1 | sort | uniq -c | sort -r | head -n 3 | sed 's/\ *[0-9]\ //' | xargs | sed 's/\ /\*/g' | xargs -n 1 sh -c 'echo $(($1))' _
