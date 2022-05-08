From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.2.5.2 -> 7.3.3.2
Date: Sun, 08 May 2022 21:01:58 +0000
Message-ID: <172088.c1120486407@nixpkgs.nixlore.dev>
In-Reply-To: <172088@nixpkgs.nixlore.dev>
References: <172088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172088#issuecomment-1120486407
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When both PR's are applied:

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review run on x86_64-linux 1

1 package failed to build and already failed to build on hydra master:

- libreoffice-qt: log was empty

13 packages built:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-still-unwrapped
- openlp
- openlpFull
- paperwork
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- unoconv
