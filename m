From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Fri, 20 Jan 2023 12:51:09 +0000
Message-ID: <204005.rc1082487851@nixpkgs.nixlore.dev>
In-Reply-To: <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev> <204005.patch.e4959cfe9788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#discussion_r1082487851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -1,45 +1,120 @@
> [...]
> +      nss_latest
> +      libdrm
> +      mesa
> +      nspr
> +      atk
> +      dbus
> +      at-spi2-core
> +      # at-spi2-atk - at-spi2-core used to be split up into 2 packages

```suggestion
```
