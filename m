From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 5.0 -> 5.2
Date: Tue, 25 Aug 2020 06:36:27 +0000
Message-ID: <96181.r474173892@nixpkgs.nixlore.dev>
In-Reply-To: <96181@nixpkgs.nixlore.dev>
References: <96181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96181#pullrequestreview-474173892
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of `nixpkgs-review pr 96181` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:
- rssh

  2 packages blacklisted:
- tests.nixos-functions.nixos-test

- tests.nixos-functions.nixosTest-test

  12 packages built:
- cabal2nix

- crip

- cvs

- cvs2svn

- cvs_fast_export

- cvsps

- cvsq

- dep2nix

- nano

- nix-prefetch-cvs

- nix-prefetch-scripts

- nix-update-source

No regressions compared to the previous version bump.

Nano runs as expected.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
