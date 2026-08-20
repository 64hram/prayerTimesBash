#!/bin/bash

# Gets prayer times

names=("Fajr" "Sunrise" "Dhuhr" "Asr" "Maghrib" "Isha")
times="$(curl -s https://www.islamicfinder.org/world/united-kingdom/2643743/london-prayer-times/ | grep 'class="prayertime pt-tile-time' | sed 's/<span class="prayertime pt-tile-time">//g' | sed 's|</span>||g' | awk '{print $1" "$2}')"

times24hr="$(
for pm in {0..11} ; do
    (( h = pm + 12 ))
    pm=$(printf %02d $pm)
    echo "s/$pm\(:[0-9][0-9]\) \?PM/$h\1/g"
done
)"
times24hr="$(sed -e 's/ \?AM//g' -f <(echo "$times24hr") <<< "$times")"


prayerTimes="$(echo ${names[@]} && echo $times24hr)"
echo "$prayerTimes" | column -t

