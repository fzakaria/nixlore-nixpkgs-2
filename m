From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release.nix: build pkgsLLVM.stdenv as part of trunk
Date: Sun, 01 Aug 2021 17:15:15 +0000
Message-ID: <132331.c890556824@nixpkgs.nixlore.dev>
In-Reply-To: <132331@nixpkgs.nixlore.dev>
References: <132331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132331#issuecomment-890556824
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled darwin, since it doesn't evaluate correctly, it seems. Will have to investigate separately. This is already a big improvement.
