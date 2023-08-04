From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dvc, dvc, dvc-with-remotes: move to python-modules since dvclive depends on it
Date: Fri, 04 Aug 2023 02:51:43 +0000
Message-ID: <247019.c1664899697@nixpkgs.nixlore.dev>
In-Reply-To: <247019@nixpkgs.nixlore.dev>
References: <247019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247019#issuecomment-1664899697
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 247019` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- dvc (python310Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python310Packages.dvc.dist)
- python310Packages.dvclive
- python310Packages.dvclive.dist
