From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Tue, 04 Jan 2022 15:39:35 +0000
Message-ID: <152348.c1004915619@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1004915619
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After ~8 hours of building... never going to do staging branch builds on my laptop ever again lol.

EDIT: shouldn't be that bad anymore, I split libgda to separate PR.

Result of `nixpkgs-review pr 152348` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- geany-with-vte
- germinal
- gtk-vnc
- gtkd
- libgda
- libosinfo
- libvirt-glib
- osinfo-db
- osinfo-db-tools
- spice-gtk
- termite (termite-unwrapped)
- usbredir
- vte
