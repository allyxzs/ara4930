CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4930-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4930 demo
grafico:
	./bin/ara4930 grafico assets/grafico.svg
serve:
	./bin/ara4930 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4930 demo
	./bin/ara4930 grafico /tmp/ara4930-grafico.svg
	diff assets/grafico.svg /tmp/ara4930-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4930-bin
clean:
	rm -f bin/ara4930-bin
