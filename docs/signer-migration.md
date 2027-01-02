# CommandTabFree signer migration

James authorized the move from 2X834TJ5MA to UC9R3P8ZUU. Keep
`com.koftwentytwo.commandtabfree` and the existing Sparkle public key and feed.
The protected Grogu job signs copies of the two Sparkle helpers, the framework,
then the app. Never use the historical GitHub release job.

Before a release, record the results of these checks on Grogu.

1. Preserve the signed v100.2.1 installer and its appcast entry. Install it in
   a test account, save a disposable Keychain item through the app if supported,
   record preferences and grant Accessibility and Screen Recording.
2. Verify signatures, nested teams, notarization and stapling on a candidate.
   Use a private test feed with the existing Sparkle key to upgrade the old
   installation. Check the upgrade, relaunch, saved settings and Keychain
   access. Exercise window switching and previews after a restart. Document
   any permission prompts and verify the re-grant steps.
3. Stop if access, update verification or recovery fails. Restore the prior
   signed installer and confirm it can still use the original items. Never
   delete Keychain data or reset permissions to mask an upgrade failure.
   If needed, design an authenticated export and restore with the old signed
   build and qualify it before switching users.
4. Require separate approval for distribution. If a shipped update fails,
   pause the feed, offer the preserved installer and test recovery from both
   versions before resuming. Reverting Git alone cannot migrate installed apps.
