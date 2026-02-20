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
        if expr "$script" : "31" > /dev/null || expr "$script" : "33" > /dev/null; then
            echo "Terminated. Reboot and go into lfs system and run $script manually."
            echo "# bash $script"
            exit 0
        fi
        Run $script
    fi
done
