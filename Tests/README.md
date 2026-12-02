# Automated tests

The shared `OutOfPlace` scheme in the root `OutOfPlace.xcodeproj` runs both suites with **Product > Test (⌘U)**. Select an installed iPhone simulator first. This project references the original files in `OutOfPlace.swiftpm`; it does not copy app code or replace the Swift Playgrounds package. Open the `.xcodeproj`, rather than the `.swiftpm` package, to see the XCTest and UI test targets in Xcode.

## Command line

Requires macOS, Xcode and an installed iOS simulator. No external packages are required.

```bash
./Tests/run-tests.sh
```

The default destination is iPhone 17 Pro / iOS 26.0. List available destinations with `xcrun simctl list devices available`, then override as needed:

```bash
DESTINATION='platform=iOS Simulator,name=iPhone 16,OS=18.5' ./Tests/run-tests.sh
```

Run a suite independently:

```bash
./Tests/run-tests.sh -only-testing:OutOfPlaceTests
./Tests/run-tests.sh -only-testing:OutOfPlaceUITests
```

## What is covered

- **14 unit tests:** configuration boundaries; missing words and invalid duration; exact impostor/civilian counts; secret words belonging to the selected theme; reveal gating and unknown player IDs; invalid/empty games; optional impostor hints; round resets preserving participants; Random pooling category words; elapsed timer time, expiry, cancellation, reset, duplicate starts and zero/negative duration.
- **5 UI tests:** opening/dismissing instructions; mandatory theme selection and backward navigation; minimum/maximum player limits and deletion; hidden hints when disabled; a full match with hints, reveal gating, restart/finish cancellation, a second round and a new match from the home screen.

Unit tests do not assert a specific random choice or require the next round to produce a different word. Timer tests advance the date supplied to `refresh(now:)`, avoiding real-time sleeps. UI tests launch a fresh app for each scenario, use accessibility identifiers for ambiguous controls and wait for observable destinations rather than inserting fixed sleeps.

These checks do not validate the tutorial's wording, every layout/orientation, real device haptics, or suspension/resumption by the operating system. Timer delay handling is covered at unit level.

The older `run-regression-checks.sh` remains a lightweight macOS smoke check; the XCTest suites above are the main tests.
