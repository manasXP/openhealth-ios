.PHONY: sync-kmp kmp kmp-branch kmp-main clean-kmp

## Pull latest KMP submodule
sync-kmp:
	git submodule update --init --recursive

## Build XCFramework from KMP submodule
kmp:
	cd deps/shared-kmp && ./gradlew assembleSharedKMPReleaseXCFramework
	cp -r deps/shared-kmp/build/XCFrameworks/release/SharedKMP.xcframework .
	@echo "SharedKMP.xcframework built and copied to project root"

## Switch KMP submodule to a branch (usage: make kmp-branch BRANCH=feature/foo)
kmp-branch:
	cd deps/shared-kmp && git fetch && git checkout $(BRANCH)
	git add deps/shared-kmp
	@echo "Submodule now on $(BRANCH). Don't forget to commit."

## Reset KMP submodule to main
kmp-main:
	cd deps/shared-kmp && git fetch && git checkout main && git pull
	git add deps/shared-kmp

## Clean KMP build artifacts
clean-kmp:
	cd deps/shared-kmp && ./gradlew clean
	rm -rf SharedKMP.xcframework
