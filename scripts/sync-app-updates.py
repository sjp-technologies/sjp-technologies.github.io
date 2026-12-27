#!/usr/bin/env python3
"""Sync SJP app update manifest from the latest signed GitHub Releases."""
import json, os, re, urllib.request
from datetime import datetime, timezone

TOKEN = os.environ.get("GITHUB_TOKEN", "")
API_HEADERS = {"Accept":"application/vnd.github+json","X-GitHub-Api-Version":"2022-11-28"}
if TOKEN: API_HEADERS["Authorization"] = "Bearer " + TOKEN

APPS = {
 "medhar_lorai": {
  "repo":"shahjalalpramanikbpl/medhar-lorai","gradle":"app/build.gradle.kts",
  "assets":["medhar-lorai-*.apk"],"redirect":"medhar",
  "ids":["com.medhar.lorai"]
 },
 "medisondhan": {
  "repo":"medisondhan/medisondhan.github.io","gradle":"android/app/build.gradle.kts",
  "assets":["app-release.apk"],"redirect":"medisondhan",
  "ids":["com.sjptechnologies.medisondhan","com.sjptechnologies.medisondhan.debug"]
 },
 "sjp_entertainment_mobile": {
  "repo":"sjpentertainment/sjpentertainment.github.io","gradle":"android/app/build.gradle.kts",
  "assets":["sjp-entertainment-mobile.apk"],"redirect":"sjp-mobile",
  "ids":["com.sjp.entertainment.mobile","com.sjp.entertainment.mobile.debug"]
 },
 "sjp_entertainment_tv": {
  "repo":"sjpentertainment/sjpentertainment.github.io","gradle":"android/app/build.gradle.kts",
  "assets":["sjp-entertainment-android-tv.apk"],"redirect":"sjp-tv",
  "ids":["com.sjp.entertainment.tv","com.sjp.entertainment.tv.debug"]
 }
}

def get(url):
 req=urllib.request.Request(url,headers=API_HEADERS)
 with urllib.request.urlopen(req,timeout=30) as res: return res.read().decode("utf-8")

def gradle_version(repo,tag,path):
 raw=f"https://raw.githubusercontent.com/{repo}/{tag}/{path}"
 text=get(raw)
 code=re.search(r"versionCode\\s*=\\s*(\\d+)",text)
 name=re.search(r'versionName\\s*=\\s*"([^"]+)"',text)
 if not code or not name: raise RuntimeError(f"Could not read Android version from {repo}@{tag}")
 return int(code.group(1)),name.group(1)

manifest_path="app-updates/manifest.json"
with open(manifest_path,encoding="utf-8") as f: manifest=json.load(f)
manifest.setdefault("apps",{})
for key,cfg in APPS.items():
 release=json.loads(get(f"https://api.github.com/repos/{cfg['repo']}/releases/latest"))
 if release.get("draft") or release.get("prerelease"): raise RuntimeError(f"Latest release for {key} is not stable")
 code,name=gradle_version(cfg["repo"],release["tag_name"],cfg["gradle"])
 asset=None
 for pattern in cfg["assets"]:
  if "*" in pattern:
   rx=re.compile("^"+re.escape(pattern).replace(r"\\*",r".*")+"$")
   asset=next((a for a in release.get("assets",[]) if rx.match(a["name"])),None)
  else:
   asset=next((a for a in release.get("assets",[]) if a["name"]==pattern),None)
  if asset: break
 if not asset or asset.get("state")!="uploaded": raise RuntimeError(f"Required APK asset missing for {key}")
 old=manifest["apps"].get(key,{})
 manifest["apps"][key]={
  **old,
  "applicationId":cfg["ids"][0],
  "applicationIds":cfg["ids"],
  "currentVersionName":name,"latestVersionName":name,
  "currentVersionCode":code,"latestVersionCode":code,
  "minimumSupportedVersionCode":int(old.get("minimumSupportedVersionCode",0)),
  "updateAvailable":False,
  "apkUrl":f"https://sjp-technologies.github.io/download/?app={cfg['redirect']}",
  "releaseAssetUrl":asset["browser_download_url"],
  "releasePageUrl":release["html_url"],
  "releaseTag":release["tag_name"],
  "releaseNotes":(release.get("body") or f"{old.get('name',key)} · {name}").strip()
 }
manifest["updatedAt"]=datetime.now(timezone.utc).isoformat()
with open(manifest_path,"w",encoding="utf-8") as f: json.dump(manifest,f,ensure_ascii=False,indent=2); f.write("\\n")
print("Synced app releases: "+", ".join(APPS))
