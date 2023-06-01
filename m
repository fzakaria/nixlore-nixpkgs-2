From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Thu, 01 Jun 2023 21:29:27 +0000
Message-ID: <233439.c1572812363@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1572812363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233439` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.django-hijack-admin
- python310Packages.django-hijack-admin.dist
- python311Packages.django-hijack-admin
- python311Packages.django-hijack-admin.dist

  1 package blacklisted:

- nixos-install-tools

  7 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- faustStk

  208 packages built:

- activitywatch
- ansible-language-server
- antora
- appvm
- ariang
- audiobookshelf
- authelia
- aw-server-rust
- bitwarden
- botamusique
- bundix
- cabal2nix
- cached-nix-shell
- cdxgen
- common-updater-scripts
- crate2nix
- crystal2nix
- cz-cli
- deltachat-desktop
- dep2nix
- docker-compose-language-service
- dot-language-server
- dydisnix
- element-desktop
- element-desktop-wayland
- emscripten
- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.zlib
- epgstation
- eslint_d
- evcc
- faust
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- forgejo
- forgejo.data
- fusionInventory
- github-copilot-cli
- go2nix
- go2nix.man
- google-clasp
- guitarix
- harmonia
- hred
- iosevka
- iosevka-comfy.comfy
- iosevka-comfy.comfy-duo
- iosevka-comfy.comfy-fixed
- iosevka-comfy.comfy-motion
- iosevka-comfy.comfy-motion-duo
- iosevka-comfy.comfy-motion-fixed
- iosevka-comfy.comfy-wide
- iosevka-comfy.comfy-wide-duo
- iosevka-comfy.comfy-wide-fixed
- iosevka-comfy.comfy-wide-motion
- iosevka-comfy.comfy-wide-motion-duo
- iosevka-comfy.comfy-wide-motion-fixed
- isso
- isso.dist
- isso.doc
- jellyfin
- jellyfin-media-player
- jellyfin-web
- kapitonov-plugins-pack
- kaufkauflist
- kavita
- libnixxml
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- lv_img_conv
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- matrix-appservice-irc
- memos
- mirakurun
- mongosh
- mooSpace
- mpvScripts.webtorrent-mpv-hook
- navidrome
- nc4nix
- nest-cli
- newman
- nil
- nix
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-index
- nix-init
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-serve-ng
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix.debug
- nix.dev
- nix.doc
- nix.man
- nixStatic
- nixStatic.dev
- nixVersions.nix_2_13
- nixVersions.nix_2_13.debug
- nixVersions.nix_2_13.dev
- nixVersions.nix_2_13.doc
- nixVersions.nix_2_13.man
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-review
- nixpkgs-review.dist
- node-manta
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- open-music-kontrollers.mephisto
- open-stage-control
- osmtogeojson
- paperless-ngx
- photoprism
- pnpm-lock-export
- prefetch-npm-deps
- prefetch-yarn-deps
- pyCA
- pyCA.dist
- python310Packages.django-hijack
- python310Packages.django-hijack.dist
- python310Packages.nix-kernel
- python310Packages.nix-kernel.dist
- python311Packages.django-hijack
- python311Packages.django-hijack.dist
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- resumed
- rnix-lsp
- sbomnix
- sbomnix.dist
- schildichat-desktop
- schildichat-desktop-wayland
- sharing
- slskd
- sunshine
- swiftpm2nix
- tambura
- terminal-stocks
- terranix
- torq
- triton
- twspace-crawler
- update-nix-fetchgit
- update-python-libraries
- uptime-kuma
- vencord
- vencord-web-extension
- vieb
- vsce
- vscode-extensions.vadimcn.vscode-lldb
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- webcord
- webcord-vencord
- webtorrent_desktop
- wp4nix
- yarn-lock-converter
- yarn2nix
- zigbee2mqtt
- zinc
- zrythm

I can confirm that the failing packages also failed before this PR.

Additionally I ran some seemingly relevant NixOS tests, all successful:
```
❯ nix-build nix-serve-ssh.nix hydra nix-serve.nix nix-ld.nix
/nix/store/idw8lr8g11lm5r4l6bgra1f7mzpm2i1c-vm-test-run-nix-ssh-serve
/nix/store/4b5x6jd7w1phm04d5la502l7mx36vnww-vm-test-run-hydra-hydra_unstable
/nix/store/d2hd0l3gnf5l7ikv9zidzaxz84fnx3cq-vm-test-run-nix-serve
/nix/store/y8ig4zsh9a4a3r28wvnwl7dyji52a0xb-vm-test-run-nix-ld
```
Addionally I switched my system to 2.15.1 and didn't notice anything breaking.
