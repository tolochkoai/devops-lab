#!/bin/bash
echo "Привіт з $(hostname), сьогодні $(date)"
echo "---Disk---"
df -h /
echo "---Memory---"
free -h
echo "---User---"
whoami
echo "---Worked Time---"
uptime -p

