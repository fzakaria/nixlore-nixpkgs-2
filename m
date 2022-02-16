From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 8.0.28 build fails on darwin intel macOS with "FIDO version must be at least 1.4.0, found ." message
Date: Wed, 16 Feb 2022 10:57:12 +0000
Message-ID: <159191.c1041363535@nixpkgs.nixlore.dev>
In-Reply-To: <159191@nixpkgs.nixlore.dev>
References: <159191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159191#issuecomment-1041363535
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

facing the same issue on macOS aarch64
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(akshat): `"home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
