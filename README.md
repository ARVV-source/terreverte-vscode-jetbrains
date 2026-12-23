# VS Code, JetBrains style

My VS Code setup, made to look and work like a JetBrains IDE (IntelliJ, PyCharm, WebStorm): theme, icons, font, layout and keyboard shortcuts.

> Independent project, not affiliated with JetBrains or Microsoft.

## What you get

- **Theme** "Islands Dark" and JetBrains **icons**
- **Font** JetBrains Mono, in the editor and the terminal
- **Shortcuts** from IntelliJ IDEA
- **Layout** like the JetBrains new UI: a vertical tool strip on the left, terminal at the bottom, file path above the code, compact tabs in a single row (10 at most), files open with a double click
- **Auto save**, like JetBrains
- **Python and Java** ready to code (optional)
- **Extras** I use every day: Claude Code, Error Lens, Black for Python, shell and XML formatters, GitHub Actions, CSV colors and a PDF viewer. Telemetry and Copilot are off.

### What cannot be copied

- The JetBrains top bar with the **Run** button and the branch picker. In VS Code the branch shows at the bottom left.
- The **Structure** tool window. To get something close, drag the **Outline** view from the Explorer to the left strip.

## Install on Linux

You need [VS Code](https://code.visualstudio.com/), `git`, `curl` and `unzip`.

```bash
git clone https://github.com/ARVV-source/terreverte-vscode-jetbrains.git
cd terreverte-vscode-jetbrains
./install.sh
```

Options:

- `--basic`: only the theme, icons and shortcuts. No languages and no extras.
- `--link`: link the settings to this folder instead of copying them. Then a `git pull` updates VS Code on every computer where you use it.

When it finishes, close and reopen VS Code. If you already had settings or shortcuts, the installer **replaces** them, but first it keeps a backup next to the original (`settings.json.backup-DATE`).

## Install on Windows or Mac (by hand)

1. **Download this repo:** green **Code** button → **Download ZIP**, then unzip it.
2. **Install the extensions.** Open a terminal and paste:

   ```
   code --install-extension k--kato.intellij-idea-keybindings
   code --install-extension eenaree.webstorm-new-dark
   code --install-extension chadalen.vscode-jetbrains-icon-theme
   ```

   Optional: the extensions in [`extensions-extra.txt`](extensions-extra.txt) and, for Python and Java:

   ```
   code --install-extension ms-python.python
   code --install-extension vscjava.vscode-java-pack
   ```

   On Mac, if the `code` command does not exist: open VS Code, press `Cmd+Shift+P` and choose **Shell Command: Install 'code' command in PATH**.
3. **Install the font:** download it from [jetbrains.com/mono](https://www.jetbrains.com/lp/mono/), unzip it, select the `.ttf` files and open them to install.
4. **Copy the settings:** in VS Code open the command palette (`F1`; on Mac, `Cmd+Shift+A`) and choose **Preferences: Open User Settings (JSON)**. Keep a copy of what you have and paste the content of [`settings.json`](settings.json). Do the same with **Preferences: Open Keyboard Shortcuts (JSON)** and [`keybindings.json`](keybindings.json).
5. Close and reopen VS Code.

## Shortcuts

These are the Windows and Linux ones. On Mac they change: the extension uses the IntelliJ shortcuts for Mac.

### If you only learn five

| Shortcut | What it does |
|---|---|
| `Shift` `Shift` | Find a file |
| `Ctrl+Shift+A` | Find any action or command |
| `Alt+Enter` | Quick fix (import, fix the error, etc.) |
| `Shift+F6` | Rename across the project |
| `Ctrl+B` | Go to definition |

### Edit

| Shortcut | What it does |
|---|---|
| `Ctrl+D` | Duplicate the line or the selection |
| `Ctrl+Shift+D` | Duplicate the line (extra) |
| `Alt+↑` / `Alt+↓` | Move the line up / down (extra) |
| `Ctrl+Y` | **Delete** the line |
| `Ctrl+Shift+Z` | Redo |
| `Ctrl+/` | Comment the line |
| `Ctrl+Shift+/` | Comment a block |
| `Ctrl+W` / `Ctrl+Shift+W` | Expand / shrink the selection |
| `Alt+J` | Select the next matching word |
| `Ctrl+Alt+L` | Format the code |
| `Ctrl+Alt+O` | Sort the imports |

### Find and move around

| Shortcut | What it does |
|---|---|
| `Ctrl+R` | Replace in the file |
| `Ctrl+Shift+F` | Find in the whole project |
| `Ctrl+Shift+R` | Replace in the whole project |
| `Ctrl+N` | Find a class or function |
| `Ctrl+E` | Recent files |
| `Ctrl+G` | Go to a line |
| `Ctrl+F12` | Show the functions in the file |
| `Alt+F7` | Find usages |
| `Ctrl+Alt+B` | Go to implementation |
| `Ctrl+Alt+←` / `Ctrl+Alt+→` | Go back / forward to where you were |
| `Alt+←` / `Alt+→` | Previous / next tab |
| `Ctrl+Q` | Show the documentation |
| `F2` | Go to the next error |

### Panels

| Shortcut | What it does |
|---|---|
| `Alt+1` | Project files |
| `Alt+5` | Debugger |
| `Alt+9` | Git |
| `Alt+0` | Problems |
| `Alt+F12` | Terminal |
| `Ctrl+Alt+S` | Settings |
| `Ctrl+F4` | Close the tab |

### Debug

| Shortcut | What it does |
|---|---|
| `Ctrl+F8` | Toggle a breakpoint |
| `Shift+F9` | Start with the debugger |
| `F8` | Next line |
| `F7` | Step into the function |
| `F9` | Continue |
| `Ctrl+F2` | Stop |

## Careful if you come from VS Code

- `Ctrl+Y` no longer redoes: it **deletes the line**.
- `Ctrl+W` no longer closes the tab: it expands the selection. To close, use `Ctrl+F4`.
- Files **save by themselves** one second after you stop typing.
- Files in the Explorer open with a **double click**.

## Common problems

- **A shortcut does nothing.** Your desktop may take it first. On KDE this happens with `Ctrl+F12` and `Ctrl+F4`; remove them in *System Settings → Shortcuts*.
- **The font looks the same as before.** Close VS Code completely and open it again.
- **The menu (File, Edit...) is missing.** It is in the ☰ button at the top left.

## Make it yours

- **Another theme:** `F1` → **Preferences: Color Theme**. The extension also has light and Darcula versions.
- **Font size:** change `editor.fontSize` in the settings.
- **Turn off auto save:** set `"files.autoSave": "off"`.

## Remove it

1. Uninstall the extensions from the Extensions panel.
2. Restore your `settings.json.backup-DATE` copy, or delete `settings.json` to go back to the defaults. On Linux it is in `~/.config/Code/User/`.

## Credits

- Shortcuts: [IntelliJ IDEA Keybindings](https://github.com/kasecato/vscode-intellij-idea-keybindings)
- Theme: [WebStorm New UI Theme](https://github.com/eenaree/webstorm-new-ui-theme)
- Icons: [JetBrains Icon Theme](https://github.com/cadamsdev/vscode-jetbrains-icon-theme)
- Font: [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono)

## License

[GPL-3.0-or-later](LICENSE). The extensions and the font have their own licenses.
