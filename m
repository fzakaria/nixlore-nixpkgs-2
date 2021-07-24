From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydrus: Update and improve package
Date: Sat, 24 Jul 2021 19:38:38 +0000
Message-ID: <131298.rc676036866@nixpkgs.nixlore.dev>
In-Reply-To: <131298.rc676021038@nixpkgs.nixlore.dev>
References: <131298@nixpkgs.nixlore.dev> <131298.rc676021038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298#discussion_r676036866
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -1,23 +1,23 @@
> [...]
>  , fetchFromGitHub
> -, xz
>  , wrapQtAppsHook
>  , miniupnpc_2
> +, ffmpeg
>  , enableSwftools ? false
>  , swftools
>  , pythonPackages

sure
