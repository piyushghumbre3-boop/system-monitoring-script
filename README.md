# System Monitoring Script

A simple Bash script to check disk usage, memory usage, and top CPU processes.

## Thresholds
- Disk Alert: Above 80%
- Memory Alert: Above 80%

## How to Run
```bash
git clone [https://github.com/YOUR_USERNAME/system-monitoring-script.git](https://github.com/YOUR_USERNAME/system-monitoring-script.git)
cd system-monitoring-script
chmod +x system_monitor.sh
./system_monitor.sh


SAMPLE OUTPUT

Disk Usage: 42%
OK: Disk usage is normal.
Memory Usage: 55%
OK: Memory usage is normal.

--- Top 5 CPU Processes ---
  PID COMMAND         %CPU
 1420 chrome          12.5
  892 gnome-shell      4.2
