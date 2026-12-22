# MacBook setup

Run [setup_script.sh](setup_script.sh) to install development tools, copy personal configuration files and apply macOS preferences.

## Set up a new Mac

Copy the whole folder, including `iterm_theme.py` and the hidden files in `home/`. Open Terminal in the folder containing the script and run it as your usual user, without `sudo`.

```bash
./setup_script.sh
```

If the ZIP lost the executable permission, use `bash setup_script.sh`. The script requests admin access when needed. Review the output for failures, since later steps can still run.

**Back up existing settings first.** The script overwrites matching Zsh, Powerlevel10k, Vim, Git, SSH and VS Code files. It also updates the default iTerm2 profile and sets Zsh as the login shell.

## Retry only the macOS settings

```bash
./setup_script.sh --defaults-only
```

This applies Finder, menu bar, screen mirroring, scrolling, pointer speed, key repeat, Bulgarian Phonetic and Caps Lock preferences. It restarts Finder, Control Center and SystemUIServer without reinstalling tools or copying configuration files.

The log shows values read back from macOS. For booleans, `1` means true and `0` means false. If a saved value matches but the change is still missing, log out and back in, then check System Settings. To postpone the process restarts, run `./setup_script.sh --defaults-only restart`.

## Skip steps

Pass the names of steps to **skip**. For example, this runs everything except pyenv and the two Docker installs.

```bash
./setup_script.sh pyenv docker-compose docker-desktop
```

| Area | Step names |
| --- | --- |
| Directories and installation | `directories`, `admin`, `homebrew`, `make` |
| Shell and terminal | `oh-my-zsh`, `p10k`, `zsh-config`, `fonts`, `iterm2`, `login-shell`, `zsh-autocomplete`, `zsh-autosuggestions` |
| Development tools | `vscode`, `k9s`, `pyenv`, `docker-compose`, `docker-desktop` |
| Git, Vim and SSH | `git-aliases`, `git-browse`, `configs`, `ssh` |
| macOS and shell startup | `defaults`, `restart`, `reload` |

Skipping `admin` skips the initial password request. Individual installers may still ask for a password. The `configs` step copies Vim and Git files. The `git-aliases` step writes aliases separately.

## SSH keys

The `ssh` step replaces `~/.ssh/config` with [the bundled config](home/ssh/config). It checks `~/.ssh/ssh_personal_key` and `~/.ssh/ssh_work_key` independently. If either the private or public file exists for an account, generation is skipped for that account.

Press **Enter** at an email prompt to skip that key. Otherwise the script creates a 4096-bit RSA key without a passphrase and prints the public key. Add only the `.pub` contents to the corresponding Git hosting account.

## Terminal and prompt

The script installs Oh My Zsh, Powerlevel10k, MesloLGS NF, autocomplete and autosuggestions. It starts an interactive Zsh login shell at the end when run from a terminal.

The [iTerm2 helper](iterm_theme.py) applies [the color preset](home/item2_theme.itermcolors) and selects MesloLGS NF at 13 pt when the font is installed. If iTerm2 was open, quit and reopen it. If prompt symbols still show as question marks, check **Settings → Profiles → Text → Font** on the active profile.

## VS Code on macOS

The `vscode` step installs VS Code, checks the `code` command and copies [keybindings.json](home/vscode/keybindings.json) and [settings.json](home/vscode/settings.json) to `~/Library/Application Support/Code/User/`.

### Keyboard shortcuts

Press combinations separated by “then” in sequence. ⌘ means Command, ⇧ means Shift, and ⌥ means Option.

| Shortcut | Action | Where |
| --- | --- | --- |
| `⌘ D` | Duplicate the current line or selection below | Editor |
| `⌘ ⇧ ↑` / `⌘ ⇧ ↓` | Move lines up / down | Editor |
| `⌘ ⌥ L` | Format the document | Editor |
| `⌘ ⇧ U` | Convert selection to uppercase | Editor |
| `⌘ ⇧ L` then `⌘ ⇧ L` | Convert selection to lowercase | Editor |
| `⌘ ⇧ -` / `⌘ ⇧ =` | Fold all / unfold all | Editor |
| `⌘ ⇧ -` / `⌘ ⇧ =` | Collapse all folders / expand the selected folder | Explorer |
| `⌘ G` then `⌘ D` | Toggle Find in Selection | Editor |
| `⌘ K` then `⌘ S` | Collapse search results | Search |
| `F` then `⇧ ⌘` | Toggle context lines (see below) | Search Editor |
| `⌘ K` then `⌘ 0` | Zoom out | Workbench and integrated browser |
| `⌘ K` then `⌘ J` | Zoom in | Workbench and integrated browser |
| `⌘ Y` then `⌘ G` | Toggle Output | Output panel active |

**Shortcut conflicts**

- `⌘ D` replaces Select Next Occurrence, and `⌘ K` then `⌘ S` replaces Open Keyboard Shortcuts.
- The lowercase shortcut can interfere with Select All Occurrences. Moving lines can override selection to the start or end of the document.
- The default right-arrow binding for expanding tree items is removed.
- The Search Editor shortcut is saved as `f shift+cmd`. Its second step contains only modifiers, so it may never trigger.

### Editor and workspace settings

| Area | Preferences |
| --- | --- |
| Appearance | Monokai, A File Icon file and product icons, semantic highlighting, and no minimap |
| Explorer | Separate nested folders, 20 px indentation, always-visible indent guides, and no drag-and-drop confirmation |
| Suggestions | Hide snippets and delay inline suggestions by one second |
| Python | Format with Ruff, load environment files in terminals, and use no extra analysis paths |
| Docker Compose | Format with Red Hat YAML, indent with two spaces, use advanced auto-indent, and suggest completions in strings but skip comments |
| GitHub Actions | Format workflows with Red Hat YAML |
| Jupyter | Skip confirmation when restarting kernels or deleting running cells |
| Git and Make | Skip Git sync confirmation and disable automatic Makefile configuration on open |
| Chat | Wrap text, show checkpoint file changes, queue ChatGPT follow-ups, and open Claude Code in the panel |
| File handling | Open untrusted files directly, preview `*.copilotmd` as Markdown, and use the default editor for HTML |
| Comment highlighting | Style TODO comment tokens in bold orange. TODO Highlight marks DONE in muted green, VERIFIED in yellow, TODO in red, and NOTE in turquoise. |

**New Mac setup** — Check the Minikube executable path in `settings.json`. It points to a specific user's home directory. Install the matching extensions for Ruff, Red Hat YAML, A File Icon, and TODO Highlight to use those preferences.
