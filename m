From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuro: init at 9.0.0
Date: Mon, 06 Feb 2023 10:52:47 +0000
Message-ID: <211022.rc1097224712@nixpkgs.nixlore.dev>
In-Reply-To: <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
References: <211022@nixpkgs.nixlore.dev> <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211022#discussion_r1097224712
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    };
> +
> +  meta = with lib; {
> +    description = ''
> +      kuro is an unofficial, featureful, open source,
> +      community-driven, free Microsoft To-Do app,
> +      used by people in more than 120 countries.
> +    '';

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?plain=1#L40
