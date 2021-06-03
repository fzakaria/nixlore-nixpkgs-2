From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Thu, 03 Jun 2021 08:46:43 +0000
Message-ID: <101881.c853700360@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-853700360
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is still present in 21.05:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05.20210601.5237039 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.05.641.5237039cc1e, nixos-unstable-21.11pre292748.6933d068c5d"`
 - channels(wucke13): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
