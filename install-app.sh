#!/bin/bash

# Script to silently install and start the todo web app on the virtual machine. 
# Note that all commands bellow are without sudo - that's because extention mechanism 
# runs scripts under root user. 

# install system updates and isntall python3-pip package using apt. '-yq' flags are 
# used to suppress any interactive prompts - we won't be able to confirm operation 
# when running the script as VM extention.  
apt-get -o DPkg::Lock::Timeout=120 update -yq
DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=120 install python3-pip -yq

# Create a directory for the app and download the files. 
mkdir -p /app 
rm -rf azure_task_13_vm_monitoring
git clone https://github.com/mate-academy/azure_task_13_vm_monitoring.git
cp -r azure_task_13_vm_monitoring/app/* /app
chmod +x /app/start.sh

# create a service for the app via systemctl and start the app
mv /app/todoapp.service /etc/systemd/system/
systemctl daemon-reload
systemctl start todoapp
systemctl enable todoapp
