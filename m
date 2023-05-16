From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tts: 0.13.3 -> 0.14.0
Date: Tue, 16 May 2023 16:06:51 +0000
Message-ID: <232238.rc1195393866@nixpkgs.nixlore.dev>
In-Reply-To: <232238.rc1195378962@nixpkgs.nixlore.dev>
References: <232238@nixpkgs.nixlore.dev> <232238.rc1195378962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232238#discussion_r1195393866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k-diffusion/default.nix b/pkgs/development/python-modules/k-diffusion/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, clean-fid
> +, clip-anytorch
> +, einops
> +, jsonmerge
> +, kornia
> +, pillow
> +, resize-right
> +, scikit-image

Related to #231826
