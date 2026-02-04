# USCIS Case Track (iOS)

This repository contains a lightweight SwiftUI starter for an iOS app that tracks USCIS case status. It includes a simple input flow, loading state, error handling, and a status card.

## What's Included
- SwiftUI app entry point with a stubbed service.
- View model for receipt input and status fetching.
- Pluggable service layer to connect to a real API later.

## Next Steps
1. Swap `StubCaseStatusService` with `NetworkCaseStatusService` and point it to your backend.
2. Add local persistence for saved receipt numbers.
3. Extend the UI with a history list and push notifications.

## Disclaimer
USCIS does not provide an official public API for case status. You may need to build a backend integration that complies with their terms of service.
