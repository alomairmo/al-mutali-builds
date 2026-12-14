#!/usr/bin/env bash
set -euo pipefail

fetch() {
  curl -fsSL --retry 5 --retry-all-errors --connect-timeout 20 --max-time 120 "$1" -o "$2"
}

check() {
  printf '%s  %s\n' "$2" "$1" | sha256sum -c -
}

archive=/tmp/al-mutali-v14.tar.xz
base=https://raw.githubusercontent.com/alomairmo/al-mutali-builds/4c802f385ee51ecd24bda1b56da73e6094c2e287/source-v14
rm -f "$archive" /tmp/al-mutali-v14-part-*.b64
for i in 0 1 2 3 4 5; do
  fetch "$base/part$i.b64" "/tmp/al-mutali-v14-part-$i.b64"
done
for i in 0 1 2 3 4 5; do
  cat "/tmp/al-mutali-v14-part-$i.b64"
done | base64 -d > "$archive"
check "$archive" 0dc6144e69c3873507d2bc1646d9207ea707939cd4ad02491364f9b85721d7ab
tar -xJf "$archive" -C "$CI_PROJECT_DIR"
fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/aee96a51044b100272e3b1c9473977614d933e35/source-v14/worker-v14.js /tmp/al-mutali-v14-worker.js
check /tmp/al-mutali-v14-worker.js 470a9cac7b294568b46ee6017df8e979d7769b0600d62044a0675c7d76e3fd5c
cp /tmp/al-mutali-v14-worker.js "$CI_PROJECT_DIR/worker.js"

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/852c2578fa096388f4f16eb72213dc3cc0c55913/source-v15/overrides-v15.b64 /tmp/al-mutali-v15-overrides.b64
base64 -d /tmp/al-mutali-v15-overrides.b64 > /tmp/al-mutali-v15-overrides.tar.xz
check /tmp/al-mutali-v15-overrides.tar.xz b9f4fd076c30a727cc5948c02d88a788598683f932d9c701049821b6a6af5276
tar -xJf /tmp/al-mutali-v15-overrides.tar.xz -C "$CI_PROJECT_DIR"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 5070afaeb4227a99daa674e8307b29856f837fedb098e54f3eac0cf9ed71422f
check "$CI_PROJECT_DIR/public/sw.js" 3de468b49a2584b6ce8469cf77dfbe72ff237e2254ace13cbcfec2a2622e6198

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/7fc5927bd3a14fc8d6bcfda1ce1c1ba5c2f3ee20/source-v16/overrides-v16.b64 /tmp/al-mutali-v16-overrides.b64
base64 -d /tmp/al-mutali-v16-overrides.b64 > /tmp/al-mutali-v16-overrides.tar.xz
check /tmp/al-mutali-v16-overrides.tar.xz 62def44ce420568e922bcf7779814d30da36ded84b2f276282f592085c6d9592
tar -xJf /tmp/al-mutali-v16-overrides.tar.xz -C "$CI_PROJECT_DIR"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 67f3cafa3759003a04f925e4ded2aef8e39f70ba3cbb0dfa017a3f2dbef553d6
check "$CI_PROJECT_DIR/public/sw.js" dc4d0236c4f7df14ac5efd538fe07796282221c67827ae56388c6976ef8b69c9

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/8d0302647bb1648bea3dfb4055e91c1d9cb97369/source-v17/overrides-v17.b64 /tmp/al-mutali-v17-overrides.b64
base64 -d /tmp/al-mutali-v17-overrides.b64 > /tmp/al-mutali-v17-overrides.tar.xz
check /tmp/al-mutali-v17-overrides.tar.xz 35e9f1cea847fdcd3e310c63f720abe194910019686fa1af2b89425b2362e11a
tar -xJf /tmp/al-mutali-v17-overrides.tar.xz -C "$CI_PROJECT_DIR"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" f3abfd9b1dc104131fc56076dda70dd53a82ebc70699858cf9778c153df2363b
check "$CI_PROJECT_DIR/public/sw.js" 76efe22db8163172d3fff426f7919d3192d3034308c90d2448d1ccc394350f26

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/f7e2b098ad2e11d1e984020e10921a92be45a306/source-v18/overrides-v18.b64 /tmp/al-mutali-v18-overrides.b64
base64 -d /tmp/al-mutali-v18-overrides.b64 > /tmp/al-mutali-v18-overrides.tar.xz
check /tmp/al-mutali-v18-overrides.tar.xz 7b622cca27c5a0d80c17cac89ed1034df19ad3d5917b614a63f926795a0701fe
mkdir -p /tmp/al-mutali-v18-overrides
tar -xJf /tmp/al-mutali-v18-overrides.tar.xz -C /tmp/al-mutali-v18-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v18-overrides/v18.patch
cp /tmp/al-mutali-v18-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 82e114b27c2868ba50fdfac33d3c0cb45a22d1f56feeb45b355b1df852159363
check "$CI_PROJECT_DIR/src/App.css" 113c5abed9b6dbea397b8bd52604045bd26dc8612acc96750ae8327171ec0536
check "$CI_PROJECT_DIR/public/sw.js" 494d5c9a3d61d827855052b95192e3009199d23349c02387ef5070bb5221a583

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/98289f51fdd7f927cf856653ce4eaaf6420ec69e/source-v19/overrides-v19.b64 /tmp/al-mutali-v19-overrides.b64
base64 -d /tmp/al-mutali-v19-overrides.b64 > /tmp/al-mutali-v19-overrides.tar.xz
check /tmp/al-mutali-v19-overrides.tar.xz e231d049c539c85708f6f2767b69538a31f6201fcadd07c00df115d95a97f2ec
mkdir -p /tmp/al-mutali-v19-overrides
tar -xJf /tmp/al-mutali-v19-overrides.tar.xz -C /tmp/al-mutali-v19-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v19-overrides/v19.patch
check "$CI_PROJECT_DIR/src/App.tsx" 6c41d647480531ea35ebf8b4c1755808e68958555a02b661ed0f8b1cbff2b1f8
check "$CI_PROJECT_DIR/src/App.css" efea40b9c0e520e9e433471b44e516707019b3b8de59b89ba3151a84a4243bed
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 71d02b1f2e5982b94aaeac0cb19d52d24330557e6ed84a02e5f7d1400460f664
check "$CI_PROJECT_DIR/src/components/SpeedReading.tsx" fc3195a097f01c802c30a8efef57e4c45c9e1594c1f2abf754e0e54d94ed142a
check "$CI_PROJECT_DIR/src/lib/speedReading.ts" c2182d99e0b08548a4e45a1020863b39268c7cab16cf0f732a9a839cd2d3203a
check "$CI_PROJECT_DIR/public/sw.js" a0d976ddb0ed270dbfec514bb1603f37eb794c7008a9deb754df6997fd7eca59

base=https://raw.githubusercontent.com/alomairmo/al-mutali-builds/86f0d0baf4d88927c3b8c168179d878dd74ba158/source-v20
rm -f /tmp/al-mutali-v20-part-*.b64 /tmp/al-mutali-v20-overrides.tar.xz
for i in 0 1; do
  fetch "$base/overrides-v20-part$i.b64" "/tmp/al-mutali-v20-part-$i.b64"
done
check /tmp/al-mutali-v20-part-0.b64 cea61b6a692fa5c28ba6470f47e5d937ac9a8f6fc8f0edbd632f19bbbf27e5b6
check /tmp/al-mutali-v20-part-1.b64 940256da72145f450c45583fe52475c45b6a0f9fde053e56e5f95f4945833977
for i in 0 1; do
  cat "/tmp/al-mutali-v20-part-$i.b64"
done | base64 -d > /tmp/al-mutali-v20-overrides.tar.xz
check /tmp/al-mutali-v20-overrides.tar.xz dd0dd3e62f63a3e5897352cf47e55e05685a99913c6695291ddf83b7b4e91b9c
rm -rf /tmp/al-mutali-v20-overrides
mkdir -p /tmp/al-mutali-v20-overrides
tar -xJf /tmp/al-mutali-v20-overrides.tar.xz -C /tmp/al-mutali-v20-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v20-overrides/v20.patch
cp /tmp/al-mutali-v20-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" b581dc0e65b6f90a99c66a2765089bd0e8e50a6e2888a4aa3191b45f4e7932d7
check "$CI_PROJECT_DIR/src/components/SpeedReading.tsx" a8ecfae87a2f2cdaf91c974a675cbc5f496c0d62e89445292e3aa201f95c1d68
check "$CI_PROJECT_DIR/src/lib/speedReading.ts" 5f949ce4863cac0204b40b2a62fb48edb46372d4e073ab1c53969f0a36337366
check "$CI_PROJECT_DIR/src/App.css" 72aeb143b05d81a7948bb572a0ae3866e164cfaf845d5f133cfaa072568e95b2
check "$CI_PROJECT_DIR/public/sw.js" e673a920c288959e023edd37395142bccff48dfbc5a1075b2c2efc858a26cf16

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/af0c1d6c15735eccfa205183d65d44f066242e0a/source-v21/overrides-v21.b64 /tmp/al-mutali-v21-overrides.b64
check /tmp/al-mutali-v21-overrides.b64 4db697a3b58ae8816f637e9ec2074aef9e69b73631e08448d3e9425281a46f5c
base64 -d /tmp/al-mutali-v21-overrides.b64 > /tmp/al-mutali-v21-overrides.tar.xz
check /tmp/al-mutali-v21-overrides.tar.xz 5b4d585a9424d29ffe3790a0ebbdca5e6404b8f7b4fcb2a635ce27fb481758dd
rm -rf /tmp/al-mutali-v21-overrides
mkdir -p /tmp/al-mutali-v21-overrides
tar -xJf /tmp/al-mutali-v21-overrides.tar.xz -C /tmp/al-mutali-v21-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v21-overrides/v21.patch
cp /tmp/al-mutali-v21-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" ae560c119a40c111f165654e3f3e8f1ee081cfc05b2e74c06b4e480854d47218
check "$CI_PROJECT_DIR/src/components/SpeedReading.tsx" 713bc53653d2bca4609220bd9372d050741c13247afdf41adce5bef4c8da38a8
check "$CI_PROJECT_DIR/src/lib/speedReading.ts" 460f4a28105777fcc1928b1e9424db8907a421bb046ca1f422505fa098b086b8
check "$CI_PROJECT_DIR/src/App.css" 4cd9edf9c8ae27dffbe585314c63a900f000f5e5dc6730b8ae1251cb0fdf4d4a
check "$CI_PROJECT_DIR/public/sw.js" fc77e4ac85e68a2cd1f3eaddad43bf1667ff1f3054ecb70ac56cd4c647850faf

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/801adf7288cdb787c16f177c1a53c7e6679b4c8a/source-v22/overrides-v22.b64 /tmp/al-mutali-v22-overrides.b64
check /tmp/al-mutali-v22-overrides.b64 29ffb71285174ace1255a41f2e6108ae8987ad41ca496ad3b2a126694e4a59d9
base64 -d /tmp/al-mutali-v22-overrides.b64 > /tmp/al-mutali-v22-overrides.tar.xz
check /tmp/al-mutali-v22-overrides.tar.xz fc57a514bc2006326cabbc976e7247289ece688219d636d8779f515fd073c86e
rm -rf /tmp/al-mutali-v22-overrides
mkdir -p /tmp/al-mutali-v22-overrides
tar -xJf /tmp/al-mutali-v22-overrides.tar.xz -C /tmp/al-mutali-v22-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v22-overrides/v22.patch
cp /tmp/al-mutali-v22-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" b727174182f814826ddc3b20547e15fdab878cda7b3063621b9914db03575510
check "$CI_PROJECT_DIR/src/App.css" bbca97ffa54fc499a874811d0829eab2335b422beb050308baf203471c900447
check "$CI_PROJECT_DIR/public/assets/mindmaps/index.html" f24aaf6c953a7c1f98da1efa270931fd16049178c645947e21a1de0ba2ea15a0
check "$CI_PROJECT_DIR/public/sw.js" ffdb2656eec04e3b92d3ae722fe1bbd48d779565483dcb7bd00a36bbd4d6ada9

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/607665e1651e090c7647c9a4ac3f22de4ca2389a/source-v23/overrides-v23.b64 /tmp/al-mutali-v23-overrides.b64
check /tmp/al-mutali-v23-overrides.b64 cc9eac9c55b99e8f9736b2b33737f7939895a9a79e68039f9af74f4ecd9ddfd1
base64 -d /tmp/al-mutali-v23-overrides.b64 > /tmp/al-mutali-v23-overrides.tar.xz
check /tmp/al-mutali-v23-overrides.tar.xz 4091bdf6da206560c3cca49408145caf9699c567c9799ae12c2b3bf501f09240
rm -rf /tmp/al-mutali-v23-overrides
mkdir -p /tmp/al-mutali-v23-overrides
tar -xJf /tmp/al-mutali-v23-overrides.tar.xz -C /tmp/al-mutali-v23-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v23-overrides/v23.patch
cp /tmp/al-mutali-v23-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/App.tsx" dab7d97d40c0065fca1285ed6c242e8930043f85aef7eb6216f514d17e3e3a5e
check "$CI_PROJECT_DIR/src/App.css" d0e1105d29b5cce24c887425af1770466a319b0c97fc82c2205fc8ca2ee4855d
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" 1621e21c1d50756541f377711c8d0f339318fad36d3ce78280b7abdfad6b68aa
check "$CI_PROJECT_DIR/src/components/SpeedReading.tsx" bf1d81885fb6dcfc1a34289d5d2d090b048d3b7f557556b1afd950cceeb45302
check "$CI_PROJECT_DIR/public/assets/mindmaps/index.html" 84399d7885bf07d6d0fe7a6af69d91968d469475931e2e65db6af24838ed5555
check "$CI_PROJECT_DIR/public/sw.js" ad6f132ffc13a58a054d01f099f2b5f997c51159b6724365291f6d3b5595b97e

mkdir -p "$CI_PROJECT_DIR/public/assets/mindmaps/vendor"
cd "$CI_PROJECT_DIR/public"
for item in \
  apple-touch-icon.png:4fd6a2275a5cf3602d3ad7c2fee4d1a868460a80776d2ce406006ce986179a3e \
  icon-192.png:b77a44b3a44b7b8442e33350e072cb91dc0452173521d7e52b22c9e0f7c12e36 \
  icon-512.png:fb088f0834dcc6b6a93b3fdf3948b4da26543e399d0368270a0bf66566f1d3da \
  namthaja-logo.png:d2b86392e11c120f48f78cb48850a6baf7d6aff8c029ace791ba85c0976ce026
do
  name=${item%%:*}
  hash=${item#*:}
  fetch "https://namthaja.app/Al-Mutali/$name" "$name"
  check "$name" "$hash"
done

cd "$CI_PROJECT_DIR/public/assets/mindmaps/vendor"
fetch https://cdn.jsdelivr.net/npm/html2canvas@1.4.1/dist/html2canvas.min.js html2canvas.min.js
check html2canvas.min.js e87e550794322e574a1fda0c1549a3c70dae5a93d9113417a429016838eab8cb
fetch https://cdn.jsdelivr.net/npm/jspdf@2.5.1/dist/jspdf.umd.min.js jspdf.umd.min.js
check jspdf.umd.min.js 98ccf17aa10c20bb1301762618fcc9b6ab3a4e7f26b6071d64d0b41154df3875
fetch https://cdn.tailwindcss.com/3.4.17 tailwindcss.js
check tailwindcss.js 176e894661aa9cdc9a5cba6c720044cbbf7b8bd80d1c9a142a7c24b1b6c50d15

fetch https://raw.githubusercontent.com/alomairmo/al-mutali-builds/c547b006d2df7a1721439d6ec77eed714c5434fd/source-v24/overrides-v24.b64 /tmp/al-mutali-v24-overrides.b64
check /tmp/al-mutali-v24-overrides.b64 19653e003227346c26ae7a930afcddf3ba4e2900e636ae643f59376b6d1abba4
base64 -d /tmp/al-mutali-v24-overrides.b64 > /tmp/al-mutali-v24-overrides.tar.xz
check /tmp/al-mutali-v24-overrides.tar.xz 70755177ccc68bce35c0b51dea60b01b297428f369f800199c232591f3b191af
rm -rf /tmp/al-mutali-v24-overrides
mkdir -p /tmp/al-mutali-v24-overrides
tar -xJf /tmp/al-mutali-v24-overrides.tar.xz -C /tmp/al-mutali-v24-overrides
patch -d "$CI_PROJECT_DIR" -p1 < /tmp/al-mutali-v24-overrides/v24.patch
cp /tmp/al-mutali-v24-overrides/sw.js "$CI_PROJECT_DIR/public/sw.js"
check "$CI_PROJECT_DIR/src/components/PdfReader.tsx" fd103b6af8ce98636d18e3c8332b4b3ecd0a82e5a0b42dd68534f5b129347295
check "$CI_PROJECT_DIR/public/assets/mindmaps/index.html" 9bed6cc8df0f3ee112194bdd042a5e754112e8fc46e00f75e074df0809cd2683
check "$CI_PROJECT_DIR/public/sw.js" 65714d3f6e21acec1f35c457bbde5e84f7a387bfef8478264e1faa14fbab8d47
