From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Fix release.nix tests evaluation
Date: Wed, 12 Oct 2022 16:43:07 +0000
Message-ID: <193485.c1276460325@nixpkgs.nixlore.dev>
In-Reply-To: <193485@nixpkgs.nixlore.dev>
References: <193485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193485#issuecomment-1276460325
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot to mention that `nixos-lib` is `nixpkgsFlake.lib.nixos`.
Apparently we're not documenting flake stuff until it's stable, which I disagree with.
