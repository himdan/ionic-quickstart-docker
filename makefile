build_nvm_ionic:
	docker build -f .docker/Dockerfile -t ionic_cross_platform .
down_ionic_app:
	docker compose down --remove-orphans
up_ionic_app:
	docker compose up -d 
ssh_ionic_app:up_ionic_app
	docker compose exec ionic_cli bash -l