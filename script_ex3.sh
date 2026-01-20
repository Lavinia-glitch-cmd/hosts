#!/bin/bash
while read ip host; do
       adr_ip=$(nslookup $host | awk '/Address: /{print $2}' | tail -n1)
       
       if [ "$adr_ip" != "$ip" ]; then
               echo "Bogus IP for $host in /etc/hosts!"
       else
              echo "$host OK"
verifica_ip()
{
hosts="$1"
ip="$2"
dns="$3"
ip_obtinute=$(nslookup "$hosts" "dns" | awk '/^Address: / {print $2}' )
for ip ip_rez in %ips_obtinute; do
	if [ "$ip_rez" = "$ip" ];then 
		echo "IP-ul $ip corespunde hostului $host"
		return 0
	fi
done
}
