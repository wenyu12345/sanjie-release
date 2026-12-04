import json, pathlib, re
repo = pathlib.Path(r"C:\Users\19394\Doubao\chats\2026-12-03\new-chat\_repo")
CDN = "https://aka.doubaocdn.com/s/j8IWi87eUk"
s = open(repo/"index.html", encoding="utf-8").read()
s = s.replace('href="https://github.com/wenyu12345/sanjie-release/releases/latest/download/sanjie.apk"', 'href="' + CDN + '"')
assert CDN in s
open(repo/"index.html","w",encoding="utf-8").write(s)
d = json.load(open(repo/"version.json", encoding="utf-8"))
d["apk_url"] = CDN
d["apk_url_backup"] = "https://ghproxy.net/https://raw.githubusercontent.com/wenyu12345/sanjie-release/main/sanjie-1.5.6-c448a3d1.apk"
open(repo/"version.json","w",encoding="utf-8").write(json.dumps(d, ensure_ascii=False, indent=2))
print("ok apk_url", d["apk_url"])
