From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Thu, 08 Apr 2021 07:49:30 +0000
Message-ID: <118781.c815537026@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-815537026
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118781` at a8be31cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1263 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  21371 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- Literate
- MIDIVisualizer
- ...

  27 packages built successfully:

- brotli
- cmake
- cmakeMinimal
- curl
- eigen
- graphite2
- ilmbase
- json_c
- lcms2
- libarchive
- libcbor
- libdevil-nox
- libipt
- libjpeg (libjpeg_turbo)
- libmicrohttpd (libmicrohttpd_0_9_71)
- libmng
- libstemmer
- libtiff
- libwebp
- nlohmann_json
- openexr
- poppler_data
- soxr
- vulkan-headers
- woff2
- zeromq (zeromq4)
- zstd

--------

Result of `nixpkgs-review pr 118781` at a8be31cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1268 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ...

  18545 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- MIDIVisualizer
- MMA
- ...

  26 packages built successfully:

- brotli
- cmake
- cmakeMinimal
- gdb
- gi-docgen
- gtk-doc (gnome2.gtkdoc)
- graphite2
- ilmbase
- json_c
- lcms2
- libarchive
- libipt
- libjpeg (libjpeg_turbo)
- libmng
- libstemmer
- libtiff
- libwebp
- pngquant
- python38Packages.cython
- python38Packages.lxml
- python38Packages.markdown
- python38Packages.pyyaml
- rpm2targz
- soxr
- woff2
- zstd
