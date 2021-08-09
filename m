From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: fix build on aarch64-darwin
Date: Mon, 09 Aug 2021 05:23:06 +0000
Message-ID: <132273.c894959506@nixpkgs.nixlore.dev>
In-Reply-To: <132273@nixpkgs.nixlore.dev>
References: <132273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132273#issuecomment-894959506
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132273` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- almanah
- balsa
- gnome-recipes
- gnome.nautilus-python
- kicad-unstable-small
- mate.atril
- mate.mate-user-guide
- newsflash
- nyxt
- onboard
- python38Packages.wxPython_4_1
- python39Packages.wxPython_4_1
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- skytemple
- vuze

  12 packages failed to build:

- font-manager
- webkitgtk (gnome.webkitgtk)
- gnvim
- gnvim-unwrapped
- haskellPackages.gi-javascriptcore
- haskellPackages.gi-webkit2
- haskellPackages.gi-webkit2webextension
- luakit
- pdfpc
- rednotebook
- setzer
- surf
