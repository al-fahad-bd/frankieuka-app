---
description: How to install and configure Fira Code font in VS Code
---

# Installing Fira Code Font in VS Code

This workflow guides you through installing the Fira Code font and configuring it in VS Code with ligatures enabled.

## Prerequisites
- Windows OS
- VS Code installed
- Internet connection to download the font

## Steps

### 1. Download Fira Code Font
- Navigate to [FiraCode GitHub Releases](https://github.com/tonsky/FiraCode/releases/latest)
- Download the latest `Fira_Code_vX.X.zip` file
- Extract the ZIP file to a temporary location

### 2. Install Font Files on Windows
- Open the extracted folder
- Navigate to the `ttf` folder (TrueType Font files)
- Select all `.ttf` files (Ctrl + A)
- Right-click and select **"Install"** or **"Install for all users"**
- Wait for Windows to install all font variants
- Close the folder

### 3. Verify Font Installation
// turbo
- Run the following command to check if Fira Code is installed:
```powershell
Get-ChildItem "C:\Windows\Fonts" | Select-String -Pattern "Fira"
```

### 4. Configure VS Code Settings
- Open VS Code
- Press `Ctrl + Shift + P` to open the Command Palette
- Type "Open User Settings (JSON)" and select it
- Add or update the following settings:

```json
{
  "editor.fontFamily": "'Fira Code', Consolas, 'Courier New', monospace",
  "editor.fontLigatures": true,
  "editor.fontSize": 14,
  "editor.fontWeight": "400"
}
```

### 5. Restart VS Code
- Close VS Code completely
- Reopen VS Code to apply the font changes

### 6. Verify Fira Code is Working
- Open any code file
- Look for font ligatures (e.g., `=>`, `!=`, `===`, `->` should render as special connected characters)
- The font should look cleaner and more modern

## Troubleshooting

### Font not appearing in VS Code
- Ensure you installed the font "for all users"
- Restart your computer after font installation
- Check that the font name in settings.json is exactly `'Fira Code'` (with quotes)

### Ligatures not working
- Ensure `"editor.fontLigatures": true` is set in settings.json
- Some ligatures require specific character combinations (e.g., `=>`, `!=`, `>=`)
- Try typing `==>` or `!==` to test ligatures

### Font looks different than expected
- Make sure you're using the TTF files, not OTF
- Adjust `editor.fontSize` and `editor.fontWeight` to your preference
- Try different font weights: "300" (light), "400" (normal), "500" (medium), "700" (bold)

## Alternative: Using Settings UI
If you prefer using VS Code's Settings UI instead of JSON:
1. Press `Ctrl + ,` to open Settings
2. Search for "font family"
3. Set Editor: Font Family to: `'Fira Code', Consolas, 'Courier New', monospace`
4. Search for "font ligatures"
5. Check the "Editor: Font Ligatures" checkbox

## Additional Customization

### Enable Stylistic Sets (Advanced)
For more ligature customization, you can enable specific stylistic sets:

```json
{
  "editor.fontFamily": "'Fira Code'",
  "editor.fontLigatures": "'ss01', 'ss02', 'ss03', 'ss04', 'ss05', 'zero'",
}
```

Where:
- `ss01` - Alternative ampersand (&)
- `ss02` - Alternative at symbol (@)  
- `ss03` - Alternative &&, ||
- `ss04` - Alternative $
- `ss05` - Alternative @
- `zero` - Dotted or slashed zero

## Other Popular Developer Fonts

If you want to try other fonts in the future:
- **JetBrains Mono**: https://www.jetbrains.com/lp/mono/
- **Cascadia Code**: https://github.com/microsoft/cascadia-code
- **Victor Mono**: https://rubjo.github.io/victor-mono/
- **MonoLisa**: https://www.monolisa.dev/ (paid)

---

**Workflow created**: 2026-01-14  
**Last updated**: 2026-01-14
