From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Wed, 23 Dec 2020 14:18:23 +0000
Message-ID: <93711.rc547980195@nixpkgs.nixlore.dev>
In-Reply-To: <93711.patch.6e7fb7d53b28@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.patch.6e7fb7d53b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r547980195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-cli/default.nix b/pkgs/tools/security/step-cli/default.nix
> @@ -1,19 +1,26 @@
> [...]
>      repo = "cli";
> -    rev = "v${version}";
> -    sha256 = "0b5hk9a8yq1nyh8m1gmf28yiha95xwsc4dk321g84hvai7g47pbr";
> +    rev = "3ddc5aaafccb23ba9a20abfa70109a2923f298e3";
> +    sha256 = "1kd04hi764xa3f9p6aw6k9f6wa4y6xsmzby5jxvvkhim4w78brw0";
>    };
>  
> -  goDeps = ./deps.nix;

That file should be deleted.
