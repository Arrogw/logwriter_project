#!/bin/bash

#variables with folder and file paths
DIR="/opt/app"
LOGFILE="$DIR/log.txt"

#creating a path and a file  usind the DIR and LOGFILE variables
mkdir -p "$DIR"
touch "$LOGFILE"

#loop (order: random number from 0 to 20 -> random characters -> filtering
while true; do
RANDOMIZER=$(tr -dc '[:print:]' < /dev/urandom | head -c $((RANDOM % 20 + 1)))
echo "$RANDOMIZER" >> "$LOGFILE"
sleep 17
done
