From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Sat, 26 Mar 2022 19:34:10 +0000
Message-ID: <152348.c1079760687@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1079760687
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152348` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- geany-with-vte
- germinal
- gtk-vnc
- gtkd
- kermit-terminal
- libosinfo
- libvirt-glib
- osinfo-db
- osinfo-db-tools
- spice-gtk
- termite (termite-unwrapped)
- usbredir
- vte

https://gist.github.com/ereslibre/0320392517d9392ba3ba8a5c292010ab
