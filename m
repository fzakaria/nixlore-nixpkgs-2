From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Thu, 04 May 2023 13:20:35 +0000
Message-ID: <229718.c1534771005@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1534771005
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 229718` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- faba-icon-theme
- fast-cli
- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2lv2
- gimp-with-plugins
- go-musicfox
- mame
- mame-tools
- mame-tools.tools
- mame.tools
- open-music-kontrollers.mephisto
- puppeteer-cli
- qemu_full
- sharedown

  9 packages failed to build:

- cargo-lambda
- cargo-zigbuild
- linuxwave
- ncdu
- opentelemetry-collector
- zf
- zig (zig_0_10)
- zig.doc (zig_0_10.doc)
- zls

  21 packages built:

- cimg
- cimg.doc
- darktable
- emscripten
- erlang_24
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- lld_15 (llvmPackages_15.lld)
- lld_15.dev (llvmPackages_15.lld.dev)
- lld_15.lib (llvmPackages_15.lld.lib)
- phash
