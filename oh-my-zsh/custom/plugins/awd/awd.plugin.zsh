function disable_awd() {
  while true; do
      if ifconfig awdl0 |grep -q "<UP"; then
          echo "Disabling awd"
          sudo ifconfig awdl0 down
      fi

      sleep 2
  done
}

function enable_awd() {
  sudo ifconfig awdl0 up
}