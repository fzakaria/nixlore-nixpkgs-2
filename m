From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.24 -> 3.24.26
Date: Thu, 11 Mar 2021 21:20:04 +0000
Message-ID: <115987.c797056535@nixpkgs.nixlore.dev>
In-Reply-To: <115987@nixpkgs.nixlore.dev>
References: <115987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115987#issuecomment-797056535
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115987` at 34e3f66a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  454 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- atom-beta
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- epsxe
- ...

  3625 packages skipped due to time constraints:

- AusweisApp2
- MIDIVisualizer
- OSCAR
- R
- Sylk
- _1password-gui
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- ...

  21 packages built successfully:

- adoptopenjdk-bin <https://gist.github.com/1e5b0a9cf1faf6a0a3a48be415d40eff> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/b675dc9420d3c4e88b3d1e7c956224f4> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/4a4a296371517eb6e590066c5ebd081b> (adoptopenjdk-hotspot-bin-8)
- enpass <https://gist.github.com/a413821a6bb07437fa54f50262aea4c6>
- exodus <https://gist.github.com/4947b3578745308ac8f610ffe2a2049f>
- gnome3.gnome-desktop <https://gist.github.com/c50954203c216b2cbceb425e0824b516> (gnome3.gnome_desktop)
- gtk3 <https://gist.github.com/886d1f3d541b0193ad0da0379f12b961> (gnome3.gtk ,gtk3-x11)
- gssdp <https://gist.github.com/0792e8ea18835e7f1bc97f5215694d6b>
- gtkspell3 <https://gist.github.com/741cfc313a5a15c06100c1a62230795b>
- gupnp <https://gist.github.com/69756088f474e5f210bfbc9e118dd6ca>
- gupnp-igd <https://gist.github.com/66c1cabd421a07883d0e8ddd882138e6>
- hubstaff <https://gist.github.com/4c666d9d2b5d9cfc98888a89f4c79a37>
- libappindicator <https://gist.github.com/854fd96424b39137ac02cf096ca4826b> (libappindicator-gtk3)
- libcanberra-gtk3 <https://gist.github.com/8d060c5f5c2eda6716719e48f88201b5>
- libdbusmenu-gtk3 <https://gist.github.com/c2001ba0fd9bf4511a46f043d2ab6611>
- libindicator <https://gist.github.com/1c5a958c4a5d347889317367682d60b7> (libindicator-gtk3)
- libnice <https://gist.github.com/26669eeb79d6778bfb357e11b9426582>
- libwnck3 <https://gist.github.com/54607fc39f48d3bae9535a30f39b9c23>
- nice-dcv-client <https://gist.github.com/222f8f8983f43a2b5ffe0b947624b9ad>
- openconnect <https://gist.github.com/4a2547a339f695de7c4f31b31252bd7b> (openconnect_gnutls)
- stoken <https://gist.github.com/6d0cea671d333101d1decf5315d596e0>

--------

Result of `nixpkgs-review pr 115987` at 34e3f66a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  477 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- betaflight-configurator
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- devede
- electron_3
- ...

  2886 packages skipped due to time constraints:

- AusweisApp2
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-15
- adoptopenjdk-icedtea-web
- ...

  16 packages built successfully:

- adoptopenjdk-bin <https://gist.github.com/81b7e4a04d7f0ae23fd118ec38931711> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/f472b6ef077b94ca660605579cf01129> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/753dccfab34d195f68442b545bc0e07d> (adoptopenjdk-hotspot-bin-8)
- appstream-glib <https://gist.github.com/b6dfdd7b39ed34bb624b0de00033f7a1>
- gnome3.gnome-desktop <https://gist.github.com/cb12a8c62ea459219e748d9197f03c89> (gnome3.gnome_desktop)
- gtk3 <https://gist.github.com/712b68c3528cc6e23003e56b35cb2faa> (gnome3.gtk ,gtk3-x11)
- gssdp <https://gist.github.com/8bc3e9a47b94af3474a94b351e0f8578>
- gtkspell3 <https://gist.github.com/72a459aa5796e6412927fcfe5b73b061>
- gupnp <https://gist.github.com/befa361d61313f6f4809088053242f34>
- gupnp-igd <https://gist.github.com/cc7ff36da5d65036f4e83acd26403788>
- libdbusmenu-gtk3 <https://gist.github.com/aff2785c6341a106a5614e3f6676e742>
- libindicator <https://gist.github.com/3f43a689b3010288a3d048a3d182e5f3> (libindicator-gtk3)
- libnice <https://gist.github.com/a144bebf0b85cb355c3f54d7b9a6c36a>
- libwnck3 <https://gist.github.com/f6e44e9a05a0eabf1688a24c744e188e>
- openconnect <https://gist.github.com/9dbe133d922bf6a513472bdeda92009e> (openconnect_gnutls)
- stoken <https://gist.github.com/fd7daa4eb28374595c7db9a5675b8f96>
