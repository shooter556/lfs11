#!/bin/sh

source config.sh

for script in $(ls | grep -E '^[0-9]{2}.*sh$'); do
    if [ ! -f "status/$script-OK" ]; then
        if expr "$script" : "31" > /dev/null || expr "$script" : "33" > /dev/null; then
            echo "Terminated. This job needs to be run in lfs system."
            echo $script
            exit 0
        fi
        Run $script
    fi
done
