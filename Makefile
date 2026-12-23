BLOOD ?= $(HOME)/.blood/bin/blood

.PHONY: all check test test-debug lint clean

all: check test

check:
	$(BLOOD) check editor

test:
	$(BLOOD) test editor --release

test-debug:
	$(BLOOD) test editor

lint:
	$(BLOOD) lint editor

clean:
	rm -rf .blood editor/.blood target
