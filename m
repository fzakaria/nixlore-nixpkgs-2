From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.duff: fix tarball hash
Date: Tue, 27 Jun 2023 06:53:03 +0000
Message-ID: <240056.c1608899445@nixpkgs.nixlore.dev>
In-Reply-To: <240056@nixpkgs.nixlore.dev>
References: <240056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240056#issuecomment-1608899445
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- ocamlPackages.carton-git
- ocamlPackages.carton-lwt
- ocamlPackages.git
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-http
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.plotkicadsch

  2 packages built:

- ocamlPackages.carton
- ocamlPackages.duff
