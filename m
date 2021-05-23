From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Sun, 23 May 2021 08:08:04 +0000
Message-ID: <123298.c846522705@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-846522705
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123298` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- almanah
- balsa
- gnome-recipes
- gnome.nautilus-python
- kicad-unstable-small
- mate.atril
- mate.mate-user-guide
- nyxt
- onboard
- python38Packages.wxPython_4_1
- python39Packages.wxPython_4_1
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- setzer
- vuze

  9 packages failed to build:

- font-manager
- webkitgtk (gnome.webkitgtk)
- gnvim
- gnvim-unwrapped
- haskellPackages.gi-webkit2webextension
- luakit
- pdfpc
- rednotebook
- surf
