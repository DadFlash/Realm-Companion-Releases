# Realm Companion for Windows

**[Looking for the Mac beta? Open the Mac page.](MAC.md)**

**[Download Realm Companion for Windows](https://github.com/DadFlash/Realm-Companion-Releases/releases/tag/v2.7.2-dev.11)**

[**Download all five themes in one ZIP**](https://github.com/DadFlash/Realm-Companion-Releases/releases/download/v2.7.2-dev.11/Realm-Companion-V2.7.2-dev.11-Complete-Fantasy-Collection.zip). Choose **Extract All** and double-click `START_COMPANION.bat` in the new folder. Ignore the green Code button.

Look for **Pre-release** if you want to test a development build. If there are no releases yet, no download is available. The game is installed separately.

1. Open **Assets** under the version you want. Choose **Complete-Fantasy-Collection.zip** at the end of the filename for all five themes, or one named theme for a smaller download. Both include the same Companion features. Skip GitHub's Source code links.
2. Save the ZIP and **SHA256SUMS.txt** from that same release. In the download folder open PowerShell and run `Get-FileHash .\Realm-Companion-*.zip -Algorithm SHA256`. Compare all 64 characters for your filename with the checksum list, ignoring uppercase and lowercase. Stop if they differ.
3. Close all copies of Realm and Companion. If upgrading, copy the entire `%LOCALAPPDATA%\RealmCompanion` folder somewhere safe and keep your previous program folder.
4. Right-click the ZIP, choose **Extract All** into a new folder, then double-click **START_COMPANION.bat**. Keep the console open. Review any Python and dependency prompts. Database and skins work without Tesseract OCR.
5. Start with **Realm Database → New Player Academy**. See **START-HERE.txt** for optional themes, tracking and labels.

For a checked side-by-side installation, run **INSTALL_OR_UPDATE.bat** from the extracted folder with all clients closed. Select the original ZIP and checksum file. To roll back, close everything, restore the previous data backup if necessary using that same tool, then launch your previous folder. Keep backups private.
