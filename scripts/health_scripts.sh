#!/bin/bash

<<Usage
This script is used to check health status of the services
If services are Down then it automatically restarts the services
Usage

read -p"Enter the service name: " service_name

if systemctl is-active --quiet "$service_name";
then
	echo "Your service $service_name already running"
else
	echo "Your service $service_name is done. Starting your service now ...."
	sudo systemctl start "$service_name"
	if sytemctl is-active --quiet "service_name";
	then
		echo "Your service $service_name has been started successfully"
	else
		echo "Your service $service_name failed to start"
	fi
fi
