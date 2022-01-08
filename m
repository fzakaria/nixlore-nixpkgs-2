From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 7.9.0 -> 7.10.0
Date: Sat, 08 Jan 2022 19:20:58 +0000
Message-ID: <148529.c1008113844@nixpkgs.nixlore.dev>
In-Reply-To: <148529@nixpkgs.nixlore.dev>
References: <148529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148529#issuecomment-1008113844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 148529` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- rubyPackages.ruby-libvirt: log was empty
- rubyPackages_3_0.ruby-libvirt: log was empty

  1 package failed to build and are new build failure:

- (rubyPackages_2_7.ruby-libvirt): log was empty

26 packages built:

- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- minikube
- minishift
- nixopsUnstable
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
