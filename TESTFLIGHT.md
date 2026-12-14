# Beat the Meter: internal TestFlight checklist

This branch targets the existing native app. It does not change the bundle identifier, introduce a new SwiftData schema, enable payments, or upload a build.

## Verify in Xcode before uploading

1. Open `ParkingTicketFighter/ParkingTicketFighter.xcodeproj`; select the shared `ParkingTicketFighter` scheme. Build on an iPhone simulator and check an unsigned Release build as well.
2. Use a clean simulator or a phone that has never installed the old demo build. Home and My Tickets should start empty. Tap Home → Add a ticket; the Add Ticket form should open. Verify that the center tab reaches the same screen. Existing installations are not wiped by this change.
3. Save a fictional ticket with the manual form. Confirm the case check opens and the new ticket appears in My Tickets. Quit and reopen; verify it persists. Verify an incomplete form stays unsaved.
4. On an iPhone, test Camera and Photos with a test ticket; check the date, ticket number, zone and plate before saving. Try a blurry/non-ticket photo and take the manual path. Do not upload identifying ticket images to issue comments.
5. From a saved ticket, verify case check → evidence → statement → packet PDF/share → mark filed → record result. Do not submit anything to Detroit during this test. Under More, open How it works and Filing instructions; no placeholder banners should appear.
6. Once checks pass, select the correct Apple development team, verify the bundle ID and app record in App Store Connect, and choose an unused build number. Archive, validate, then upload only when approved. Retest the installed internal TestFlight build before inviting more testers.

