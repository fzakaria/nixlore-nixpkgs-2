From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] libvirt updates (up to 9.6.0)
Date: Wed, 16 Aug 2023 18:02:09 +0000
Message-ID: <249572.c1681056011@nixpkgs.nixlore.dev>
In-Reply-To: <249572@nixpkgs.nixlore.dev>
References: <249572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249572#issuecomment-1681056011
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249572` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- perl534Packages.SysVirt

  36 packages failed to build:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- libguestfs-with-appliance
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- minishift
- multipass
- nixops_unstable
- ocamlPackages.ocaml_libvirt
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.libvirt.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- vagrant
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer

  4 packages built:

- libvirt
- libvirt-glib
- python310Packages.libvirt
- virt-manager
