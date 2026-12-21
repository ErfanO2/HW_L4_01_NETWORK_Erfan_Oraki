#!/bin/bash
count() { tshark -r "$1" -Y "$2" | wc -l; }
avg() { awk 'NF{s+=$1;n++} END{if(n) printf "%.3f ms (samples=%d)\n", s/n*1000, n; else print "no data"}'; }
SYNACK='tcp.flags.syn==1 && tcp.flags.ack==1'

echo "=== TCP connections established (port 80) ==="
tshark -r http_80.pcap -Y "$SYNACK" -T fields -e tcp.stream | sort -u | wc -l

echo "=== DNS queries (count, domain, type: 1=A 28=AAAA) ==="
echo "Total: $(count dns.pcap 'dns.flags.response==0')"
tshark -r dns.pcap -Y 'dns.flags.response==0' -T fields -e dns.qry.name -e dns.qry.type | sort | uniq -c

R=$(count http_80.pcap 'tcp.analysis.retransmission')
L=$(count http_80.pcap 'tcp.analysis.lost_segment')
echo "=== Retransmissions: $R | Lost segments: $L ==="
if [ $((R+L)) -eq 0 ]; then echo "No sign of TCP packet loss in this capture."
else echo "Signs of possible packet loss or reordering."; fi

echo "=== Average TCP handshake RTT ==="
tshark -r http_80.pcap -Y "$SYNACK" -T fields -e tcp.analysis.ack_rtt | avg
echo "=== Average DNS response time ==="
tshark -r dns.pcap -Y 'dns.flags.response==1' -T fields -e dns.time | avg
