From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kakoune: prelude plugin fails to load on start
Date: Thu, 08 Apr 2021 09:31:44 +0000
Message-ID: <113733.c815609606@nixpkgs.nixlore.dev>
In-Reply-To: <113733@nixpkgs.nixlore.dev>
References: <113733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113733#issuecomment-815609606
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem with other plugins. But I just wanted to fix the problem and discovered there is no longer a problem

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05.20210405.3d1a771 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.05pre272380.f6b5bfdb470"`
 - channels(andi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
