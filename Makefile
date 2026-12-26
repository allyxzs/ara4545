CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4545-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4545 demo
grafico:
	./bin/ara4545 grafico assets/grafico.svg
serve:
	./bin/ara4545 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4545 demo
	./bin/ara4545 grafico /tmp/ara4545-grafico.svg
	diff assets/grafico.svg /tmp/ara4545-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4545-bin
clean:
	rm -f bin/ara4545-bin
