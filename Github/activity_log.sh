#!/bin/bash

echo "=========================================="
echo " REMOTE ACTIVITY LOG COLLECTION SCRIPT"
echo "=========================================="
echo "This script will collect SYSTEM ACTIVITY LOGS"
echo "from a remote Linux machine via SSH."
echo ""
echo "Consent is REQUIRED."
read -p "Do you have user consent? (yes/no): " consent

if [[ "$consent" != "yes" ]]; then
    echo "Consent not provided. Exiting."
    exit 1
fi

read -p "Enter remote username: " USER
read -p "Enter remote IP address: " IP
read -p "Enter SSH port (default 22): " PORT
PORT=${PORT:-22}

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BASE_DIR="$HOME/remote_activity_logs/${USER}_${IP}"
mkdir -p "$BASE_DIR"

echo "[+] Connecting to $USER@$IP ..."
echo "[+] Logs will be saved to: $BASE_DIR"
echo ""

SSH_CMD="ssh -T -p $PORT $USER@$IP"

# System Info
$SSH_CMD "uname -a && uptime" > "$BASE_DIR/system_info.log"

# Logged-in users
$SSH_CMD "who && w" > "$BASE_DIR/users.log"

# Running processes
$SSH_CMD "ps aux" > "$BASE_DIR/processes.log"

# Network connections
$SSH_CMD "ss -tulnp || netstat -tulnp" > "$BASE_DIR/network.log"

# Auth logs (requires sudo)
$SSH_CMD "sudo cat /var/log/auth.log 2>/dev/null" > "$BASE_DIR/auth.log"

# Syslog
$SSH_CMD "sudo cat /var/log/syslog 2>/dev/null" > "$BASE_DIR/syslog.log"

# Bash history (if allowed)
$SSH_CMD "cat ~/.bash_history 2>/dev/null" > "$BASE_DIR/bash_history.log"

echo ""
echo "[+] Log collection completed successfully."
echo "[+] Saved in: $BASE_DIR"

