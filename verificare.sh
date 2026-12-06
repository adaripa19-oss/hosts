#!/bin/bash

check_ip() {
    host="$1"
    ip="$2"
    dns="$3"

    if ! nslookup "$host" "$dns" 2>/dev/null | grep -Fq "$ip"; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip name rest
do
    if [[ "$ip" == \#* || -z "$ip" ]]; then
        continue
    fi

    check_ip "$name" "$ip" "8.8.8.8"
done
echo "student a"
