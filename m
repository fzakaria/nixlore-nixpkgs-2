From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: 0.16.1 -> 0.18.0; reintroduce as python-modules
Date: Wed, 12 Jul 2023 10:48:37 +0000
Message-ID: <243040.c1632278129@nixpkgs.nixlore.dev>
In-Reply-To: <243040@nixpkgs.nixlore.dev>
References: <243040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243040#issuecomment-1632278129
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243040` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- circus (python310Packages.circus)
- circus.dist (python310Packages.circus.dist)
- python311Packages.circus
- python311Packages.circus.dist

@natsukium no need to fix aarch64-linux issues, just raising for visibility
