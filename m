From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufraw: init at 0.43-3
Date: Thu, 07 Jan 2021 00:40:02 +0000
Message-ID: <108626.rc553044350@nixpkgs.nixlore.dev>
In-Reply-To: <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
References: <108626@nixpkgs.nixlore.dev> <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108626#discussion_r553044350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +        A new version of the popular raw digital images manipulator ufraw.
> +        Forks from the version 0.23 of ufraw (that's why the first nufraw version is the 0.24).
> +        Nufraw offers the same features (gimp plugin, batch, ecc) and the same quality of
> +        ufraw in a brand new improved user interface.
> +      '';
> +
> +    license = licenses.gpl2Plus;
> +

```suggestion
    license = licenses.gpl2Plus;
```
