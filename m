From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE's Mouse Settings Lost in unstable-small
Date: Tue, 24 Aug 2021 15:18:11 +0000
Message-ID: <132890.c904735314@nixpkgs.nixlore.dev>
In-Reply-To: <132890@nixpkgs.nixlore.dev>
References: <132890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132890#issuecomment-904735314
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with nixos-unstable, the mouse KCM is missing.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre310725.870959c7fb3"`
 - channels(bill): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
