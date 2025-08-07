# Variables
APP_NAME = booking-system
DOCKER_IMAGE = $(APP_NAME)
DOCKER_TAG = latest
CONTAINER_NAME = $(APP_NAME)-container
PORT = 3000
COMPOSE_FILE = docker-compose.yml
COMPOSE_DEV_FILE = docker-compose.dev.yml

# Colors for output
RED = \033[0;31m
GREEN = \033[0;32m
YELLOW = \033[1;33m
NC = \033[0m # No Color

# Default target
.PHONY: help
help:
	@echo "$(YELLOW)Available commands:$(NC)"
	@echo "$(GREEN)Development:$(NC)"
	@echo "  install          - Install dependencies"
	@echo "  dev              - Run development server"
	@echo "  build            - Build the application"
	@echo "  preview          - Preview the built application"
	@echo "  clean            - Clean cache and build files"
	@echo ""
	@echo "$(GREEN)Docker (Single Container):$(NC)"
	@echo "  docker-build     - Build Docker image"
	@echo "  docker-build-node22 - Build with Node.js 22"
	@echo "  docker-run       - Run Docker container"
	@echo "  docker-stop      - Stop Docker container"
	@echo "  docker-clean     - Remove Docker container and image"
	@echo "  docker-logs      - Show Docker container logs"
	@echo ""
	@echo "$(GREEN)Docker Compose (Production):$(NC)"
	@echo "  up               - Start all services"
	@echo "  down             - Stop all services"
	@echo "  restart          - Restart all services"
	@echo "  logs             - Show logs for all services"
	@echo "  ps               - Show running containers"
	@echo "  build-compose    - Build all services"
	@echo ""
	@echo "$(GREEN)Docker Compose (Development):$(NC)"
	@echo "  dev-up           - Start development environment"
	@echo "  dev-down         - Stop development environment"
	@echo "  dev-logs         - Show development logs"
	@echo "  dev-restart      - Restart development environment"
	@echo "  dev-rebuild      - Rebuild and restart dev environment"
	@echo ""
	@echo "$(GREEN)Utility:$(NC)"
	@echo "  shell            - Access container shell"
	@echo "  health           - Check application health"
	@echo "  deploy           - Full deployment (clean, build, up)"
	@echo "  fix-permissions  - Fix file permissions"

# Development commands
.PHONY: install
install:
	@echo "$(YELLOW)Installing dependencies...$(NC)"
	npm install
	@echo "$(GREEN)Dependencies installed successfully!$(NC)"

.PHONY: dev
dev:
	@echo "$(YELLOW)Starting development server...$(NC)"
	npm run dev

.PHONY: build
build:
	@echo "$(YELLOW)Building application...$(NC)"
	npm run build
	@echo "$(GREEN)Build completed successfully!$(NC)"

.PHONY: preview
preview:
	@echo "$(YELLOW)Starting preview server...$(NC)"
	npm run preview

.PHONY: clean
clean:
	@echo "$(YELLOW)Cleaning cache and build files...$(NC)"
	npm run clean
	rm -rf .output dist
	@echo "$(GREEN)Clean completed!$(NC)"

# Docker commands (single container)
.PHONY: docker-build
docker-build:
	@echo "$(YELLOW)Building Docker image...$(NC)"
	docker build -t $(DOCKER_IMAGE):$(DOCKER_TAG) .
	@echo "$(GREEN)Docker image built successfully!$(NC)"

.PHONY: docker-build-node22
docker-build-node22:
	@echo "$(YELLOW)Building Docker image with Node.js 22...$(NC)"
	docker build -f Dockerfile.node22 -t $(DOCKER_IMAGE):node22 .
	@echo "$(GREEN)Docker image built successfully!$(NC)"

.PHONY: docker-run
docker-run:
	@echo "$(YELLOW)Starting Docker container...$(NC)"
	docker run -d --name $(CONTAINER_NAME) -p $(PORT):3000 $(DOCKER_IMAGE):$(DOCKER_TAG)
	@echo "$(GREEN)Application is running at http://localhost:$(PORT)$(NC)"

.PHONY: docker-stop
docker-stop:
	@echo "$(YELLOW)Stopping Docker container...$(NC)"
	docker stop $(CONTAINER_NAME) || true
	docker rm $(CONTAINER_NAME) || true
	@echo "$(GREEN)Container stopped and removed!$(NC)"

.PHONY: docker-clean
docker-clean: docker-stop
	@echo "$(YELLOW)Removing Docker image...$(NC)"
	docker rmi $(DOCKER_IMAGE):$(DOCKER_TAG) || true
	@echo "$(GREEN)Docker cleanup completed!$(NC)"

.PHONY: docker-logs
docker-logs:
	docker logs -f $(CONTAINER_NAME)

# Docker Compose commands (production)
.PHONY: up
up:
	@echo "$(YELLOW)Starting all services...$(NC)"
	docker-compose -f $(COMPOSE_FILE) up -d
	@echo "$(GREEN)All services started! Application available at http://localhost:3000$(NC)"

.PHONY: down
down:
	@echo "$(YELLOW)Stopping all services...$(NC)"
	docker-compose -f $(COMPOSE_FILE) down
	@echo "$(GREEN)All services stopped!$(NC)"

.PHONY: restart
restart: down up

.PHONY: logs
logs:
	docker-compose -f $(COMPOSE_FILE) logs -f

.PHONY: ps
ps:
	docker-compose -f $(COMPOSE_FILE) ps

.PHONY: build-compose
build-compose:
	@echo "$(YELLOW)Building all services...$(NC)"
	docker-compose -f $(COMPOSE_FILE) build --no-cache
	@echo "$(GREEN)All services built successfully!$(NC)"

# Docker Compose commands (development)
.PHONY: dev-up
dev-up:
	@echo "$(YELLOW)Starting development environment...$(NC)"
	docker-compose -f $(COMPOSE_DEV_FILE) up -d
	@echo "$(GREEN)Development environment started! Application available at http://localhost:3000$(NC)"

.PHONY: dev-down
dev-down:
	@echo "$(YELLOW)Stopping development environment...$(NC)"
	docker-compose -f $(COMPOSE_DEV_FILE) down
	@echo "$(GREEN)Development environment stopped!$(NC)"

.PHONY: dev-logs
dev-logs:
	docker-compose -f $(COMPOSE_DEV_FILE) logs -f

.PHONY: dev-restart
dev-restart: dev-down dev-up

.PHONY: dev-rebuild
dev-rebuild:
	@echo "$(YELLOW)Rebuilding development environment...$(NC)"
	docker-compose -f $(COMPOSE_DEV_FILE) down
	docker-compose -f $(COMPOSE_DEV_FILE) build --no-cache
	docker-compose -f $(COMPOSE_DEV_FILE) up -d
	@echo "$(GREEN)Development environment rebuilt and started!$(NC)"

# Utility commands
.PHONY: shell
shell:
	@echo "$(YELLOW)Accessing container shell...$(NC)"
	docker-compose -f $(COMPOSE_FILE) exec booking-app /bin/sh

.PHONY: health
health:
	@echo "$(YELLOW)Checking application health...$(NC)"
	curl -f http://localhost:3000/ || echo "$(RED)Health check failed$(NC)"

.PHONY: fix-permissions
fix-permissions:
	@echo "$(YELLOW)Fixing file permissions...$(NC)"
	sudo chown -R $(USER):$(USER) .
	chmod -R 755 .
	@echo "$(GREEN)Permissions fixed!$(NC)"

.PHONY: deploy
deploy: clean build build-compose up
	@echo "$(GREEN)Deployment completed successfully!$(NC)"

# Combined commands
.PHONY: docker-rebuild
docker-rebuild: docker-clean docker-build docker-run

.PHONY: full-restart
full-restart: down build-compose up