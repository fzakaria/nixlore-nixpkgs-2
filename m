From: "NikolayTach" <NikolayTach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thank you for indexing these packages
Date: Tue, 03 Nov 2020 17:47:53 +0000
Message-ID: <101631.c721281699@nixpkgs.nixlore.dev>
In-Reply-To: <101631@nixpkgs.nixlore.dev>
References: <101631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101631#issuecomment-721281699
X-GitHub-Login: NikolayTach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:275:5:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:52:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:139:12:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:55:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:59:8:```
set boot.loader.grub.devices
