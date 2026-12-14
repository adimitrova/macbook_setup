# macbook_setup
My personal preferences for a new repo, run it as a script 

## VS Code on macOS

The files in the repo at [keybindings.json](home/vscode/keybindings.json) and [settings.json](home/vscode/settings.json) correspond to the files in `~/Library/Application Support/Code/User/`.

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
