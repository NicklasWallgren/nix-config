#!/usr/bin/env zsh

function disable_awdl() {
  sudo bash -c '
    while true; do
        if ifconfig awdl0 |grep -q "<UP"; then
            echo "Disabling awdl0 at $(date)"
            sudo ifconfig awdl0 down
        fi

        sleep 1
    done
  '
}

function enable_awdl() {
  sudo ifconfig awdl0 up
}
