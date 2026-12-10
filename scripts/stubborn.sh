#!/bin/bash
trap 'echo "SIGTERM отримав, але ігнорую"' TERM
echo "Мій PID: $$"
while true; do
  sleep 1
done
