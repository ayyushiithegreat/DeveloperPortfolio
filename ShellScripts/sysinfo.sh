#!/usr/bin/env bash
# Author: Ayyushi (2601410085)
set -euo pipefail
export LC_ALL=C
printf 'System information | Ayyushi | 2601410085 | %s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')"
lscpu | awk -F: '/^Model name:/ {sub(/^[[:space:]]+/,"",$2); print "CPU model: " $2} /^CPU\(s\):/ {sub(/^[[:space:]]+/,"",$2); print "Logical CPUs: " $2} /^Core\(s\) per socket:/ {cores=$2+0} /^Socket\(s\):/ {sockets=$2+0} END {if(cores && sockets) print "Cores: " cores*sockets}'
free -h | awk '$1=="Mem:" {print "Total memory: " $2 "\nUsed memory: " $3}'
printf '\nTop three processes by CPU usage\n'
printf '%-10s %-10s %s\n' PID CPU% COMMAND
ps -eo pid=,pcpu=,comm= | sort -k2,2nr | awk 'NR<=3 {print}'
printf '\nReport generated successfully.\n'
