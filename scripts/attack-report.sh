#!/bin/bash

echo "Report on SSH's attacks: last 24 hours"
echo "Amount of total attempts: "
journalctl -u ssh  --since "24 hours ago" | grep "Invalid" | wc -l

echo "Top 5 IPs"
journalctl -u ssh --since "24 hours ago" | grep "Invalid" | awk '{print $(NF-2)}' | sort | uniq -c | sort -rn | head -n 5

echo "Top 5 logins"
journalctl -u ssh --since "24 hours ago" | grep "Invalid" | awk '{print $(NF-4)}' | sort | uniq -c | sort -rn | head -n 5
