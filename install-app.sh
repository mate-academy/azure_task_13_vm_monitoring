#!/bin/bash
set -e

apt-get update -yq
apt-get install -yq git python3-pip

cd /
git clone https://github.com/aezakmi683/azure_task_13_vm_monitoring.git

mkdir -p /app
cp -r /azure_task_13_vm_monitoring/app/. /app/

mv /app/todoapp.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable todoapp
systemctl start todoapp
