.PHONY: install uninstall devices uninstall_devices clean_images reload up down restart_jellyfin

install: devices up

uninstall: uninstall_devices down clean_images

devices:
	@echo "Installing udev rules and mount units for your devices"
	@./devices_config/manage_devices_config install

uninstall_devices:
	@echo "Uninstalling udev rules and mount units for your devices"
	@./devices_config/manage_devices_config uninstall

clean_images:
	@echo "Todo: implement clean images"

reload: down up

up:
	@docker compose up -d

down:
	@docker compose down

restart_jellyfin:
	@docker compose restart jellyfin

