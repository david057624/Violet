# Device information and connection model

## iOS app

The iOS app reads its own model identifier, iOS version and OS build locally through public system interfaces. The model identifier is mapped to a friendly name where a mapping is known. Unknown identifiers remain visible rather than being guessed.

This is on-device identification; it is not USB discovery and does not require a Windows companion connection.

## Windows companion

The Windows app currently provides safe file metadata inspection only. A future USB connection layer should use a documented, redistributable device-support library and expose read-only pairing/device metadata first. It must not attempt exploit execution, filesystem writes or payload injection.

## Compatibility

The friendly-name table is intentionally partial. Add entries only when identifiers have been verified against reliable device references. The exact hardware identifier remains available in the UI for unknown models.
