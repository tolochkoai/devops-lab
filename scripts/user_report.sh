#!/bin/bash
echo "--- Поточний користувач і групи ---"
id
echo "--- Користувачі з домашніми папками ---"
ls /home
echo "--- Група devteam ---"
getent group devteam
echo "--- Права на /etc/ssh ---"
ls -ld /etc/ssh

