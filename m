From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Sun, 15 Aug 2021 19:52:17 +0000
Message-ID: <113713.c899101522@nixpkgs.nixlore.dev>
In-Reply-To: <113713@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#issuecomment-899101522
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`emacsPackages` have been moved to aliases.nix and are now considered deprecated in favour of `emacs.pkgs`.

so i think the packages should show up as `emacs.pkgs.x` in the search

see the documentation changes in https://github.com/NixOS/nixpkgs/pull/107152/files

@adisbladis maybe  you can clarify?
