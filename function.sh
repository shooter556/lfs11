#!/bin/sh
set -eu

_SPINNER_PID=""
_SPIN_START_TIME=0

Clean_spinner() {
    if [ -n "$_SPINNER_PID" ]; then
        kill "$_SPINNER_PID" 2>/dev/null || :
        wait "$_SPINNER_PID" 2>/dev/null || :
        printf "\r\033[K\033[?25h"
        _SPINNER_PID=""
    fi
}

Stop_spinner() {
    local status="${1:-OK}"
    local end_time=$SECONDS
    local duration=$((end_time - _SPIN_START_TIME))
    local min=$((duration / 60))
    local sec=$((duration % 60))
    local time_str=$(printf "%dm%ds" "$min" "$sec")
    Clean_spinner
    printf "%s (%s)\n" "${status}" "${time_str}"
    trap - INT TERM EXIT
}

Start_spinner() {
    _SPIN_START_TIME=$SECONDS
    local msg="${1:-Processing...}"
    local frames='/-\|'
    local n=$(echo -n "$frames" | wc -c | awk '{print $1}')
    printf "\033[?25l"
    trap "Clean_spinner; exit 1" INT TERM EXIT
    (
        while true; do
            i=1
            while [ $i -le $n ]; do
                frame=$(echo -n "$frames" | cut -c $i)
                printf "\r%s %s" "$frame" "$msg"
                tools/blink 100000
                i=$((i + 1))
            done
        done
    ) &
    _SPINNER_PID=$!
}

Run() {
    local script="$1"
    local status_dir="status"
    # Initialize when absent
    if [ ! -d $status_dir ]; then
        mkdir -p $status_dir
    fi
    local log_dir=log
    if [ ! -d $log_dir ]; then
        mkdir -p $log_dir
    fi
    # Define log file name
    local log=$log_dir/${script}.log
    # Define command
    local command_args=""
    local command="bash $command_args $script"
    # Run the script if it is not in "OK" status
    if [ ! -f "$status_dir/$script-OK" ]; then
        echo "==== Run $script ===="
        Start_spinner
        ln -sf $log latest-log
        if [ $DEBUG -eq 1 ]; then
            command_args="-x"
        fi
        if [ $DISPLAY -eq 1 ]; then
            $command | tee $log 2>&1
        else
            $command > $log 2>&1
        fi
        if [ $? -eq 0 ]; then
            touch $status_dir/$script-OK
            Stop_spinner "OK"
        else
            touch $status_dir/$script-NG
            Stop_spinner "NG, terminated"
            exit 1
        fi
    fi
}

Get_dir() {
    local tar_ball=$1
    echo $(tar tzvf $tar_ball | head -1 | awk '{print $NF}' | sed 's|^\(\./\)\?\([^/]*\)/.*|\2|')
}

Get_src_file() {
    local script_name=$(basename "$1")
    echo "$script_name" | sed 's/[0-9]*-//;s/\.sh//'
}

Sed_fly() {
    local args="$1"
    local file="$2"
    sed "$args" $file > $file.tmp
    mv $file.tmp $file
}

Awk_fly() {
    local args="$1"
    local file="$2"
    awk "$args" $file > $file.tmp
    mv $file.tmp $file
}
