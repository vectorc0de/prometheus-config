.PHONY: all deploy-dev deploy-prod clean-dev clean-prod

deploy-dev:
	@echo "[+] Deploying Prometheus to DEVELOPMENT..."
	@kubectl apply -k overlays/development

deploy-prod:
	@echo "[+] Deploying Prometheus to PRODUCTION..."
	@kubectl apply -k overlays/production

clean-dev:
	@echo "[+] Deleting Prometheus from DEVELOPMENT..."
	@kubectl delete -k overlays/development

clean-prod:
	@echo "[+] Deleting Prometheus from PRODUCTION..."
	@kubectl delete -k overlays/production
