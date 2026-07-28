PYTHON ?= python3

.PHONY: verify bootstrap contracts demo

bootstrap:
	@echo "Install Node.js 22+, PHP 8.3+, Composer 2+, Docker, and Python 3.12 before full bootstrap."

contracts:
	@echo "Contracts are stored under contracts/ and packages/event-contracts/."

verify:
	$(PYTHON) scripts/verify_structure.py
	$(PYTHON) scripts/demo_data.py
	$(PYTHON) scripts/verify_repo.py
	PYTHONPATH=. $(PYTHON) -m unittest discover -s tests/python -p 'test_*.py' -v

demo:
	$(PYTHON) scripts/demo_data.py
	PYTHONPATH=. $(PYTHON) scripts/demo_scenario.py
