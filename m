From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-block: 2.0.1 -> 3.0.0
Date: Sun, 27 Mar 2022 13:24:11 +0000
Message-ID: <165639.c1079931374@nixpkgs.nixlore.dev>
In-Reply-To: <165639@nixpkgs.nixlore.dev>
References: <165639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165639#issuecomment-1079931374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165639` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- ocamlPackages.wodan-irmin

  4 packages failed to build and are new build failures:

- ocamlPackages.mirage-block-combinators: plain log <https://termbin.com/xyac>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/acf4d08f6c6bbd61ccc9cddd108f0f6e/raw/index.html>
- ocamlPackages.mirage-block-ramdisk: log was empty
- ocamlPackages.mirage-block-unix: plain log <https://termbin.com/gaau>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/83baf4517ba28d5bfb673aa0cb1dbfad/raw/index.html>
- ocamlPackages.wodan-unix: log was empty

4 packages built:

- ocamlPackages.mirage-block
- ocamlPackages.mirage-types
- ocamlPackages.mirage-types-lwt
- ocamlPackages.wodan
