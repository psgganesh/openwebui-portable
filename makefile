.PHONY: up down restart logs clean

up:
	@if ! grep -q "openwebui-compose" /etc/hosts; then \
		echo "Adding openwebui.test to /etc/hosts (needs sudo)..."; \
		echo "127.0.0.1 openwebui.test # openwebui-compose" | sudo tee -a /etc/hosts > /dev/null; \
	fi
	docker compose up -d
	@echo "Up. Visit http://openwebui.test"

down:
	docker compose down
	@if grep -q "openwebui-compose" /etc/hosts; then \
		echo "Removing openwebui.test from /etc/hosts (needs sudo)..."; \
		sudo sed -i '' '/openwebui-compose/d' /etc/hosts; \
	fi
	@echo "Down and cleaned up."

restart: down up

logs:
	docker compose logs -f

clean:
	docker compose down -v
	@if grep -q "openwebui-compose" /etc/hosts; then \
		sudo sed -i '' '/openwebui-compose/d' /etc/hosts; \
	fi
	@echo "Stopped, volumes removed, hosts cleaned."