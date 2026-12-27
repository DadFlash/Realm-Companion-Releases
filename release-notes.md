# Realm Companion V2.7.2-dev.17 — Windows development preview

**Start here:** Download the complete collection or one individual theme, choose Extract All, and double-click START_COMPANION.bat. For a safe upgrade, see [installation and rollback](https://github.com/DadFlash/Realm-Companion-Releases#readme).

## What's new since dev.11

- **Dashboard focus:** Expand or collapse Quick Start, Room controls and Dashboard tools independently. Focus dashboard clears space for the group. Your layout persists; character switching, OCR controls, XP, alerts and active dungeon controls remain accessible.
- **Group-first combat tracking:** Improved party damage and recovery reporting, same-name enemy friendly fire, reflected Fire Immolation, poison, spell damage and health drain attribution. Ambiguous values remain unassigned rather than guessed.
- **Room OCR:** Better text viewport detection, wrapped-row alignment and independent digit retry. Opt-in diagnostic recording is local only. Recommended settings: Arial 14, 1.25× game window scale, 24-hour timestamps, black background and text-only capture; leave full-frame compatibility off unless needed.
- Keeps all five themes, World Atlas, New Player Academy, Character Workshop, equipment, saved settings and optional character labels.

Automated Windows and Linux regression tests passed, including the live Tk control smoke test, real Tesseract scrolling replays and all six package/installer checks. The owner’s latest recorded sample replayed without rejected lines or skipped frames, but had one alignment gap and two unparsed entries. OCR accuracy can vary with layout, covered text and combat speed; this is not a guarantee of complete battle totals. No personal diagnostics or logs are distributed.

This is a Windows pre-release, not a new stable release. Mac remains a separate beta. Close Realm and Companion, retain your previous program folder and back up your local data before upgrading. Verify the ZIP against SHA256SUMS.txt.
