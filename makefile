.PHONY: clean build-dev run-test run-test-cov analyze check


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
	flutter build apk \
		--dart-define-from-file=lib/config/envs/dev.json
	@echo "Build for Development completed!"


# TESTS
run-test:
	@echo "Running tests..."
	flutter test
	@echo "Tests completed!"

run-test-cov:
	flutter test --coverage

# CHORE
analyze:
	flutter analyze

# DoD
check: analyze run-test-cov