From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Sat, 26 Mar 2022 09:10:11 +0000
Message-ID: <152348.c1079645950@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1079645950
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152348` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- mate.mate-terminal
- virt-manager-qt

  5 packages failed to build:

- germinal
- gtkd
- libvirt-glib
- spice-gtk
- termite (termite-unwrapped)

  7 packages built:

- gtk-vnc
- kermit-terminal
- libosinfo
- osinfo-db
- osinfo-db-tools
- usbredir
- vte (xfce.vte)
