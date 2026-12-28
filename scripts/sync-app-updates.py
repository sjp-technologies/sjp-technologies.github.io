#!/usr/bin/env python3
"""Sync SJP app update manifest from the latest signed GitHub Releases."""
# Release publication is polled every 15 minutes; this script is also push-triggered.
import fnmatch, json, os, re, time, urllib.error, urllib.request
from datetime import datetime, timezone

TOKEN = os.environ.get("GITHUB_TOKEN", "")
API_HEADERS = {"Accept": "application/vnd.github+json", "X-GitHub-Api-Version": "2022-11-28"}
if TOKEN:
    API_HEADERS["Authorization"] = "Bearer " + TOKEN

APPS = {
    "medhar_lorai": {
        "repo": "shahjalalpramanikbpl/medhar-lorai",
        "gradle": "app/build.gradle.kts",
        "asset": "medhar-lorai-*.apk",
        "redirect": "medhar",
        "ids": ["com.medhar.lorai"]
    },
    "medisondhan": {
        "repo": "medisondhan/medisondhan.github.io",
        "gradle": "android/app/build.gradle.kts",
        "asset": "app-release.apk",
        "redirect": "medisondhan",
        "ids": ["com.sjptechnologies.medisondhan"]
    },
    "sjp_entertainment_mobile": {
        "repo": "sjpentertainment/sjpentertainment.github.io",
        "gradle": "android/app/build.gradle.kts",
        "asset": "sjp-entertainment-mobile.apk",
        "redirect": "sjp-mobile",
        "ids": ["com.sjp.entertainment.mobile"]
    },
    "sjp_entertainment_tv": {
        "repo": "sjpentertainment/sjpentertainment.github.io",
        "gradle": "android/app/build.gradle.kts",
        "asset": "sjp-entertainment-android-tv.apk",
        "redirect": "sjp-tv",
        "ids": ["com.sjp.entertainment.tv"]
    }
}

def get(url):
    req = urllib.request.Request(url, headers=API_HEADERS)
    last_error = None
    for attempt in range(6):
        try:
            with urllib.request.urlopen(req, timeout=30) as response:
                return response.read().decode("utf-8")
        except (urllib.error.HTTPError, urllib.error.URLError, TimeoutError) as error:
            last_error = error
            status = getattr(error, "code", None)
            if status not in (None, 429, 500, 502, 503, 504) and not isinstance(error, urllib.error.URLError):
                raise
            if attempt == 5:
                break
            time.sleep(min(2 ** attempt, 20))
    raise RuntimeError(f"Could not fetch {url} after retries: {last_error}")

def read_android_version(repo, tag, gradle_path):
    source = get(f"https://raw.githubusercontent.com/{repo}/{tag}/{gradle_path}")
    code = re.search(r"versionCode\s*=\s*(\d+)", source)
    name = re.search(r'versionName\s*=\s*"([^"]+)"', source)
    if not code or not name:
        raise RuntimeError(f"Android version not found in {repo}@{tag}")
    return int(code.group(1)), name.group(1)

manifest_path = "app-updates/manifest.json"
with open(manifest_path, encoding="utf-8") as handle:
    manifest = json.load(handle)

changed = False
for key, config in APPS.items():
    releases = json.loads(get(f"https://api.github.com/repos/{config['repo']}/releases?per_page=30"))
    release = next((item for item in releases
                    if not item.get("draft") and not item.get("prerelease")
                    and any(fnmatch.fnmatch(asset.get("name", ""), config["asset"])
                            and asset.get("state") == "uploaded"
                            for asset in item.get("assets", []))), None)
    if not release:
        raise RuntimeError(f"No stable release with required APK asset found for {key}")
    version_code, version_name = read_android_version(config["repo"], release["tag_name"], config["gradle"])
    asset = next((item for item in release.get("assets", [])
                  if fnmatch.fnmatch(item.get("name", ""), config["asset"]) and item.get("state") == "uploaded"), None)
    if not asset:
        raise RuntimeError(f"Required APK asset {config['asset']} missing for {key}")

    previous = manifest["apps"].get(key, {})
    updated_app = {
        **previous,
        "applicationId": config["ids"][0],
        "applicationIds": config["ids"],
        "currentVersionName": version_name,
        "latestVersionName": version_name,
        "currentVersionCode": version_code,
        "latestVersionCode": version_code,
        "minimumSupportedVersionCode": version_code if previous.get("forceUpdate", False) else int(previous.get("minimumSupportedVersionCode", 0)),
        "updateAvailable": False,
        "apkUrl": f"https://sjp-technologies.github.io/download/?app={config['redirect']}",
        "releaseAssetUrl": asset["browser_download_url"],
        "releasePageUrl": release["html_url"],
        "releaseTag": release["tag_name"],
        "releaseNotes": (release.get("body") or f"{previous.get('name', key)} · {version_name}").strip()
    }
    if updated_app != previous:
        manifest["apps"][key] = updated_app
        changed = True

if changed:
    manifest["updatedAt"] = datetime.now(timezone.utc).isoformat()
    with open(manifest_path, "w", encoding="utf-8") as handle:
        json.dump(manifest, handle, ensure_ascii=False, indent=2)
        handle.write("\n")
    print("Updated central app manifest.")
else:
    print("Central app manifest already matches the latest releases.")
