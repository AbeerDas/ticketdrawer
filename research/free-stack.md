# Free stack

## Questions

- Which framework builds iPhone, Android and web from one codebase, and how close the web version gets to a native feel.
- What it costs to put an app on the App Store and Play Store, and to test on a real phone before that.
- Which hosted database and sign-in service is free at a few hundred users.
- Where photos live and what storing them costs per user.
- How push alerts work for "this artist is playing near you", and what that costs.

## Starting point

Expo (React Native) builds all three from one codebase and runs on a phone through its Go app with no store account. That fits phone first, web after. To be checked against Flutter and a plain web app.

## Findings

Decided on 8 December 2026. Expo for the app was the first pick, then the plan moved to Swift for iPhone and Kotlin for Android the same day. Supabase handles accounts and the database, and Cloudflare R2 holds photos and videos, since R2 charges nothing for downloads. Building and testing on simulators and your own phones is free. The paid Apple account is needed for Sign in with Apple and for TestFlight. Prices, reasons and the order of work are in `docs/rfc-v1.md`. Push alerts were not looked at, since v1 has none.
