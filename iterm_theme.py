import plistlib
import subprocess
import uuid
from pathlib import Path

domain = "com.googlecode.iterm2"
with open("./home/item2_theme.itermcolors", "rb") as file:
    colors = plistlib.load(file)

prefs = {}
domains = subprocess.check_output(["defaults", "domains"], text=True).strip().split(", ")
if domain in domains:
    prefs = plistlib.loads(subprocess.check_output(["defaults", "export", domain, "-"]))
profiles = prefs.setdefault("New Bookmarks", [])
if not profiles:
    profiles.append({"Name": "Default", "Guid": str(uuid.uuid4()).upper()})
    prefs["Default Bookmark Guid"] = profiles[0]["Guid"]

default_id = prefs.get("Default Bookmark Guid")
profile = next((p for p in profiles if p.get("Guid") == default_id), profiles[0])
profile.update(colors)
if (Path.home() / "Library/Fonts/MesloLGS NF Regular.ttf").is_file():
    profile["Normal Font"] = "MesloLGS-NF-Regular 13"
    profile["Use Non-ASCII Font"] = False
else:
    print("MesloLGS NF is missing. Keeping the current iTerm2 font.")
profile["Use Separate Colors for Light and Dark Mode"] = True
prefs.setdefault("Custom Color Presets", {})["item2_theme"] = colors
subprocess.run(["defaults", "import", domain, "-"], input=plistlib.dumps(prefs), check=True)
