From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Thu, 31 Mar 2022 14:27:10 +0000
Message-ID: <152348.c1084662127@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1084662127
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152348` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- perl532Packages.SysVirt
- perl534Packages.SysVirt

  22 packages failed to build:

- docker-machine-kvm
- geany-with-vte
- germinal
- gtk-vnc
- gtkd
- kermit-terminal
- libosinfo
- libvirt
- libvirt-glib
- nixops_unstable
- ocamlPackages.ocaml_libvirt
- osinfo-db
- osinfo-db-tools
- python310Packages.libvirt
- python39Packages.libvirt
- rubyPackages.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- spice-gtk
- termite (termite-unwrapped)
- usbredir
- vte
