From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.1 -> 2.6
Date: Tue, 16 Feb 2021 20:07:15 +0000
Message-ID: <113175.c780086790@nixpkgs.nixlore.dev>
In-Reply-To: <113175@nixpkgs.nixlore.dev>
References: <113175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113175#issuecomment-780086790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113175` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- btrbk
- udiskie

  2 packages failed to build and are new build failures:

- ccache: log https://termbin.com/dtvk <https://termbin.com/dtvk>
- ccacheStdenv: log was empty

7 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- fop
- knightos-genkfs
- knightos-kimg
- knightos-mktiupgrade
- rep

Not sure why compgen can't be found.
