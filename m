From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vala: 0.40.18 -> 0.40.25, 0.46.5 -> 0.46.13, 0.48.9 -> 0.48.14, init 0.50.4
Date: Thu, 11 Mar 2021 21:20:06 +0000
Message-ID: <115967.c797056559@nixpkgs.nixlore.dev>
In-Reply-To: <115967@nixpkgs.nixlore.dev>
References: <115967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115967#issuecomment-797056559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115967` at 2abce64a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  487 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- atom-beta
- autotrace
- avxsynth
- beret
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- ...

  5090 packages skipped due to time constraints:

- AusweisApp2
- EmptyEpsilon
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- ...

  47 packages built successfully:

- SDL <https://gist.github.com/0eaa1a50087bf7b7d326d7f941e60c73>
- SDL2 <https://gist.github.com/527fe16c20536253ad7e8fe75b8026e5>
- SDL2_image <https://gist.github.com/56bdad00eaf82bcc2bae92e835cae2b3>
- SDL2_mixer <https://gist.github.com/ce9642f4310e9545ce3a9a94742b22b1>
- SDL2_ttf <https://gist.github.com/6090305fa4401dc5f35a4e69fcf05ef0>
- SDL_image <https://gist.github.com/d8d04f4d58b045651297cc76e01b7c87>
- SDL_mixer <https://gist.github.com/c89894f44130ac82c85a61164956e454>
- SDL_ttf <https://gist.github.com/012fa12aebbae943fc123fe9d5136aec>
- at-spi2-atk <https://gist.github.com/4410824320f8be749611c16cdcd7e26d>
- at-spi2-core <https://gist.github.com/197c7ffd31fd7f1c71b4da7340dd2487>
- bluez <https://gist.github.com/8f090b82b782e577cd8ae91d1f95a47d> (bluez5)
- fluidsynth <https://gist.github.com/286165460b83ed13685eb5256853f0b6>
- geocode-glib <https://gist.github.com/0406e4b88cfe99ad8a6c7a74a05923f4> (gnome3.geocode-glib ,gnome3.geocode_glib)
- libsoup <https://gist.github.com/a774f48963819a9228e74aff70ebe06e> (gnome2.libsoup)
- gnome3.gnome-desktop <https://gist.github.com/5ae1605b64ae53984ae9d48e1a40746d> (gnome3.gnome_desktop)
- gtk3 <https://gist.github.com/c821973968bb190d546c0062a3aac167> (gnome3.gtk ,gtk3-x11)
- libsecret <https://gist.github.com/88fc167177a53fc6c31c8faf67f760ce> (gnome3.libsecret)
- gssdp <https://gist.github.com/4edd2db260e2afae7455e452a0987ea7>
- gtkspell3 <https://gist.github.com/df7da3ab3f2cc9d80d724d4223ac6e27>
- gupnp <https://gist.github.com/d7ec6337825e132fcdd886931ffb3501>
- gupnp-igd <https://gist.github.com/f3fe6bf34957c21e43263d2cceec6c80>
- gusb <https://gist.github.com/7d2a358ac9a2b28dff6ec301cdfde12f>
- libaccounts-glib <https://gist.github.com/9fac2e34c8bad6710a4471fe3087d104>
- libao <https://gist.github.com/1bc37dbfe5d97e99bf189cf403c1c337>
- libcanberra <https://gist.github.com/2bcafdc98bc7e895dd1039a4e6fe59ab> (libcanberra_kde)
- libcanberra-gtk3 <https://gist.github.com/0a0a86dc70f0b8cb92d42dec58eade4a>
- libdbusmenu-gtk3 <https://gist.github.com/c4bbf02a98a0332c71316ae6bc6f3fca>
- libical <https://gist.github.com/8042dcebb86747eabbb78055d2713ceb>
- libmikmod <https://gist.github.com/871eababddf58d456a90a6e9e9b30d56>
- libnice <https://gist.github.com/3011d13794d373c6dd8695f8875c015f>
- libpulseaudio <https://gist.github.com/f6bb601fd448f52a81d2f9334ab24c0e> (libpulseaudio-vanilla)
- libwnck3 <https://gist.github.com/6b57375ba919ca708e0fc2dc608bf41d>
- openal <https://gist.github.com/cb076390502091fd848f5741e7dfc446> (openalSoft)
- openconnect <https://gist.github.com/2a1faefab8205b88060a9f2b675ee07c> (openconnect_gnutls)
- openjdk11-bootstrap <https://gist.github.com/1066565bda86737d8d8668b6dba549ce>
- openjdk15-bootstrap <https://gist.github.com/f10f899d560441fe0ded7df3a47cb8cc>
- openjdk8-bootstrap <https://gist.github.com/4ce46e5693f5c6f9310e42d57016daae>
- osinfo-db <https://gist.github.com/296dd52f8a4bedf9fd10e579bcfa35ab>
- osinfo-db-tools <https://gist.github.com/aa1921c377843922a6841815ac7ec040>
- vala <https://gist.github.com/c7c0483843f095bdeb7df47eb161bc0d> (pantheon.vala ,vala_0_48)
- qrencode <https://gist.github.com/1787207d1b6821c07460d88cbedfdf12>
- smpeg <https://gist.github.com/cf7c7199f1acc61cfa39f95ee17f9155>
- smpeg2 <https://gist.github.com/be5e3a96a1cfea5b364faacf6e7d6266>
- stoken <https://gist.github.com/9fe263ab8ac113b7e8830ae2ce0ef8b1>
- tracker <https://gist.github.com/b191423a40a945eaf5279ff04c1b211b>
- wrapGAppsNoGuiHook
- xfce.dconf <https://gist.github.com/efd862960b96e2c821ef93bff7c5a682>

--------

Result of `nixpkgs-review pr 115967` at 2abce64a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  530 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- autotrace
- avxsynth
- beret
- betaflight-configurator
- blastem
- bless
- ...

  4099 packages skipped due to time constraints:

- AusweisApp2
- EmptyEpsilon
- MIDIVisualizer
- R
- SDL2_gfx
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- SDL_mixer
- ...

  49 packages built successfully:

- SDL <https://gist.github.com/06fe3807ba6e2aa6333b5b3576194e94>
- SDL2 <https://gist.github.com/bfd29f9cdd9c1c653febf5098ff45788>
- SDL2_image <https://gist.github.com/cb5137d76aad47a7b2fab52515a14588>
- SDL2_mixer <https://gist.github.com/fea374bb44853b2b672161e64c5f6d89>
- SDL2_ttf <https://gist.github.com/dc74d0c88d5bcb6d71e7270d06e1a154>
- SDL_image <https://gist.github.com/efbff9244daa1a2a385b4804b1731826>
- SDL_net <https://gist.github.com/e91c24e10f4932b899f37268d4af712e>
- SDL_ttf <https://gist.github.com/050116130a765ebe65cd5a9224fdbbf5>
- adoptopenjdk-bin <https://gist.github.com/6cb3017460bbba46305b8b9785ea99b5> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/079c101f95998cc02411667bb086b923> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/c528fad8e40f9fc11e07f5b8c1242297> (adoptopenjdk-hotspot-bin-8)
- appstream-glib <https://gist.github.com/f9a5c32c8b3fe7a9e3930cb9be0b0449>
- at-spi2-atk <https://gist.github.com/093afa823aed9863e9a9606112312b74>
- at-spi2-core <https://gist.github.com/32f10f7fc25f47ea48ecfafd3c626060>
- bluez <https://gist.github.com/d19881800e12b4f356fec45854766bb5> (bluez5)
- fluidsynth <https://gist.github.com/089cf8ca494f45a54b60b51340916d6f>
- geocode-glib <https://gist.github.com/5e78560bb40fe26619695df41c5d1f3d> (gnome3.geocode-glib ,gnome3.geocode_glib)
- libsoup <https://gist.github.com/1d126205b95697fe1b86b67da9a8082e> (gnome2.libsoup)
- gnome3.gnome-desktop <https://gist.github.com/3f231e16f9d652b38ecdcb33917d0454> (gnome3.gnome_desktop)
- gsound <https://gist.github.com/ef6ece3190c9338b0d44120ef5634ea2> (gnome3.gsound)
- gtk3 <https://gist.github.com/457f1c23dd8b71cd82f07bd25699a612> (gnome3.gtk ,gtk3-x11)
- librest <https://gist.github.com/278df086781a3b2e346cb988be1265b6> (gnome3.rest)
- libsecret <https://gist.github.com/017c23126e2cdf7e699b9bcdd8cdfd9b> (gnome3.libsecret)
- gssdp <https://gist.github.com/581427a7bfee3f068e126d77c2202c4e>
- gtkspell3 <https://gist.github.com/9701b411f8cba795284edc837291a59f>
- gupnp <https://gist.github.com/17778d3b0fe67382e4fae129d3781846>
- gupnp-igd <https://gist.github.com/c8b7ef4cdb2d98bf08a722c585ee1b5d>
- gusb <https://gist.github.com/3b4ddfcf672590050c690987ea31dc1b>
- libaccounts-glib <https://gist.github.com/233b2f2ad770e6d451293cb04421f256>
- libao <https://gist.github.com/cf1b502e7ddaec4dc094576c27cbba42>
- libcanberra <https://gist.github.com/e7eba156e3ce65bf0149df55a8958953> (libcanberra_kde)
- libcanberra-gtk3 <https://gist.github.com/f720d1e496db17bcf1175f865fab8180>
- libdbusmenu-gtk3 <https://gist.github.com/8b83fc509a5ba1ad3c7e0cddf835d674>
- libical <https://gist.github.com/da8a4c3cd0da8f9be3b5fdcf72cb0265>
- libindicator <https://gist.github.com/0d71d146c044aa7b4fdb3522e9e8f95c> (libindicator-gtk3)
- libmikmod <https://gist.github.com/8d9666b035397e01339c34e2a1122f52>
- libnice <https://gist.github.com/d8ab5d46d446181a14978fb79027b655>
- libpulseaudio <https://gist.github.com/e16e22a579b4f415f7d084c209f475c3> (libpulseaudio-vanilla)
- libwnck3 <https://gist.github.com/00ca7a92b0c05c282dc53700c5094e6e>
- openal <https://gist.github.com/0349bcdf8a2309d22460b4d981f607c7> (openalSoft)
- openconnect <https://gist.github.com/6ecb7c78228802e4d671bf881019ee37> (openconnect_gnutls)
- osinfo-db <https://gist.github.com/ceb50549cf4b0ce88e84f83e2857d97b>
- osinfo-db-tools <https://gist.github.com/5b4f9bb3b3f00306e0ecf0fd9f392882>
- qrencode <https://gist.github.com/a53d826d6e835b5bf9a82afe2333c7c4>
- smpeg2 <https://gist.github.com/1d0088aac224686363109ec23517c6cf>
- stoken <https://gist.github.com/0eda4ae68f77d35b73dec050846afa3b>
- tracker <https://gist.github.com/a0e996d0eef5531b4de5035702cd92cb>
- vala <https://gist.github.com/59e8b146a3389dc62fb4da07ecebb1c6> (vala_0_48)
- xfce.dconf <https://gist.github.com/f92308ee0cefdfc043f0f923e7613e9f>
