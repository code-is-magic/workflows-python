# This project's own make targets (seeded by template-core; ours to change).
# `workflows-check` is what this repository checked before it joined the template. It runs in the devcontainer and, for CI's `lint` job, straight on the runner.
HOST_TARGETS += workflows-check release
STACK_CHECK += workflows-check

workflows-check: ## actionlint + zizmor over the reusable workflows and the action, the owner check and its tests
	uvx --from actionlint-py==1.7.12.25 actionlint
	uvx zizmor==1.32.0 .github
	python3 tools/owner.py check
	python3 -m unittest discover -s tools -p 'test_*.py'

release: ## host: release a green main (`dk release tag`; with self-pins, two passes: their PR, then the tag): VERSION=vX.Y.Z [ARGS=--dry-run]
	$(if $(VERSION),,$(error VERSION is required, e.g. make release VERSION=v4.1.0))
	python3 tools/dev.py dk release tag $(VERSION) $(ARGS)
