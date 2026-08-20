.PHONY: clean build-dev run-test run-test-cov cov-html analyze check


# FRESHUP
clean:
	@echo "Cleaning..."
	flutter clean
	rm -rf android/.gradle
	rm -rf ~/.gradle
	flutter pub get
	@echo "Done!"


# BUILD
build-dev: clean
	@echo "Building for Development..."
	flutter build apk
	@echo "Build for Development completed!"


# TESTS
run-test:
	@echo "Running tests..."
	flutter test
	@echo "Tests completed!"

run-test-cov:
	./tool/cov.sh

cov-html:
	./tool/cov.sh --html

# CHORE
analyze:
	flutter analyze

# DoD
check: analyze run-test-cov