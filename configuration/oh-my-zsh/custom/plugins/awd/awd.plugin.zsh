#!/usr/bin/env zsh

function disable_awdl() {
    local log_file="${HOME}/.awdl_disable.log"
    
    sudo bash -c "
        trap 'echo \"AWD service stopped\" >> \"${log_file}\"; exit 0' SIGINT SIGTERM
        
        while true; do
            if ifconfig awdl0 2>/dev/null | grep -q \"<UP\"; then
                echo \"[$(date '+%Y-%m-%d %H:%M:%S')] Disabling awdl0\" >> \"${log_file}\"
                ifconfig awdl0 down
            fi
            sleep 1
        done
    "
}

function enable_awdl() {
    if ! ifconfig awdl0 2>/dev/null | grep -q "<UP>"; then
        sudo ifconfig awdl0 up
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] Enabled awdl0"
    else
        echo "awdl0 is already enabled"
    fi
}