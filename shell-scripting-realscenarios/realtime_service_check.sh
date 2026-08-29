#/bin/bash

check_service() {
	local service_name=$1
	echo "Checking status of service: $service_name..."
	systemctl is-active --quiet $service_name

	if [ $? -eq 0 ]; then
		echo "[SUCCESS] $service_name is running."
	else
		echo "[ALERT] $service_name is NOT running!"
	fi
	echo "---------------------------------------------------------"
}

check_service ssh
check_service docker
check_service nginx

