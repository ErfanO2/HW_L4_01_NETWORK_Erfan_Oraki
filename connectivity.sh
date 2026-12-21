#!/bin/bash
{
  date
  echo "=== Ping 8.8.8.8 ===";    ping -c 5 8.8.8.8
  echo "=== Ping google.com ==="; ping -c 5 google.com
  echo "=== DNS github.com ===";  nslookup github.com
} > connectivity_report 2>&1
