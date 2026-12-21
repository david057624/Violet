# Release integration checklist

When Misa's release is available:
1. Confirm the original release URL and author.
2. Hash and inspect the release archive.
3. Identify whether it is an exploit, dylib or another component; do not assume.
4. Verify supported SoCs, iOS builds, architecture, dependencies and required entitlements.
5. For a dylib, inspect exports, linked libraries and expected host process.
6. For Procursus, verify the official source, bootstrap layout and supported device/build matrix.
7. Add a backend only after it can verify its result.
8. Test on a spare device and document recovery and known issues.

Until verified, show **Not configured**. Do not imply jailbreak or bootstrap installation.