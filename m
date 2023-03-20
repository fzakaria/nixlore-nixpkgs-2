From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Mon, 20 Mar 2023 11:04:39 +0000
Message-ID: <218516.rc1141953851@nixpkgs.nixlore.dev>
In-Reply-To: <218516.patch.4591fc2d38ae@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.patch.4591fc2d38ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1141953851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -4,17 +4,18 @@
>  , pkg-config
>  , ffmpeg
>  , poco
> +, opencl

Maybe this https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/lucky-commit/default.nix#L23 is helpful but not sure
