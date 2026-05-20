.PHONY: dev dev-backend dev-frontend test swagger e2e e2e-headed install hooks ptcf-strict ptcf-warn ptcf-status

PTCF_FLAG := .cursor/ptcf-strict

dev:
	@echo "Starting ShopFlow (backend :8080, frontend :5173)..."
	@$(MAKE) -j2 dev-backend dev-frontend

dev-backend:
	@cd backend && go run ./cmd/server

dev-frontend:
	@cd frontend && npm run dev

hooks:
	@chmod +x .cursor/hooks/*.sh
	@test -f .cursor/hooks.json || (echo "Missing .cursor/hooks.json" && exit 1)
	@command -v jq >/dev/null || (echo "Install jq for Cursor hooks (brew install jq)" && exit 1)
	@echo "Cursor hooks ready (.cursor/hooks.json + executable scripts)"

ptcf-strict: hooks
	@touch $(PTCF_FLAG)
	@echo "PTCF strict mode ON — prompts 80+ chars without Persona/Task/Context/Format are blocked."

ptcf-warn: hooks
	@rm -f $(PTCF_FLAG)
	@echo "PTCF warn mode ON — missing sections get a reminder only (default)."

ptcf-status:
	@if [ -f $(PTCF_FLAG) ]; then \
		echo "PTCF mode: strict (make ptcf-warn to disable)"; \
	elif [ "$${SHOPFLOW_PTCF_STRICT:-}" = "1" ]; then \
		echo "PTCF mode: strict (SHOPFLOW_PTCF_STRICT=1 in Cursor env)"; \
	else \
		echo "PTCF mode: warn (default; make ptcf-strict for workshop)"; \
	fi

install: hooks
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
