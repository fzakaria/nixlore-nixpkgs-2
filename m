From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] webkitgtk: fix on darwin
Date: Sat, 29 May 2021 20:41:18 +0000
Message-ID: <124852.c850895795@nixpkgs.nixlore.dev>
In-Reply-To: <124852@nixpkgs.nixlore.dev>
References: <124852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124852#issuecomment-850895795
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124852` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  4 packages failed to build:

- font-manager
- gnvim
- luakit
- surf

  5 packages built:

- webkitgtk (gnome.webkitgtk)
- gnvim-unwrapped
- haskellPackages.gi-webkit2webextension
- pdfpc
- rednotebook
