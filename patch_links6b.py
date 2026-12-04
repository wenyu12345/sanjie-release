import json, pathlib
repo = pathlib.Path(r"C:\Users\19394\Doubao\chats\2026-12-03\new-chat\_repo")
d = json.load(open(repo/"version.json", encoding="utf-8"))
d["download_page"] = "https://aka.doubaocdn.com/s/mVFdn7ZIAi"
d["web_play"] = "https://aka.doubaocdn.com/s/k6kUVNiely"
open(repo/"version.json","w",encoding="utf-8").write(json.dumps(d, ensure_ascii=False, indent=2))
print(d["version"], d["download_page"], d["web_play"], d["sha256"][:8])
