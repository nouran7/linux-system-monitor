
LOG_FILE="/var/log/syslog"
REPORT_FILE="reports/error_report.txt"
grep -i "error" "$LOG_FILE">"$REPORT_FILE"
errors_count=$(wc -l "$REPORT_FILE")
if [ "$errors_count" -eq 0 ]; then
    echo "NO ERROR FOUND"|tee -a "$REPORT_FILE"
else
    echo "the number of error is:" "$errors_count" | tee -a "$REPORT_FILE"
fi
idle=$(top -bn1|grep "%Cpu(s)"|awk '{print $8}'|cut -d ',' -f1)
cpu_usage=$(echo "100-$idle"|bc)
echo "Cpu_usage: $cpu_usage"|tee -a reports/cpu_report.txt
mem=$(free -h|awk '$1 == "Mem:" {print $2, $3, $7}')
echo "memo_usage: $mem"|tee -a reports/memory_report.txt
disk_info=$(df -h / | awk 'NR==2 {print $2, $3, $4, $5}')

echo "Disk Usage: $disk_info" | tee -a reports/disk_report.txt
prosses=$(ps aux | sort -nr -k 3 | head -n 11)
echo "process Usage: $prosses" | tee -a reports/process_report.txt
