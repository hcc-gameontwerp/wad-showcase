#!/bin/bash

# This script must be run from the repo root: util/build.sh
# Its output is a single ZIP file: ./wad-showcase.zip
# When building manually (without GitHub Actions), then first do:
# git clone https://github.com/gzuidhof/coi-serviceworker.git

# Accumulate all files in a temparary subdirectory
mkdir output
cd output

# Include coi-serviceworker
cp -p ../coi-serviceworker/coi-serviceworker.min.js .

# Download UZDoom software
# Note: uzdoom.data contains the bundled freedoom{1,2}.wad
wget https://uzdoom.bootnet.io/index.html -O uzdoom.html
wget https://uzdoom.bootnet.io/uzdoom.{data,js,wasm}
wget https://uzdoom.bootnet.io/uzdoom-{loader,melt,touch}.js
wget https://uzdoom.bootnet.io/{brightmaps,game_support,game_widescreen_gfx,lights,uzdoom}.pk3
wget -P fm_banks https://uzdoom.bootnet.io/fm_banks/{GENMIDI.GS.wopl,gs-by-papiezak-and-sneakernets.wopn}
wget -P soundfonts https://uzdoom.bootnet.io/soundfonts/uzdoom.sf2

# Inject coi-serviceworker into uzdoom.html to satisfy its COOP/COEP demand
sed -i 's|</head>|<script>window.coi={coepCredentialless:()=>false};</script><script src="coi-serviceworker.min.js"></script>&|' uzdoom.html

# Patch UZDoom loader to fetch our PWAD files from the web server
sed -i 's|await resolveSideloadedIwad();|& for(const m of state.mods){const p=IDB_WAD_MOUNT+"/"+m.name;if(m.persisted\&\&!fsExists(p))FS.writeFile(p,await fetchWithProgress(document.location.pathname.replace(/[^/]*$/,m.name)));}|' uzdoom-loader.js

# ZIP the contents of the temporary subdirectory
zip -r ../wad-showcase *
