From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Tue, 29 Dec 2020 17:32:25 +0000
Message-ID: <107872.c752174976@nixpkgs.nixlore.dev>
In-Reply-To: <107872@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#issuecomment-752174976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107872` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.xdot
- xdot (python38Packages.xdot)
- python39Packages.xdot
```
running install tests
/nix/store/31nmzyyrmbd003ahhkppmm6d056zd21x-xvfb-run/bin/.xvfb-run-wrapped: line 159: mcookie: command not found
```
