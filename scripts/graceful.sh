#!/bin/bash
trap 'echo "Отримав SIGTERM, прибираю й виходжу"; exit 0' TERM
echo "Мій PID: $$"
while true; do
  sleep 1
done
