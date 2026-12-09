.PHONY: deb core-driver owly-check owly-test owly-clean

deb:
	./packaging/build-debian.sh

core-driver:
	cmake -S core_driver -B core_driver/build
	cmake --build core_driver/build

owly-check:
	cd owly && cargo fmt --all --check
	cd owly && cargo clippy --workspace --all-targets --locked -- -D warnings

owly-test:
	cd owly && cargo test --workspace --locked

owly-clean:
	rm -rf owly/target
