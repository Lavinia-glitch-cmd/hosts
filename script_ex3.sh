#!/bin/bash

while read ip host; do
	adr_ip=$(nslookup $host | awk '/Address: /{print $2}' | tail -n1)
	
	if [ "$adr_ip" != "$ip" ]; then
		echo "Bogus IP for $host in /etc/hosts!"
	else
		echo "$host OK"
	fi
done < /etc/hosts
