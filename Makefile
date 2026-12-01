.PHONY: demo smoke regression e2e ci report allure

demo:
	bash scripts/run.sh demo

smoke:
	bash scripts/run.sh ci '@smoke'

regression:
	bash scripts/run.sh ci '@regression'

e2e:
	bash scripts/run.sh demo '@e2e'

ci:
	bash scripts/run.sh ci

report:
	bash scripts/open-report.sh cucumber.html

allure:
	bash scripts/open-report.sh allure/index.html
