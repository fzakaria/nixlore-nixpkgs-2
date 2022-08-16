From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Tue, 16 Aug 2022 13:14:54 +0000
Message-ID: <186604.rc946763275@nixpkgs.nixlore.dev>
In-Reply-To: <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev> <186604.patch.bc36ea147b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#discussion_r946763275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -1,32 +1,49 @@
> [...]
> +, doxygen
> +, glibmm
> +, python
> +, hidapi
> +, libieee1284
> +, bluez
> +, sigrok-firmware-fx2lafw
>  }:

```suggestion
}:

```
