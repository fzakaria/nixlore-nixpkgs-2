From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Sat, 10 Dec 2022 14:58:20 +0000
Message-ID: <205214.r1212576424@nixpkgs.nixlore.dev>
In-Reply-To: <205214@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#pullrequestreview-1212576424
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirming it solves the following issue:
```console
error: Function called without required argument "python" at ./nixpkgs/pkgs/games/spring/default.nix:24, did you mean "jython", "python2" or "python3"?
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
