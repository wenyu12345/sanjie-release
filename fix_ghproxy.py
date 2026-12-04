import json, pathlib
repo = pathlib.Path(r"C:\Users\19394\Doubao\chats\2026-12-03\new-chat\_repo")
GH = "https://ghproxy.net/https://raw.githubusercontent.com/wenyu12345/sanjie-release/main/sanjie-1.5.6-c448a3d1.apk"
s = open(repo/"index.html", encoding="utf-8").read()
s = s.replace('href="https://aka.doubaocdn.com/s/j8IWi87eUk"', 'href="' + GH + '"')
assert GH in s
open(repo/"index.html","w",encoding="utf-8").write(s)
d = json.load(open(repo/"version.json", encoding="utf-8"))
d["apk_url"] = GH
d["apk_url_backup"] = "https://ghproxy.net/https://github.com/wenyu12345/sanjie-release/releases/latest/download/sanjie.apk"
open(repo/"version.json","w",encoding="utf-8").write(json.dumps(d, ensure_ascii=False, indent=2))
print("apk_url ok")
