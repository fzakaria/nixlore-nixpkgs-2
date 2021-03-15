From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure gnome2.gtksourceview to build with autoconf 2.69
Date: Mon, 15 Mar 2021 12:50:53 +0000
Message-ID: <116336.c799393502@nixpkgs.nixlore.dev>
In-Reply-To: <116336@nixpkgs.nixlore.dev>
References: <116336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116336#issuecomment-799393502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116336` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- coq_8_7: log was empty
- dune-release: log was empty
- libbap: log was empty
- opa: log was empty
- python38Packages.bap: log was empty
- python39Packages.bap: log was empty

13 packages built:

- cherrytree
- coq_8_5
- coq_8_6
- coq_8_8
- coq_8_9
- framac
- opam-installer
- prooftree
- proverif
- satysfi
- unison
- usync
- why3
