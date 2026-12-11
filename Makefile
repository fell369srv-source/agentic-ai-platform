.PHONY: all build up down logs clean test deploy

all: build up

build:
	@echo "Building containers..."
	docker-compose build

up:
	@echo "Starting platform..."
	docker-compose up -d

down:
	@echo "Stopping platform..."
	docker-compose down

logs:
	@echo "Viewing logs..."
	docker-compose logs -f

clean:
	@echo "Cleaning up..."
	docker-compose down -v
	docker system prune -f

test:
	@echo "Running tests..."
	pytest --cov=app --cov-report=html

deploy:
	@echo "Deploying to production..."
	./scripts/deploy.sh

health:
	@echo "Checking health..."
	curl -f http://localhost:8080/health || exit 1

metrics:
	@echo "Fetching metrics..."
	curl -s http://localhost:3000/metrics | jq

shell:
	@echo "Entering gateway container..."
	docker-compose exec gateway bash
