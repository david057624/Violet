# Architecture

Violet separates its SwiftUI presentation layer from device information and optional backends.

- Dashboard: device summary and component readiness.
- Modes: Violet, Terminal and Dopamine-inspired UI modes; switching is presentation-only.
- Bootstrap: future provider contract for a verified Procursus bootstrap. Current provider reports not configured.
- Windows companion: device status and payload file metadata inspection only.

Never show a component as installed or ready unless a backend verifies it.