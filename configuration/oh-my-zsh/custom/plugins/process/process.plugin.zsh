#!/usr/bin/env zsh

function pause_processes() {
  local pattern=$1
  if [[ -z "$pattern" ]]; then
    echo "Usage: pause_processes <process-name-pattern>"
    return 1
  fi

  echo "Pausing all processes matching: '$pattern'"

  pgrep -f "$pattern" | while read -r pid; do
    echo "Pausing PID $pid"
    kill -STOP "$pid"
  done
}

function resume_processes() {
  local pattern=$1
  if [[ -z "$pattern" ]]; then
    echo "Usage: resume_processes <process-name-pattern>"
    return 1
  fi

  echo "Resuming all processes matching: '$pattern'"

  pgrep -f "$pattern" | while read -r pid; do
    echo "Resuming PID $pid"
    kill -CONT "$pid"
  done
}