UV ?= uv
PYTHON ?= python
ARGS ?=

.PHONY: help extract-blockchain test

help:
	@printf '%s\n' \
	  'Targets disponíveis:' \
	  '  make extract-blockchain  Extrai skills blockchain/Web3' \
	  '  make test                Executa os testes' \
	  '' \
	  'Passe opções do CLI com ARGS, por exemplo:' \
	  '  make extract-blockchain ARGS="--overwrite"'

extract-blockchain:
	$(UV) run gitskills extract-blockchain $(ARGS)

test:
	$(UV) run $(PYTHON) -m unittest discover -s tests -v
