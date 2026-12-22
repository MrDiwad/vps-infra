# vps-infra 

Configuration of production VPS (Ubuntu 24.04)

## What runs here
TROPISZ game, a daily puzzle game: https://tropisz.pl

## Security
- fail2ban: 3 failed SSH logins in 12h = 12h ban, because the default 10-minute window misses bots that spread their attempts over time.
- Automatic updates: the server reboots at 02:00 UTC when an update requires it, because few players are online at that hour.
- SSH: key-only login and no root login, because bots constantly try to guess usernames and passwords, often for root.

## Tools
- attack-report: a Bash script run daily by a systemd timer. It summarizes SSH login attempts from the last 24h: total count, top 5 IPs and top 5 usernames.
