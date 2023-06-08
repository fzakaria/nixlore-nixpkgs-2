From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt config script: "cp: not replacing" fatal error
Date: Thu, 08 Jun 2023 01:10:59 +0000
Message-ID: <236501.c1581740422@nixpkgs.nixlore.dev>
In-Reply-To: <236501@nixpkgs.nixlore.dev>
References: <236501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236501#issuecomment-1581740422
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also started getting this error after updating today. Info for my machine:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11.20230606.4729ffa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
