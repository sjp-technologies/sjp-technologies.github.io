import fs from "node:fs/promises";

const manifestPath = "app-updates/manifest.json";
const manifest = JSON.parse(await fs.readFile(manifestPath, "utf8"));

const apps = [
  {
    key: "medhar_lorai",
    repo: "shahjalalpramanikbpl/medhar-lorai",
    gradle: "https://raw.githubusercontent.com/shahjalalpramanikbpl/medhar-lorai/main/app/build.gradle.kts",
    apk: "medhar-lorai-",
    fixedAsset: null
  },
  {
    key: "medisondhan",
    repo: "medisondhan/medisondhan.github.io",
    gradle: "https://raw.githubusercontent.com/medisondhan/medisondhan.github.io/main/android/app/build.gradle.kts",
    fixedAsset: "app-release.apk"
  },
  {
    key: "sjp_entertainment_mobile",
    repo: "sjpentertainment/sjpentertainment.github.io",
    gradle: "https://raw.githubusercontent.com/sjpentertainment/sjpentertainment.github.io/main/android/app/build.gradle.kts",
    fixedAsset: "sjp-entertainment-mobile.apk"
  },
  {
    key: "sjp_entertainment_tv",
    repo: "sjpentertainment/sjpentertainment.github.io",
    gradle: "https://raw.githubusercontent.com/sjpentertainment/sjpentertainment.github.io/main/android/app/build.gradle.kts",
    fixedAsset: "sjp-entertainment-android-tv.apk"
  }
];

async function getJson(url) {
  const res = await fetch(url, { headers: { "Accept": "application/vnd.github+json", "User-Agent": "SJP-App-Update-Sync" } });
  if (!res.ok) throw new Error(`GET ${url}: HTTP ${res.status}`);
  return res.json();
}
async function getText(url) {
  const res = await fetch(url, { headers: { "User-Agent": "SJP-App-Update-Sync" } });
  if (!res.ok) throw new Error(`GET ${url}: HTTP ${res.status}`);
  return res.text();
}
function match(text, regex, label) {
  const value = text.match(regex)?.[1];
  if (!value) throw new Error(`Could not read ${label} from Gradle metadata`);
  return value;
}

let changed = false;
for (const item of apps) {
  const [release, gradle] = await Promise.all([
    getJson(`https://api.github.com/repos/${item.repo}/releases/latest`),
    getText(item.gradle)
  ]);
  const versionCode = Number(match(gradle, /versionCode\s*=\s*(\d+)/, "versionCode"));
  const versionName = match(gradle, /versionName\s*=\s*"([^"]+)"/, "versionName");
  if (item.key === "medisondhan" && !release.tag_name.endsWith(`v${versionName}`)) {\n    throw new Error(`MediSondhan release tag ${release.tag_name} does not match Gradle version ${versionName}`);\n  }\n  const asset = item.fixedAsset
    ? release.assets.find(a => a.name === item.fixedAsset)
    : release.assets.find(a => a.name === `${item.apk}${versionName}.apk`);
  if (!asset) throw new Error(`No APK asset found in latest release ${release.tag_name} for ${item.key}`);

  const app = manifest.apps[item.key];
  const next = {
    ...app,
    latestVersionName: versionName,
    latestVersionCode: versionCode,
    apkUrl: asset.browser_download_url,
    releasePageUrl: release.html_url,
    releaseNotes: (release.body || `Latest release: ${release.name || release.tag_name}`).slice(0, 1200)
  };
  if (JSON.stringify(app) !== JSON.stringify(next)) {
    manifest.apps[item.key] = next;
    changed = true;
  }
}
if (changed) {
  manifest.updatedAt = new Date().toISOString();
  await fs.writeFile(manifestPath, JSON.stringify(manifest, null, 2) + "\n");
  console.log("Update manifest refreshed from latest published APK releases.");
} else {
  console.log("Update manifest already matches all latest published APK releases.");
}
