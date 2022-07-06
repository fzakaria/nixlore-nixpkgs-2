From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: use supercollider with sc3-plugins
Date: Wed, 06 Jul 2022 14:15:00 +0000
Message-ID: <169851.rc914893962@nixpkgs.nixlore.dev>
In-Reply-To: <169851.patch.1cfb504ac526@nixpkgs.nixlore.dev>
References: <169851@nixpkgs.nixlore.dev> <169851.patch.1cfb504ac526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169851#discussion_r914893962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -14,14 +13,12 @@
> [...]
>  , bash
>  , jack2
> -, supercollider
> +, supercollider-with-sc3-plugins
>  , qwt
>  }:
>  
>  let

```suggestion
```
