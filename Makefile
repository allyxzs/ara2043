.PHONY: build test demo grafico serve assets check clean
build:
	cargo build --release
test:
	cargo test
demo: build
	./bin/ara2043 demo
grafico: build
	./bin/ara2043 grafico assets/grafico.svg
serve: build
	./bin/ara2043 serve
assets:
	python3 tools/make_assets.py
check: test
	cargo build --release
	./bin/ara2043 grafico /tmp/ara2043-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2043-grafico-check.svg
	./bin/ara2043 demo > /dev/null
	./bin/ara2043 allocate exemplo/items.json > /dev/null
clean:
	cargo clean
