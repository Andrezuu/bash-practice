#!/bin/bash
CPU_LIMIT=80        
RAM_LIMIT=80       
DISK_LIMIT=80     
ALERT_LOG="alerts.log"
WEBHOOK_URL="https://discord.com/api/webhooks/1438144097515737263/ng0nWQa8NW0hebKBvzFJNGb-0xMSkfWNSxWyESFH7jLIdaP_OUFSmJv7IvgKykRLbmFd"   
DATE=$(date '+%Y%m%d')
METRICS_LOG="metrics_$DATE.log"

# Colores 
RED="\e[31m"
GREEN="\e[32m"
RESET="\e[0m"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$ALERT_LOG"
}

notify_webhook() {
    if [ -n "$WEBHOOK_URL" ]; then
        curl -s -X POST "$WEBHOOK_URL" \
             -H "Content-Type: application/json" \
             -d "{\"content\": \"$1\"}"
    fi
}


# Medir CPU
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
if [ "$CPU_USAGE" -ge "$CPU_LIMIT" ]; then
    echo -e "${RED}CPU: $CPU_USAGE% ⚠️ ALERTA${RESET}"
    log "CPU alta: $CPU_USAGE%"
    notify_webhook "CPU alta: $CPU_USAGE%"
else
    echo -e "${GREEN}CPU: $CPU_USAGE% OK${RESET}"
fi

# Medir RAM
RAM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
RAM_USED=$(free -m | awk '/Mem:/ {print $3}')
RAM_PERCENT=$(( RAM_USED * 100 / RAM_TOTAL ))
if [ "$RAM_PERCENT" -ge "$RAM_LIMIT" ]; then
    echo -e "${RED}RAM: $RAM_PERCENT% ⚠️ ALERTA${RESET}"
    log "RAM alta: $RAM_PERCENT%"
    notify_webhook "RAM alta: $RAM_PERCENT%"
else
    echo -e "${GREEN}RAM: $RAM_PERCENT% OK${RESET}"
fi

# Medir disco
DISK_USAGE=$(df / | awk 'NR==2 {print int($5)}')
if [ "$DISK_USAGE" -ge "$DISK_LIMIT" ]; then
    echo -e "${RED}DISCO: $DISK_USAGE% ⚠️ ALERTA${RESET}"
    log "DISCO alto: $DISK_USAGE%"
    notify_webhook "DISCO alto: $DISK_USAGE%"
else
    echo -e "${GREEN}DISCO: $DISK_USAGE% OK${RESET}"
fi

echo "$(date '+%Y-%m-%d %H:%M:%S') - CPU:$CPU_USAGE% RAM:$RAM_PERCENT% DISCO:$DISK_USAGE%" >> "$METRICS_LOG"

