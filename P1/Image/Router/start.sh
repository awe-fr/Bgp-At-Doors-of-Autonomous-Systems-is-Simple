#!/bin/sh

# start frr daemons
/usr/lib/frr/zebra -d
/usr/lib/frr/bgpd -d
/usr/lib/frr/ospfd -d
/usr/lib/frr/isisd -d

# restart vtysh
sleep 1
vtysh -b

# read a file, use to keep the router running
tail -f /dev/null
