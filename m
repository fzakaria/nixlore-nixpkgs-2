From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scipy doesn't build on Darwin
Date: Mon, 25 Apr 2022 00:40:13 +0000
Message-ID: <170143.c1107953777@nixpkgs.nixlore.dev>
In-Reply-To: <170143@nixpkgs.nixlore.dev>
References: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143#issuecomment-1107953777
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scipy builds for me on both x86_64-darwin and aarch64-darwin.

$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.8.0`
 - channels(reckenrode): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
