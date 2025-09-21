#!/bin/bash

file="input.txt"

faild_count=0
declare -a ips=()
declare -a names=()

while IFS= read -r line; do
    if [[ "$line" == *"sshd"* ]]; then
        #grep out the ip address from the line
        ip_address=$(echo "$line" | grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}')
        ips+=($ip_address)

        #convert the line into a list of words
        words=($line)
        if [[ "Accepted" == "${words[5]}" ]]; then
            names+=("${words[8]}")
        else
            faild_count=$((faild_count + 1))
        fi
    fi
done < "$file"

echo "Failed SSH login attempts:"
echo "$faild_count"
echo ""

echo "Unique successful usernames:"
for name in "${names[@]}"; do
    echo $name
done
echo ""

echo "Unique IP addresses:"
for ip in "${ips[@]}"; do
    echo $ip
done