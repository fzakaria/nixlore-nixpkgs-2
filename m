From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyutils: fix build with llvm/clang
Date: Wed, 25 Nov 2020 21:22:25 +0000
Message-ID: <104930.c733951755@nixpkgs.nixlore.dev>
In-Reply-To: <104930@nixpkgs.nixlore.dev>
References: <104930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104930#issuecomment-733951755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104930` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- almanah
- atom
- atom-beta
- gnome-recipes
- gnome3.nautilus-python
- haskellPackages.libzfs
- mate.mate-utils
- python27Packages.keyutils
- python37Packages.keyutils
- python38Packages.keyutils
- sanoid
- udiskie

Probably some of those packages should probably be looked at.
