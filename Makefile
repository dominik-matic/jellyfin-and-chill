.PHONY: install install_systemd uninstall_systemd up down reload restart_jellyfin

install: install_systemd up

uninstall: uninstall_systemd down clean_images

reload: down up

install_systemd:
	@echo "Installing systemd service files..."
	./systemd/manage-systemd-units install

uninstall_systemd:
	@echo "Uninstalling systemd service files..."
	./systemd/manage-systemd-units uninstall

up:
	docker compose up -d

down:
	docker compose down

clean_images:
	@echo "Todo: implement clean images"

restart_jellyfin:
	docker compose restart jellyfin

