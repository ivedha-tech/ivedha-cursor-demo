.PHONY: dev dev-backend dev-frontend test swagger e2e e2e-headed install

dev:
	@echo "Starting ShopFlow (backend :8080, frontend :5173)..."
	@$(MAKE) -j2 dev-backend dev-frontend

dev-backend:
	@cd backend && go run ./cmd/server

dev-frontend:
	@cd frontend && npm run dev

install:
	@cd frontend && npm install
	@cd e2e && npm install
	@cd e2e && npx playwright install chromium

test:
	@cd backend && go test ./...

swagger:
	@echo "OpenAPI spec: backend/api/openapi.yaml"
	@if command -v npx >/dev/null 2>&1; then \
		npx --yes @redocly/cli preview-docs backend/api/openapi.yaml -p 8081 || \
		echo "Install Node or open backend/api/openapi.yaml in Swagger Editor"; \
	else \
		echo "Open backend/api/openapi.yaml in https://editor.swagger.io"; \
	fi

e2e:
	@cd e2e && npx playwright test

e2e-headed:
	@cd e2e && npx playwright test --headed
