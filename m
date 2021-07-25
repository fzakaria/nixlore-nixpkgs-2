From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 25 Jul 2021 07:35:44 +0000
Message-ID: <131345.c886160584@nixpkgs.nixlore.dev>
In-Reply-To: <131345@nixpkgs.nixlore.dev>
References: <131345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131345#issuecomment-886160584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zstd` fails to build on darwin, both `aarch64` and `x86_64`, and is a big blocker. Failure is identical https://hydra.nixos.org/build/148574691
cc @NixOS/darwin-maintainers
