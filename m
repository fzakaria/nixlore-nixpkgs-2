From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: init at 0.5.0
Date: Mon, 03 Oct 2022 20:20:47 +0000
Message-ID: <194082.c1265986748@nixpkgs.nixlore.dev>
In-Reply-To: <194082@nixpkgs.nixlore.dev>
References: <194082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194082#issuecomment-1265986748
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix --extra-experimental-features nix-command --extra-experimental-features flakes run github:dit7ya/nixpkgs/dnglab#dnglab` should work in that case @xave.

Just tried it.

Got `error: hash mismatch in fixed-output derivation '/nix/store/<hash>-source.drv'`
