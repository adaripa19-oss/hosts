#!/bin/bash

cat /etc/hosts | while read ip name rest
do
    if [[ "$ip" == \#* || -z "$ip" ]]; then
        continue
    fi

    if ! nslookup "$name" 8.8.8.8. 2>/dev/null | grep -Fq "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
done
