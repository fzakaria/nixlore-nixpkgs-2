From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dvc, dvc, dvc-with-remotes: move to python-modules since dvclive depends on it
Date: Fri, 04 Aug 2023 03:23:17 +0000
Message-ID: <247019.r1562119406@nixpkgs.nixlore.dev>
In-Reply-To: <247019@nixpkgs.nixlore.dev>
References: <247019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247019#pullrequestreview-1562119406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like the `python310Packages.moto` that depends is broken on HEAD.
This PR change itself does not seem to be a problem.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
