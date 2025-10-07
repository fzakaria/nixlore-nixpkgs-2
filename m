From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Tue, 07 Oct 2025 13:56:12 +0000
Message-ID: <190314.c3377016862@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-3377016862
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guess what it's 2025,
NixOS 25.05 and the issue exists on a KDE wayland environment while Xwayland is enabled 

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.05 (Warbler), 25.05.808864.4e7667a90c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/ni35blvk3ig9cds6d07s6xnf8d2wrjy4-nixos-25.05/nixos`
```

I just needed packettracer as my academic course about computer networks needs it, i will check if my only way is wine or a vm now
