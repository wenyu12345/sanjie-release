$ErrorActionPreference = 'Stop'
[System.Net.ServicePointManager]::CheckCertificateRevocationList = $false
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12

$REPO = 'wenyu12345/sanjie-release'
Set-Location 'C:\Users\19394\Doubao\chats\2026-12-03\new-chat\_repo'
. .\_cred.ps1
$tok = Get-GHToken
if (-not $tok) { throw 'token 读取失败' }
$tok = ($tok -replace "`0", '').Trim()
if ($tok.Length -gt 40) { $tok = $tok.Substring($tok.Length - 40) }
Write-Output ("token len=" + $tok.Length + " head=" + $tok.Substring(0,4))

git add -A
git -c user.name=wenyu12345 -c user.email=1752174370@qq.com commit -m "v1.5.6 兴兵改成真打：集结/行军/城郊拦截/撞城" | Out-Null
$br = git rev-parse --abbrev-ref HEAD
Write-Output ("branch=" + $br)
git push --force HEAD:main 2>&1 | Select-Object -Last 3

$body = @{
  tag_name = 'v1.5.6'
  name     = 'v1.5.6 · 兴兵改成真打'
  body     = "兴兵不再是点一下结算：校场集结 3 秒 -> 你指挥向敌城行军（点地图改道）-> 守军开城出拦截 -> 城郊野战打退拦截军 -> 才进抵城下撞城，城防归零城池归我。打不过就败退回城。"
  draft    = $false
  prerelease = $false
} | ConvertTo-Json
$bytes = [System.Text.Encoding]::UTF8.GetBytes($body)
$rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$REPO/releases" -Method Post `
  -Headers @{ Authorization = "Bearer $tok"; 'User-Agent' = 'SanJieApp/1.5.6'; Accept = 'application/vnd.github+json' } `
  -ContentType 'application/json; charset=utf-8' -Body $bytes
Write-Output ("release id=" + $rel.id + " tag=" + $rel.tag_name)

$apk = 'C:\Users\19394\Doubao\chats\2026-12-03\new-chat\apk_build\xiaoyao_sanjie.apk'
$up = Invoke-RestMethod -Uri "https://uploads.github.com/repos/$REPO/releases/$($rel.id)/assets?name=sanjie.apk" -Method Post `
  -Headers @{ Authorization = "Bearer $tok"; 'User-Agent' = 'SanJieApp/1.5.6'; Accept = 'application/vnd.github+json' } `
  -ContentType 'application/vnd.android.package-archive' -InFile $apk
Write-Output ("asset=" + $up.name + " size=" + $up.size + " state=" + $up.state)
