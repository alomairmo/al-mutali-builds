#!/usr/bin/env bash
set -euo pipefail

fetch() {
  curl -fsSL --retry 5 --retry-all-errors --connect-timeout 20 --max-time 120 "$1" -o "$2"
}

check() {
  printf '%s  %s\n' "$2" "$1" | sha256sum -c -
}

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/f45aee352d02c465f895e9631857bbed76df84db/source-v24/build-v24.sh /tmp/al-mutali-v24-build.sh
check /tmp/al-mutali-v24-build.sh 6389d838a3bcf6a44d00bab930251b7216098229808378597fd8eadc97556470
bash /tmp/al-mutali-v24-build.sh

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/bc884c6ef379040e76187c7e12a4056553c8b537/source-v25/overrides-v25.b64 /tmp/al-mutali-v25-overrides.b64
check /tmp/al-mutali-v25-overrides.b64 69e48338dffed7e47adae9b563a6507ceaf758082fa810f8817bccbb0527cd2b
base64 -d /tmp/al-mutali-v25-overrides.b64 > /tmp/al-mutali-v25-overrides.tar.xz
check /tmp/al-mutali-v25-overrides.tar.xz 5ecaa5543e0080bc6f98a00bba4480b703654a877afac590648ddee00dc1466d
rm -rf /tmp/al-mutali-v25-overrides
mkdir -p /tmp/al-mutali-v25-overrides
tar -xJf /tmp/al-mutali-v25-overrides.tar.xz -C /tmp/al-mutali-v25-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v25-overrides/v25.patch
cp /tmp/al-mutali-v25-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/App.tsx" bfb5b258636627b94eebd3af8fd9e5f3522306073de0e137fd8585c95963341d
check "$CI_PROJECT_DIR/src/App.css" 9d05201de94f829bbdbff6cfffc493c766d648456362370c640dc95fb5a4fa46
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 5733cc859f95a14d7d70f0d61b3dbbc6782998cb389c6da8472bdb00a8beca09
check "$CI_PROJECT_DIR/src/components/BenefitsMindmap.tsx" a725d4c22f60a2b9a595f62535fb3108a0ae3dd6f42f4f707bad10c335e459d0
check "$CI_PROJECT_DIR/public/assets/mindmaps/index.html" 641c9aa50e056bb2c13a6621d8052330205dddb0bc11c6f6c36bbb4f9b3117f5
check "$CI_PROJECT_DIR/public/sw.js" 258d1d0251415846b2dbde9eaa55eb360d8275dca5d57249e3e26dcfb6043908
