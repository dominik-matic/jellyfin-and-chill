.PHONY: devices uninstall_devices

devices:
	@echo "Installing udev rules and mount units for your devices"
	@./devices_config/manage_devices_config install

uninstall_devices:
	@echo "Uninstalling udev rules and mount units for your devices"
	@./devices_config/manage_devices_config uninstall
