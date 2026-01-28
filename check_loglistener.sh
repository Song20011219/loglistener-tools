#!/bin/bash
echo "=== LogListener 状态检查 ==="
echo "1. 查看服务状态"
systemctl status loglistener
echo -e "\n2. 查看进程状态"
ps aux | grep loglistener
echo -e "\n3. 执行检查 (/opt/loglistener)"
cd /opt/loglistener && ./loglistener check 2>/dev/null || (cd /usr/local/loglistener && ./loglistener check)
echo -e "\n4. 查看配置文件"
cat /opt/loglistener/conf/loglistener.yaml 2>/dev/null || cat /usr/local/loglistener/etc/loglistener.yaml
echo -e "\n5. 查看日志文件"
cat /opt/loglistener/log/loglistener.log 2>/dev/null || cat /usr/local/loglistener/log/loglistener.log