From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 14:59:54 +0000
Message-ID: <220486.rc1246745628@nixpkgs.nixlore.dev>
In-Reply-To: <220486.r1505494392@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.r1505494392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246745628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -427,6 +427,8 @@ In addition to numerous new and upgraded packages, this release includes the fol
>  
>  - There is a new module for the `thunar` program (the Xfce file manager), which depends on the `xfconf` dbus service, and also has a dbus service and a systemd unit. The option `services.xserver.desktopManager.xfce.thunarPlugins` has been renamed to `programs.thunar.plugins`, and may be removed in a future release.
>  
> +- The [`blst`](https://github.com/supranational/blst), a library that supports algebraic operations over Elliptic Curve BLS12-381, is now included as a nix package.
> +

```suggestion
```

not really note worthy
