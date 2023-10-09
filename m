From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: 27.1.0 -> 27.1.2, update nginx, drop nextcloud25
Date: Mon, 09 Oct 2023 11:02:12 +0000
Message-ID: <259967.c1752794437@nixpkgs.nixlore.dev>
In-Reply-To: <259967@nixpkgs.nixlore.dev>
References: <259967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259967#issuecomment-1752794437
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 259967` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- nextcloud27

`nix-build -A nixosTests.nextcloud` also ok
