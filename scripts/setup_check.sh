#!/bin/bash

# 1. Print a header line

echo "         System Setup Check             "
echo "========================================"

# 2. Print system information
echo "Hostname: $(hostname)"
echo "Current User: $(whoami)"

echo "OS Version: $(cat /etc/os-release | grep PRETTY_NAME | cut -d '"' -f 2)"
echo "Date: $(date)"
echo "----------------------------------------"

# 3. Loop over essential commands to see if they are installed
echo "Checking dependencies:"
for cmd in git python3 pip3 ros2; do
     


    # > /dev/null hides the output so we just use the success/fail status
    if command -v $cmd > /dev/null 2>&1; then
        echo "$cmd: [OK]"
    else
        echo "$cmd: [MISSING]"
    fi
done
echo "----------------------------------------"

# 4. Check free disk space
FREE_SPACE=$(df -BG / | awk 'NR==2 {print $4}' | tr -d 'G')

if [ "$FREE_SPACE" -lt 5 ]; then
    echo "Disk Space: [LOW DISK] ($FREE_SPACE GB remaining)"
else
    echo "Disk Space: [OK] ($FREE_SPACE GB remaining)"
fi

# 5. Print a footer line
echo "========================================"
echo "All setup checks completed successfully!"
