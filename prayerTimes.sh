#!/bin/bash

# Gets prayer times

names=("Fajr" "Sunrise" "Dhuhr" "Asr" "Maghrib" "Isha")
times="$(curl -s https://www.islamicfinder.org/world/burkina-faso/2357048/ouagadougou-prayer-times/ | grep 'class="prayertime pt-tile-time' | sed 's/<span class="prayertime pt-tile-time">//g' | sed 's|</span>||g' | awk '{print $1" "$2}')"

times24hr="$(
for pm in {0..11} ; do
    (( h = pm + 12 ))
    pm=$(printf %02d $pm)
    echo "s/$pm\(:[0-9][0-9]\) \?PM/$h\1/g"
done
)"

times24hr="$(sed -f <(echo "$times24hr") <<< "$times")"
times24hr="$(sed -e 's/ \?\(AM\|\PM\)//g' <<< "$times24hr")"

prayerTimes="$(echo ${names[@]} && echo $times24hr)"
echo "$prayerTimes" | column -t

