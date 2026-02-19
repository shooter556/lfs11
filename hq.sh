#!/bin/sh

source config.sh

arg="${1:-}"

for script in $(ls | grep -E '^[0-9]{2}.*sh$'); do
    if [ ! -f "status/$script-OK" ]; then
        if expr "$arg" = "--onestep" > /dev/null 2>&1; then
            echo "Press Y and enter to run $script, or terminate."
            read -r confirm > /dev/null 2>&1
            if ! expr "$confirm" = "Y" > /dev/null 2>&1; then
                echo "Terminated."
                exit 0
            fi
        fi
        if expr "$script" : "32" > /dev/null > /dev/null; then
            echo "Terminated. From this job, switch to lfs system to continue."
            echo $script
            exit 0
        fi
        Run $script
    fi
done
