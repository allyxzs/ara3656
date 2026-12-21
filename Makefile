CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3656-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3656 demo
grafico:
	./bin/ara3656 grafico assets/grafico.svg
serve:
	./bin/ara3656 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3656 demo
	./bin/ara3656 grafico /tmp/ara3656-grafico.svg
	diff assets/grafico.svg /tmp/ara3656-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3656-bin
clean:
	rm -f bin/ara3656-bin
