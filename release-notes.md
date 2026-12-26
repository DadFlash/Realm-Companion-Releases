# Realm Companion V2.7.2-dev.11 — Windows development preview

**Start here:** Download the complete collection or one individual theme, choose Extract All, and double-click START_COMPANION.bat. For a safe upgrade, see [installation and rollback](https://github.com/DadFlash/Realm-Companion-Releases#readme).

- Room OCR captures independently of recognition, reuses unchanged rows, retries unclear wrapped HP text, and falls back to full-frame OCR when needed. Scrolling synthetic replays recovered 37/37 hits and 37,860 damage at both tested font sizes; actual game capture still needs live QA.
- Reset stats / switch is visible in the main toolbar. Windows requests normal UAC when launching.
- Robes and skirts keep standard enchant bonuses without inherent stat bonuses. Fire Immolation is selectable; its level-scaling formula is unresolved.
- Added the owner-confirmed Elementalism, Necromancy and Thaumaturgy amulet tiers and Thistlebark Sash.
- Keeps the five themes, Atlas, Academy, Workshop, records and prior local saves. The private development repository remains private.

Linux and Windows CI passed, including the real Tesseract scrolling replay and all six package/installer checks. This is a pre-release, not a new stable version. Native Mac testing is pending; this release is Windows only. Keep your previous installation and back up local data. Download SHA256SUMS.txt from this release to verify the ZIP.
